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
import android.graphics.drawable.AdaptiveIconDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.DrawableWrapper;
import android.util.Log;

/** Draws the source icon artwork through the One UI squircle without synthesizing missing pixels. */
public final class IconShape {
    private static final String TAG = "OneUiIconShape";

    // Adaptive icon layers use an outer 18dp region for masking and motion effects.
    // Expanding each 72dp viewport by 25% on every side restores the original 108dp layer canvas.
    private static final float ADAPTIVE_LAYER_INSET = 0.25f;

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
                } catch (RuntimeException | OutOfMemoryError error) {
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
        Bitmap output = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
        output.eraseColor(Color.TRANSPARENT);

        Canvas canvas = new Canvas(output);
        int save = canvas.save();
        canvas.translate((width - size) / 2f, (height - size) / 2f);
        canvas.clipPath(maskPath(size));
        drawSquareSource(canvas, source, size);
        canvas.restoreToCount(save);
        return output;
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
