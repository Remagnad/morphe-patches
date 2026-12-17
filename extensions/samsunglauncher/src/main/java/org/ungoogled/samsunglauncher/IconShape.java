package org.ungoogled.samsunglauncher;

import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Outline;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.drawable.AdaptiveIconDrawable;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.DrawableWrapper;

import java.util.WeakHashMap;

/**
 * Applies the platform adaptive-icon mask to opaque legacy bitmap icons.
 * Icons that already contain transparent corners or use another drawable type are left untouched.
 */
public final class IconShape {
    private static final WeakHashMap<Bitmap, Sample> SAMPLES = new WeakHashMap<>();

    private IconShape() {
    }

    public static Drawable normalize(Drawable source) {
        if (!(source instanceof BitmapDrawable) || source instanceof Masked) {
            return source;
        }

        Bitmap bitmap = ((BitmapDrawable) source).getBitmap();
        if (bitmap == null || bitmap.isRecycled() || bitmap.getWidth() < 16 || bitmap.getHeight() < 16) {
            return source;
        }

        int generation = bitmap.getGenerationId();
        boolean needsMask;
        synchronized (SAMPLES) {
            Sample sample = SAMPLES.get(bitmap);
            if (sample != null && sample.generation == generation) {
                needsMask = sample.needsMask;
            } else {
                needsMask = hasOpaqueSquareCorners(bitmap);
                SAMPLES.put(bitmap, new Sample(generation, needsMask));
            }
        }

        return needsMask ? new Masked(source) : source;
    }

    private static boolean hasOpaqueSquareCorners(Bitmap bitmap) {
        Bitmap readable = bitmap;
        try {
            if (bitmap.getConfig() == Bitmap.Config.HARDWARE) {
                readable = bitmap.copy(Bitmap.Config.ARGB_8888, false);
                if (readable == null) return false;
            }

            int width = readable.getWidth();
            int height = readable.getHeight();
            float ratio = width / (float) height;
            if (ratio < 0.90f || ratio > 1.10f) return false;

            // Ignore tiny export borders and check all four corners.
            for (float fraction : new float[]{0.02f, 0.04f}) {
                int x = Math.max(0, (int) (width * fraction));
                int y = Math.max(0, (int) (height * fraction));
                if (!isOpaque(readable.getPixel(x, y))
                        || !isOpaque(readable.getPixel(width - 1 - x, y))
                        || !isOpaque(readable.getPixel(x, height - 1 - y))
                        || !isOpaque(readable.getPixel(width - 1 - x, height - 1 - y))) {
                    return false;
                }
            }
            return true;
        } catch (Throwable ignored) {
            return false;
        } finally {
            if (readable != bitmap && readable != null) readable.recycle();
        }
    }

    private static boolean isOpaque(int color) {
        return Color.alpha(color) >= 240;
    }

    private static final class Sample {
        final int generation;
        final boolean needsMask;

        Sample(int generation, boolean needsMask) {
            this.generation = generation;
            this.needsMask = needsMask;
        }
    }

    private static final class Masked extends DrawableWrapper {
        private final AdaptiveIconDrawable mask = new AdaptiveIconDrawable(
                new ColorDrawable(Color.BLACK),
                new ColorDrawable(Color.TRANSPARENT));

        Masked(Drawable source) {
            this(source, new Rect(source.getBounds()));
        }

        private Masked(Drawable source, Rect originalBounds) {
            super(source);
            setBounds(originalBounds);
        }

        @Override
        protected void onBoundsChange(Rect bounds) {
            super.onBoundsChange(bounds);
            mask.setBounds(bounds);
        }

        @Override
        public void draw(Canvas canvas) {
            int save = canvas.save();
            try {
                canvas.clipPath(mask.getIconMask());
                super.draw(canvas);
            } finally {
                canvas.restoreToCount(save);
            }
        }

        @Override
        public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }

        @Override
        public void getOutline(Outline outline) {
            mask.getOutline(outline);
        }

        @Override
        public ConstantState getConstantState() {
            ConstantState inner = getDrawable().getConstantState();
            return inner == null ? null : new MaskState(inner);
        }
    }

    private static final class MaskState extends Drawable.ConstantState {
        private final Drawable.ConstantState inner;

        MaskState(Drawable.ConstantState inner) {
            this.inner = inner;
        }

        @Override
        public Drawable newDrawable() {
            return new Masked(inner.newDrawable());
        }

        @Override
        public Drawable newDrawable(Resources resources) {
            return new Masked(inner.newDrawable(resources));
        }

        @Override
        public int getChangingConfigurations() {
            return inner.getChangingConfigurations();
        }
    }
}
