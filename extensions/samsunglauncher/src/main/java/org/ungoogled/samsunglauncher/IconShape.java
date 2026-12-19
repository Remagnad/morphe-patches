package org.ungoogled.samsunglauncher;

import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.drawable.AdaptiveIconDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.DrawableWrapper;

/** Draws the source icon directly through the One UI squircle without a low-resolution bitmap cache. */
public final class IconShape {
    private static final float ADAPTIVE_LAYER_INSET = 0.25f;

    private IconShape() {
    }

    public static Drawable normalize(Drawable source) {
        if (source == null || source instanceof Shaped) return source;
        return new Shaped(source);
    }

    private static final class Shaped extends DrawableWrapper {
        Shaped(Drawable source) {
            super(source);
        }

        @Override
        public void draw(Canvas canvas) {
            drawClippedSource(canvas, getDrawable(), getBounds());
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

    private static void drawClippedSource(Canvas canvas, Drawable source, Rect bounds) {
        int size = Math.min(bounds.width(), bounds.height());
        if (size <= 0) return;

        int save = canvas.save();
        try {
            canvas.translate(bounds.left + (bounds.width() - size) / 2f,
                    bounds.top + (bounds.height() - size) / 2f);
            canvas.clipPath(maskPath(size));
            drawSquareSource(canvas, source, size);
        } finally {
            canvas.restoreToCount(save);
        }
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
