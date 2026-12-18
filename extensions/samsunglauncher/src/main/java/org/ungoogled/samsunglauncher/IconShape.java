package org.ungoogled.samsunglauncher;

import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.Region;
import android.graphics.drawable.AdaptiveIconDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.DrawableWrapper;
import android.util.Log;

/** Draws app artwork through the One UI squircle, extending only an already-clipped legacy edge. */
public final class IconShape {
    private static final String TAG = "OneUiIconShape";

    private static final float ADAPTIVE_LAYER_INSET = 0.25f;
    private static final int LEGACY_ANALYSIS_SIZE = 192;
    private static final int EDGE_ANGLE_COUNT = 360;
    private static final int EDGE_ALPHA_THRESHOLD = 220;
    private static final float MIN_CORNER_EXTENSION = 2f;
    private static final float MAX_CARDINAL_EXTENSION = 3.5f;
    private static final float EDGE_BLEND_WIDTH = 3f;
    private static final float EDGE_COLOR_INSET = 1.5f;

    private IconShape() {
    }

    public static Drawable normalize(Drawable source) {
        if (source == null || source instanceof Shaped) return source;
        return new Shaped(source);
    }

    private static final class Shaped extends DrawableWrapper {
        private final Paint bitmapPaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        private Bitmap rendered;
        private int renderedWidth;
        private int renderedHeight;

        Shaped(Drawable source) {
            super(source);
        }

        @Override
        protected void onBoundsChange(Rect bounds) {
            super.onBoundsChange(bounds);
            clearCache();
        }

        @Override
        public void invalidateDrawable(Drawable who) {
            clearCache();
            invalidateSelf();
        }

        @Override
        public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            int width = bounds.width();
            int height = bounds.height();
            if (width <= 0 || height <= 0) return;

            if (rendered == null || renderedWidth != width || renderedHeight != height) {
                clearCache();
                try {
                    rendered = render(getDrawable(), width, height);
                    renderedWidth = width;
                    renderedHeight = height;
                } catch (Throwable error) {
                    Log.w(TAG, "Could not cache the shaped icon; using a clipped source draw", error);
                    drawClippedSource(canvas, getDrawable(), bounds);
                    return;
                }
            }

            if (rendered != null && !rendered.isRecycled()) {
                canvas.drawBitmap(rendered, null, bounds, bitmapPaint);
            } else {
                drawClippedSource(canvas, getDrawable(), bounds);
            }
        }

        @Override
        public void setAlpha(int alpha) {
            super.setAlpha(alpha);
            clearCache();
        }

        @Override
        public void setColorFilter(ColorFilter colorFilter) {
            super.setColorFilter(colorFilter);
            clearCache();
        }

        @Override
        public void setTint(int tintColor) {
            super.setTint(tintColor);
            clearCache();
        }

        @Override
        public void setTintList(ColorStateList tint) {
            super.setTintList(tint);
            clearCache();
        }

        @Override
        public void setTintMode(PorterDuff.Mode tintMode) {
            super.setTintMode(tintMode);
            clearCache();
        }

        @Override
        protected boolean onStateChange(int[] state) {
            boolean changed = super.onStateChange(state);
            if (changed) clearCache();
            return changed;
        }

        @Override
        protected boolean onLevelChange(int level) {
            boolean changed = super.onLevelChange(level);
            if (changed) clearCache();
            return changed;
        }

        @Override
        public boolean setVisible(boolean visible, boolean restart) {
            boolean changed = super.setVisible(visible, restart);
            if (changed) clearCache();
            return changed;
        }

        @Override
        public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }

        @Override
        public void getOutline(android.graphics.Outline outline) {
            Rect bounds = getBounds();
            int size = Math.min(bounds.width(), bounds.height());
            if (size <= 0) return;
            Path mask = maskPath(size);
            mask.offset(bounds.left + (bounds.width() - size) / 2f,
                    bounds.top + (bounds.height() - size) / 2f);
            outline.setConvexPath(mask);
        }

        @Override
        public ConstantState getConstantState() {
            ConstantState inner = getDrawable().getConstantState();
            return inner == null ? null : new ShapedState(inner);
        }

        private void clearCache() {
            if (rendered != null) {
                rendered.recycle();
                rendered = null;
            }
            renderedWidth = 0;
            renderedHeight = 0;
        }

        @Override
        protected void finalize() throws Throwable {
            clearCache();
            super.finalize();
        }
    }

    private static final class ShapedState extends Drawable.ConstantState {
        private final Drawable.ConstantState inner;

        ShapedState(Drawable.ConstantState inner) {
            this.inner = inner;
        }

        @Override
        public Drawable newDrawable() {
            return new Shaped(inner.newDrawable());
        }

        @Override
        public Drawable newDrawable(Resources resources) {
            return new Shaped(inner.newDrawable(resources));
        }

        @Override
        public int getChangingConfigurations() {
            return inner.getChangingConfigurations();
        }
    }

    private static Bitmap render(Drawable source, int width, int height) {
        int size = Math.min(width, height);
        Bitmap artwork = null;
        Bitmap output = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
        output.eraseColor(Color.TRANSPARENT);

        try {
            int artworkSize = source instanceof AdaptiveIconDrawable ? size : LEGACY_ANALYSIS_SIZE;
            artwork = Bitmap.createBitmap(artworkSize, artworkSize, Bitmap.Config.ARGB_8888);
            artwork.eraseColor(Color.TRANSPARENT);

            Canvas artworkCanvas = new Canvas(artwork);
            drawSquareSource(artworkCanvas, source, artworkSize);

            if (!(source instanceof AdaptiveIconDrawable)) {
                Bitmap extended = extendLegacyCorners(artwork);
                if (extended != artwork) {
                    artwork.recycle();
                    artwork = extended;
                }
            }

            Canvas outputCanvas = new Canvas(output);
            int save = outputCanvas.save();
            outputCanvas.translate((width - size) / 2f, (height - size) / 2f);
            outputCanvas.clipPath(maskPath(size));
            Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
            outputCanvas.drawBitmap(artwork, null, new Rect(0, 0, size, size), paint);
            outputCanvas.restoreToCount(save);
            return output;
        } catch (RuntimeException | OutOfMemoryError error) {
            output.recycle();
            throw error;
        } finally {
            if (artwork != null && !artwork.isRecycled()) artwork.recycle();
        }
    }

    private static void drawClippedSource(Canvas canvas, Drawable source, Rect bounds) {
        int size = Math.min(bounds.width(), bounds.height());
        if (size <= 0) return;
        int save = canvas.save();
        canvas.translate(bounds.left + (bounds.width() - size) / 2f,
                bounds.top + (bounds.height() - size) / 2f);
        canvas.clipPath(maskPath(size));
        drawSquareSource(canvas, source, size);
        canvas.restoreToCount(save);
    }

    private static void drawSquareSource(Canvas canvas, Drawable source, int size) {
        if (source == null) return;

        if (source instanceof AdaptiveIconDrawable) {
            AdaptiveIconDrawable adaptive = (AdaptiveIconDrawable) source;
            int inset = Math.round(size * ADAPTIVE_LAYER_INSET);
            Rect layerBounds = new Rect(-inset, -inset, size + inset, size + inset);
            drawLayer(canvas, adaptive.getBackground(), layerBounds);
            drawLayer(canvas, adaptive.getForeground(), layerBounds);
            return;
        }

        drawLayer(canvas, source, new Rect(0, 0, size, size));
    }

    /**
     * Extends a legacy icon only when its alpha silhouette is visibly tighter than the One UI mask at all corners.
     * The edge colour is sampled from the icon itself; no tray, replacement colour or scaling is introduced.
     */
    private static Bitmap extendLegacyCorners(Bitmap source) {
        int size = source.getWidth();
        if (size != source.getHeight() || size < 32) return source;

        int[] sourcePixels = new int[size * size];
        source.getPixels(sourcePixels, 0, size, 0, 0, size, size);

        Region mask = new Region();
        mask.setPath(maskPath(size), new Region(0, 0, size, size));

        float center = (size - 1) * 0.5f;
        float[] maskRadii = new float[EDGE_ANGLE_COUNT];
        float[] edgeRadii = new float[EDGE_ANGLE_COUNT];
        int[] edgeColors = new int[EDGE_ANGLE_COUNT];
        boolean[] validEdges = new boolean[EDGE_ANGLE_COUNT];
        int[] cornerExtensions = new int[4];

        for (int angle = 0; angle < EDGE_ANGLE_COUNT; angle++) {
            double radians = Math.toRadians(angle);
            float dx = (float) Math.cos(radians);
            float dy = (float) Math.sin(radians);
            float maskRadius = findMaskRadius(mask, center, center, dx, dy, size);
            maskRadii[angle] = maskRadius;

            float edgeRadius = findSourceEdge(
                    sourcePixels, size, center, center, dx, dy, maskRadius);
            if (edgeRadius < 0f) continue;

            edgeRadii[angle] = edgeRadius;
            edgeColors[angle] = sampleEdgeColor(
                    sourcePixels, size, center, center, dx, dy, edgeRadius);
            validEdges[angle] = true;

            int corner = cornerForAngle(angle);
            if (corner >= 0 && maskRadius - edgeRadius >= MIN_CORNER_EXTENSION) {
                cornerExtensions[corner]++;
            }
        }

        for (int cardinal = 0; cardinal < 4; cardinal++) {
            int angle = cardinal * 90;
            if (!validEdges[angle]
                    || maskRadii[angle] - edgeRadii[angle] > MAX_CARDINAL_EXTENSION) {
                return source;
            }
        }

        int totalCornerExtensions = 0;
        for (int count : cornerExtensions) {
            if (count < 6) return source;
            totalCornerExtensions += count;
        }
        if (totalCornerExtensions < 32) return source;

        int[] outputPixels = sourcePixels.clone();
        for (int y = 0; y < size; y++) {
            float dy = y - center;
            for (int x = 0; x < size; x++) {
                if (!mask.contains(x, y)) continue;

                float dx = x - center;
                float radius = (float) Math.hypot(dx, dy);
                double angle = Math.toDegrees(Math.atan2(dy, dx));
                if (angle < 0) angle += 360.0;

                float anglePosition = (float) angle;
                int angleIndex = ((int) Math.floor(anglePosition)) % EDGE_ANGLE_COUNT;
                int nextAngleIndex = (angleIndex + 1) % EDGE_ANGLE_COUNT;
                if (!validEdges[angleIndex] || !validEdges[nextAngleIndex]) continue;

                float fraction = anglePosition - (float) Math.floor(anglePosition);
                float edgeRadius = lerp(
                        edgeRadii[angleIndex], edgeRadii[nextAngleIndex], fraction);
                float maskRadius = lerp(
                        maskRadii[angleIndex], maskRadii[nextAngleIndex], fraction);
                float extension = maskRadius - edgeRadius;
                if (extension < 0.75f || radius > maskRadius + 0.5f) continue;

                int edgeColor = interpolateColor(
                        edgeColors[angleIndex], edgeColors[nextAngleIndex], fraction);
                int pixelIndex = y * size + x;
                if (radius >= edgeRadius) {
                    outputPixels[pixelIndex] = edgeColor;
                } else if (radius > edgeRadius - EDGE_BLEND_WIDTH) {
                    float blend = smoothStep(
                            edgeRadius - EDGE_BLEND_WIDTH, edgeRadius, radius);
                    outputPixels[pixelIndex] = interpolateColor(
                            sourcePixels[pixelIndex], edgeColor, blend);
                }
            }
        }

        Bitmap extended = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888);
        extended.setPixels(outputPixels, 0, size, 0, 0, size, size);
        return extended;
    }

    private static float findMaskRadius(
            Region mask, float centerX, float centerY, float dx, float dy, int size) {
        float inside = 0f;
        float outside = size * 0.72f;
        while (outside - inside > 0.25f) {
            float middle = (inside + outside) * 0.5f;
            int x = Math.round(centerX + dx * middle);
            int y = Math.round(centerY + dy * middle);
            if (mask.contains(x, y)) {
                inside = middle;
            } else {
                outside = middle;
            }
        }
        return inside;
    }

    private static float findSourceEdge(
            int[] pixels, int size, float centerX, float centerY,
            float dx, float dy, float maskRadius) {
        for (float radius = maskRadius; radius >= 0f; radius -= 0.5f) {
            int color = sampleBilinear(
                    pixels, size, centerX + dx * radius, centerY + dy * radius);
            if (Color.alpha(color) >= EDGE_ALPHA_THRESHOLD) return radius;
        }
        return -1f;
    }

    private static int sampleEdgeColor(
            int[] pixels, int size, float centerX, float centerY,
            float dx, float dy, float edgeRadius) {
        float radius = Math.max(0f, edgeRadius - EDGE_COLOR_INSET);
        int color = sampleBilinear(
                pixels, size, centerX + dx * radius, centerY + dy * radius);
        if (Color.alpha(color) >= EDGE_ALPHA_THRESHOLD) return color;

        radius = Math.max(0f, edgeRadius - EDGE_BLEND_WIDTH);
        return sampleBilinear(
                pixels, size, centerX + dx * radius, centerY + dy * radius);
    }

    private static int cornerForAngle(int angle) {
        int sector = angle / 90;
        int withinSector = angle % 90;
        return withinSector >= 18 && withinSector <= 72 ? sector : -1;
    }

    private static int sampleBilinear(int[] pixels, int size, float x, float y) {
        float sampleX = Math.max(0f, Math.min(size - 1f, x));
        float sampleY = Math.max(0f, Math.min(size - 1f, y));
        int x0 = (int) sampleX;
        int y0 = (int) sampleY;
        int x1 = Math.min(size - 1, x0 + 1);
        int y1 = Math.min(size - 1, y0 + 1);
        float fx = sampleX - x0;
        float fy = sampleY - y0;

        int c00 = pixels[y0 * size + x0];
        int c10 = pixels[y0 * size + x1];
        int c01 = pixels[y1 * size + x0];
        int c11 = pixels[y1 * size + x1];
        int top = interpolateColor(c00, c10, fx);
        int bottom = interpolateColor(c01, c11, fx);
        return interpolateColor(top, bottom, fy);
    }

    private static int interpolateColor(int from, int to, float amount) {
        float t = Math.max(0f, Math.min(1f, amount));
        return Color.argb(
                lerpChannel(Color.alpha(from), Color.alpha(to), t),
                lerpChannel(Color.red(from), Color.red(to), t),
                lerpChannel(Color.green(from), Color.green(to), t),
                lerpChannel(Color.blue(from), Color.blue(to), t));
    }

    private static int lerpChannel(int from, int to, float amount) {
        return Math.max(0, Math.min(255, Math.round(from + (to - from) * amount)));
    }

    private static float lerp(float from, float to, float amount) {
        return from + (to - from) * amount;
    }

    private static float smoothStep(float start, float end, float value) {
        if (end <= start) return value < end ? 0f : 1f;
        float t = Math.max(0f, Math.min(1f, (value - start) / (end - start)));
        return t * t * (3f - 2f * t);
    }

    private static void drawLayer(Canvas canvas, Drawable drawable, Rect bounds) {
        if (drawable == null) return;
        Rect original = new Rect(drawable.getBounds());
        try {
            drawable.setBounds(bounds);
            drawable.draw(canvas);
        } finally {
            drawable.setBounds(original);
        }
    }

    /** The reconstructed One UI Home squircle path. */
    private static Path maskPath(float size) {
        Path path = new Path();
        path.moveTo(size * 0.99f, size * 0.50f);
        path.cubicTo(size * 0.99f, size * 0.06935f,
                size * 0.77063f, size * 0.01f,
                size * 0.50f, size * 0.01f);
        path.cubicTo(size * 0.22935f, size * 0.01f,
                size * 0.01f, size * 0.06935f,
                size * 0.01f, size * 0.50f);
        path.cubicTo(size * 0.01f, size * 0.93063f,
                size * 0.22935f, size * 0.99f,
                size * 0.50f, size * 0.99f);
        path.cubicTo(size * 0.77063f, size * 0.99f,
                size * 0.99f, size * 0.93063f,
                size * 0.99f, size * 0.50f);
        path.close();
        return path;
    }
}
