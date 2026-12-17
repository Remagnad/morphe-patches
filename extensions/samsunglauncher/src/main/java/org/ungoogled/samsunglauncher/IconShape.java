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
                    Log.w(TAG, "Icon normalization failed; drawing the original icon", error);
                    getDrawable().draw(canvas);
                    return;
                }
            }

            if (rendered != null && !rendered.isRecycled()) {
                canvas.drawBitmap(rendered, null, bounds, bitmapPaint);
            } else {
                getDrawable().draw(canvas);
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
            int diagonalFilled = 0;
            int cardinalFilled = 0;
            for (int i = 0; i < SAMPLE_POINTS.length; i++) {
                int[] point = SAMPLE_POINTS[i];
                int x = content.left + point[0] * content.width() / ANALYSIS_SIZE;
                int y = content.top + point[1] * content.height() / ANALYSIS_SIZE;
                x = Math.max(0, Math.min(ANALYSIS_SIZE - 1, x));
                y = Math.max(0, Math.min(ANALYSIS_SIZE - 1, y));
                if (Color.alpha(probe.getPixel(x, y)) > 26) {
                    filled++;
                    if ((i & 1) == 0) diagonalFilled++;
                    else cardinalFilled++;
                }
            }

            boolean square = Math.abs(content.width() - content.height()) <= 2;
            boolean round = square && cardinalFilled >= 3 && diagonalFilled <= 2;
            RectF target = new RectF();
            if (filled == SAMPLE_POINTS.length && square) {
                target.set(0f, 0f, size, size);
            } else {
                if (round) {
                    canvas.drawColor(sampleCircularBackgroundColor(probe, content));
                } else {
                    canvas.drawColor(TRAY_COLOR);
                }
                float iconScale = round ? ROUND_ICON_SCALE : CONTAIN_SCALE;
                float fit = size * iconScale / Math.max(content.width(), content.height());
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

    private static int sampleCircularBackgroundColor(Bitmap bitmap, Rect content) {
        int centerX = content.centerX();
        int centerY = content.centerY();
        float radius = Math.min(content.width(), content.height()) * 0.46f;
        int red = 0;
        int green = 0;
        int blue = 0;
        int samples = 0;

        for (int i = 0; i < 32; i++) {
            double angle = (Math.PI * 2.0 * i) / 32.0;
            int x = Math.round(centerX + (float) Math.cos(angle) * radius);
            int y = Math.round(centerY + (float) Math.sin(angle) * radius);
            x = Math.max(content.left, Math.min(content.right - 1, x));
            y = Math.max(content.top, Math.min(content.bottom - 1, y));
            int color = bitmap.getPixel(x, y);
            if (Color.alpha(color) < 192) continue;

            red += Color.red(color);
            green += Color.green(color);
            blue += Color.blue(color);
            samples++;
        }

        if (samples == 0) return TRAY_COLOR;
        return Color.rgb(red / samples, green / samples, blue / samples);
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
