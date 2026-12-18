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
import android.graphics.RectF;
import android.graphics.drawable.AdaptiveIconDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.DrawableWrapper;
import android.util.Log;

/**
 * Renders app icons with the One UI squircle silhouette, regardless of the shape supplied by the ROM.
 * Adaptive icons are composed from their layers; legacy icons use a tray and content-fit pass before masking.
 */
public final class IconShape {
    private static final String TAG = "OneUiIconShape";
    private static final int ANALYSIS_SIZE = 192;
    private static final int TRAY_COLOR = 0xFFFEFEFE;
    private static final float CONTAIN_SCALE = 0.72f;
    private static final float ROUND_ICON_SCALE = 0.94f;
    // Feather the original circular perimeter into the extended edge to avoid a visible seam.
    private static final float EDGE_BLEND_WIDTH = 5.5f;
    // Sample slightly inside the antialiased perimeter instead of copying a dark fringe.
    private static final float EDGE_COLOR_INSET = 2.5f;
    private static final int[][] SAMPLE_POINTS = {
            {22, 22}, {96, 2}, {169, 22}, {189, 96},
            {169, 169}, {96, 189}, {22, 169}, {2, 96}
    };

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
                    Log.w(TAG, "Icon normalization failed; using the clipped fallback", error);
                    drawClippedFallback(canvas, getDrawable(), bounds);
                    return;
                }
            }

            if (rendered != null && !rendered.isRecycled()) {
                canvas.drawBitmap(rendered, null, bounds, bitmapPaint);
            } else {
                drawClippedFallback(canvas, getDrawable(), bounds);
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
        Bitmap output = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
        output.eraseColor(Color.TRANSPARENT);

        Bitmap layers = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888);
        layers.eraseColor(Color.TRANSPARENT);
        Canvas layerCanvas = new Canvas(layers);

        if (source instanceof AdaptiveIconDrawable) {
            drawAdaptive(layerCanvas, (AdaptiveIconDrawable) source, size);
        } else {
            drawLegacy(layerCanvas, source, size);
        }

        Canvas outputCanvas = new Canvas(output);
        int save = outputCanvas.save();
        outputCanvas.translate((width - size) / 2f, (height - size) / 2f);
        outputCanvas.clipPath(maskPath(size));
        Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        outputCanvas.drawBitmap(layers, 0f, 0f, paint);
        outputCanvas.restoreToCount(save);
        layers.recycle();
        return output;
    }

    private static void drawAdaptive(Canvas canvas, AdaptiveIconDrawable icon, int size) {
        Drawable background = icon.getBackground();
        Drawable foreground = icon.getForeground();
        int inset = Math.round(size * 0.25f);
        Rect layerBounds = new Rect(-inset, -inset, size + inset, size + inset);

        canvas.drawColor(Color.BLACK);
        if (background != null) {
            drawWithBounds(canvas, background, layerBounds);
        }
        if (foreground != null) {
            drawWithBounds(canvas, foreground, layerBounds);
        }
    }

    /**
     * Legacy icons are trimmed to their visible content. Full-bleed square artwork fills the mask; other artwork
     * sits on the standard One UI tray, scaled and centered so circles and irregular logos share the same outline.
     */
    private static void drawLegacy(Canvas canvas, Drawable source, int size) {
        Bitmap probe = Bitmap.createBitmap(ANALYSIS_SIZE, ANALYSIS_SIZE, Bitmap.Config.ARGB_8888);
        probe.eraseColor(Color.TRANSPARENT);
        Canvas probeCanvas = new Canvas(probe);

        Drawable drawable = source;
        Rect originalBounds = new Rect(drawable.getBounds());
        int intrinsicWidth = drawable.getIntrinsicWidth() > 0 ? drawable.getIntrinsicWidth() : ANALYSIS_SIZE;
        int intrinsicHeight = drawable.getIntrinsicHeight() > 0 ? drawable.getIntrinsicHeight() : ANALYSIS_SIZE;
        float scale = ANALYSIS_SIZE / (float) Math.max(intrinsicWidth, intrinsicHeight);
        int drawnWidth = Math.max(1, Math.round(intrinsicWidth * scale));
        int drawnHeight = Math.max(1, Math.round(intrinsicHeight * scale));
        int left = (ANALYSIS_SIZE - drawnWidth) / 2;
        int top = (ANALYSIS_SIZE - drawnHeight) / 2;

        try {
            drawable.setBounds(left, top, left + drawnWidth, top + drawnHeight);
            drawable.draw(probeCanvas);

            Rect content = opaqueBounds(probe);
            if (content.isEmpty()) return;

            int filled = 0;
            for (int[] point : SAMPLE_POINTS) {
                int x = content.left + point[0] * content.width() / ANALYSIS_SIZE;
                int y = content.top + point[1] * content.height() / ANALYSIS_SIZE;
                x = Math.max(0, Math.min(ANALYSIS_SIZE - 1, x));
                y = Math.max(0, Math.min(ANALYSIS_SIZE - 1, y));
                if (Color.alpha(probe.getPixel(x, y)) > 26) filled++;
            }

            boolean square = Math.abs(content.width() - content.height()) <= 4;
            boolean round = square && isCircularIcon(probe, content);
            if (round) {
                drawCircularEdgeExtended(canvas, probe, content, size);
                return;
            }

            RectF target = new RectF();
            if (filled == SAMPLE_POINTS.length && square) {
                target.set(0f, 0f, size, size);
            } else {
                canvas.drawColor(TRAY_COLOR);
                float fit = size * CONTAIN_SCALE / Math.max(content.width(), content.height());
                float targetWidth = content.width() * fit;
                float targetHeight = content.height() * fit;
                target.set((size - targetWidth) / 2f, (size - targetHeight) / 2f,
                        (size + targetWidth) / 2f, (size + targetHeight) / 2f);
            }

            Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
            canvas.drawBitmap(probe, content, target, paint);
        } finally {
            drawable.setBounds(originalBounds);
            probe.recycle();
        }
    }

    /**
     * A legacy icon is circular when its visible boundary stays at nearly the same radius in every direction.
     * Sampling the full contour avoids relying on a handful of pixels that miss some app artwork.
     */
    private static boolean isCircularIcon(Bitmap bitmap, Rect content) {
        if (Math.abs(content.width() - content.height()) > 4) return false;

        final int sampleCount = 72;
        final float step = 1f;
        float centerX = content.exactCenterX();
        float centerY = content.exactCenterY();
        float maxRadius = (float) Math.hypot(content.width(), content.height()) * 0.5f;
        float[] radii = new float[sampleCount];
        float minRadius = Float.MAX_VALUE;
        float maxBoundary = 0f;
        float total = 0f;

        for (int i = 0; i < sampleCount; i++) {
            double angle = Math.PI * 2.0 * i / sampleCount;
            float dx = (float) Math.cos(angle);
            float dy = (float) Math.sin(angle);
            float lastOpaqueRadius = -1f;

            for (float radius = 0f; radius <= maxRadius; radius += step) {
                int x = Math.round(centerX + dx * radius);
                int y = Math.round(centerY + dy * radius);
                if (x < content.left || x >= content.right || y < content.top || y >= content.bottom) break;
                if (Color.alpha(bitmap.getPixel(x, y)) > 26) lastOpaqueRadius = radius;
            }

            if (lastOpaqueRadius < 1f) return false;
            radii[i] = lastOpaqueRadius;
            minRadius = Math.min(minRadius, lastOpaqueRadius);
            maxBoundary = Math.max(maxBoundary, lastOpaqueRadius);
            total += lastOpaqueRadius;
        }

        float mean = total / sampleCount;
        if (mean <= 0f || minRadius <= 0f || maxBoundary / minRadius > 1.15f) return false;

        float variance = 0f;
        for (float radius : radii) {
            float difference = radius - mean;
            variance += difference * difference;
        }
        float deviation = (float) Math.sqrt(variance / sampleCount);
        return deviation / mean <= 0.05f;
    }

    /**
     * Keeps the One UI outline even if an unusual drawable cannot be rasterized by the normalizer.
     * Adaptive icons are rebuilt from their layers so a ROM-provided circular mask is not retained.
     */
    private static void drawClippedFallback(Canvas canvas, Drawable source, Rect bounds) {
        int size = Math.min(bounds.width(), bounds.height());
        if (size <= 0) return;

        Rect originalBounds = new Rect(source.getBounds());
        int save = canvas.save();
        try {
            canvas.translate(bounds.left + (bounds.width() - size) / 2f,
                    bounds.top + (bounds.height() - size) / 2f);
            canvas.clipPath(maskPath(size));
            if (source instanceof AdaptiveIconDrawable) {
                drawAdaptive(canvas, (AdaptiveIconDrawable) source, size);
            } else {
                drawLegacy(canvas, source, size);
            }
        } catch (Throwable error) {
            Log.e(TAG, "Clipped icon fallback failed", error);
        } finally {
            try {
                source.setBounds(originalBounds);
            } catch (Throwable error) {
                Log.w(TAG, "Could not restore icon drawable bounds", error);
            }
            canvas.restoreToCount(save);
        }
    }

    /**
     * Extends each circular icon's own perimeter pixel radially into the squircle corners.
     * This preserves multi-colour edges instead of replacing them with a single tray colour.
     */
    private static void drawCircularEdgeExtended(Canvas canvas, Bitmap source, Rect content, int size) {
        int width = source.getWidth();
        int height = source.getHeight();
        int[] sourcePixels = new int[width * height];
        source.getPixels(sourcePixels, 0, width, 0, 0, width, height);

        final int angleCount = 360;
        float[] edgeRadii = new float[angleCount];
        int[] edgeColors = new int[angleCount];
        float centerX = content.exactCenterX();
        float centerY = content.exactCenterY();
        float maxRadius = (float) Math.hypot(
                Math.max(centerX - content.left, content.right - 1 - centerX),
                Math.max(centerY - content.top, content.bottom - 1 - centerY));

        for (int i = 0; i < angleCount; i++) {
            double angle = Math.PI * 2.0 * i / angleCount;
            float dx = (float) Math.cos(angle);
            float dy = (float) Math.sin(angle);
            float lastOpaqueRadius = -1f;

            for (float radius = 0f; radius <= maxRadius; radius += 0.5f) {
                int x = Math.round(centerX + dx * radius);
                int y = Math.round(centerY + dy * radius);
                if (x < content.left || x >= content.right || y < content.top || y >= content.bottom) {
                    break;
                }
                int color = sourcePixels[y * width + x];
                if (Color.alpha(color) >= 220) {
                    lastOpaqueRadius = radius;
                }
            }

            if (lastOpaqueRadius < 1f) {
                lastOpaqueRadius = Math.min(content.width(), content.height()) * 0.46f;
            }

            float sampleRadius = Math.max(0f, lastOpaqueRadius - EDGE_COLOR_INSET);
            int edgeColor = sampleBilinear(sourcePixels, width, height,
                    centerX + dx * sampleRadius, centerY + dy * sampleRadius);
            edgeRadii[i] = lastOpaqueRadius;
            edgeColors[i] = Color.rgb(
                    Color.red(edgeColor), Color.green(edgeColor), Color.blue(edgeColor));
        }

        Bitmap extended = Bitmap.createBitmap(ANALYSIS_SIZE, ANALYSIS_SIZE, Bitmap.Config.ARGB_8888);
        int[] outputPixels = new int[ANALYSIS_SIZE * ANALYSIS_SIZE];
        float targetRadius = ANALYSIS_SIZE * ROUND_ICON_SCALE * 0.5f;
        float outputCenter = ANALYSIS_SIZE * 0.5f;

        for (int y = 0; y < ANALYSIS_SIZE; y++) {
            float dy = y + 0.5f - outputCenter;
            for (int x = 0; x < ANALYSIS_SIZE; x++) {
                float dx = x + 0.5f - outputCenter;
                float radius = (float) Math.hypot(dx, dy);
                double angle = Math.atan2(dy, dx);
                if (angle < 0) angle += Math.PI * 2.0;
                float anglePosition = (float) (angle * angleCount / (Math.PI * 2.0));
                int angleIndex = ((int) Math.floor(anglePosition)) % angleCount;
                int nextAngleIndex = (angleIndex + 1) % angleCount;
                float angleFraction = anglePosition - (float) Math.floor(anglePosition);
                float edgeRadius = edgeRadii[angleIndex]
                        + (edgeRadii[nextAngleIndex] - edgeRadii[angleIndex]) * angleFraction;
                int edgeColor = interpolateColor(
                        edgeColors[angleIndex], edgeColors[nextAngleIndex], angleFraction);

                int color;
                if (radius >= targetRadius) {
                    color = edgeColor;
                } else {
                    float sourceRadius = targetRadius <= 0f ? 0f
                            : radius * edgeRadius / targetRadius;
                    float sourceX = centerX + (float) Math.cos(angle) * sourceRadius;
                    float sourceY = centerY + (float) Math.sin(angle) * sourceRadius;
                    int sourceColor = sampleBilinear(sourcePixels, width, height, sourceX, sourceY);

                    float blendStart = targetRadius - EDGE_BLEND_WIDTH;
                    float blend = smoothStep(blendStart, targetRadius, radius);
                    color = interpolateColor(sourceColor, edgeColor, blend);
                }
                outputPixels[y * ANALYSIS_SIZE + x] = color;
            }
        }

        extended.setPixels(outputPixels, 0, ANALYSIS_SIZE, 0, 0, ANALYSIS_SIZE, ANALYSIS_SIZE);
        Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        canvas.drawBitmap(extended, null, new RectF(0f, 0f, size, size), paint);
        extended.recycle();
    }

    private static float smoothStep(float start, float end, float value) {
        if (end <= start) return value < end ? 0f : 1f;
        float t = Math.max(0f, Math.min(1f, (value - start) / (end - start)));
        return t * t * (3f - 2f * t);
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
        return Math.max(0, Math.min(255,
                Math.round(from + (to - from) * amount)));
    }

    private static int sampleBilinear(int[] pixels, int width, int height, float x, float y) {
        float sampleX = Math.max(0f, Math.min(width - 1f, x));
        float sampleY = Math.max(0f, Math.min(height - 1f, y));
        int x0 = (int) sampleX;
        int y0 = (int) sampleY;
        int x1 = Math.min(width - 1, x0 + 1);
        int y1 = Math.min(height - 1, y0 + 1);
        float fx = sampleX - x0;
        float fy = sampleY - y0;

        int c00 = pixels[y0 * width + x0];
        int c10 = pixels[y0 * width + x1];
        int c01 = pixels[y1 * width + x0];
        int c11 = pixels[y1 * width + x1];

        int alpha = interpolateChannel(Color.alpha(c00), Color.alpha(c10),
                Color.alpha(c01), Color.alpha(c11), fx, fy);
        int red = interpolateChannel(Color.red(c00), Color.red(c10),
                Color.red(c01), Color.red(c11), fx, fy);
        int green = interpolateChannel(Color.green(c00), Color.green(c10),
                Color.green(c01), Color.green(c11), fx, fy);
        int blue = interpolateChannel(Color.blue(c00), Color.blue(c10),
                Color.blue(c01), Color.blue(c11), fx, fy);
        return Color.argb(alpha, red, green, blue);
    }

    private static int interpolateChannel(int c00, int c10, int c01, int c11, float fx, float fy) {
        float top = c00 + (c10 - c00) * fx;
        float bottom = c01 + (c11 - c01) * fx;
        return Math.max(0, Math.min(255, Math.round(top + (bottom - top) * fy)));
    }

    private static Rect opaqueBounds(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int[] pixels = new int[width * height];
        bitmap.getPixels(pixels, 0, width, 0, 0, width, height);

        int left = width;
        int top = height;
        int right = -1;
        int bottom = -1;
        for (int y = 0; y < height; y++) {
            for (int x = 0; x < width; x++) {
                if ((pixels[y * width + x] >>> 24) > 26) {
                    if (x < left) left = x;
                    if (x > right) right = x;
                    if (y < top) top = y;
                    if (y > bottom) bottom = y;
                }
            }
        }
        return right < 0 ? new Rect() : new Rect(left, top, right + 1, bottom + 1);
    }

    private static void drawWithBounds(Canvas canvas, Drawable drawable, Rect bounds) {
        Rect original = new Rect(drawable.getBounds());
        try {
            drawable.setBounds(bounds);
            drawable.draw(canvas);
        } finally {
            drawable.setBounds(original);
        }
    }

    /** The reconstructed One UI squircle path. */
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
