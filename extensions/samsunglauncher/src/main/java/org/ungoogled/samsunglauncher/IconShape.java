package org.ungoogled.samsunglauncher;

import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Outline;
import android.graphics.PixelFormat;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.AdaptiveIconDrawable;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.DrawableWrapper;

import java.util.HashMap;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * Gives legacy bitmap app icons the platform adaptive-icon silhouette.
 * Transparent circular or rounded-square icons receive a matching backing color so their outer shape is consistent.
 */
public final class IconShape {
    private static final WeakHashMap<Bitmap, Sample> SAMPLES = new WeakHashMap<>();
    private static final int SAMPLE_SIZE = 40;
    private static final float MIN_OPAQUE_COVERAGE = 0.58f;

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
        Sample sample;
        synchronized (SAMPLES) {
            sample = SAMPLES.get(bitmap);
            if (sample == null || sample.generation != generation) {
                sample = inspect(bitmap, generation);
                SAMPLES.put(bitmap, sample);
            }
        }

        return sample.applyMask ? new Masked(source, sample.backgroundColor) : source;
    }

    private static Sample inspect(Bitmap bitmap, int generation) {
        Bitmap readable = bitmap;
        try {
            if (bitmap.getConfig() == Bitmap.Config.HARDWARE) {
                readable = bitmap.copy(Bitmap.Config.ARGB_8888, false);
                if (readable == null) return new Sample(generation, false, Color.TRANSPARENT);
            }

            int width = readable.getWidth();
            int height = readable.getHeight();
            float ratio = width / (float) height;
            if (ratio < 0.90f || ratio > 1.10f) {
                return new Sample(generation, false, Color.TRANSPARENT);
            }

            boolean opaqueCorners = hasOpaqueCorners(readable, width, height);
            Map<Integer, Integer> colors = new HashMap<>();
            int opaquePixels = 0;

            for (int y = 0; y < SAMPLE_SIZE; y++) {
                int py = Math.min(height - 1, y * height / SAMPLE_SIZE);
                for (int x = 0; x < SAMPLE_SIZE; x++) {
                    int px = Math.min(width - 1, x * width / SAMPLE_SIZE);
                    int color = readable.getPixel(px, py);
                    if (Color.alpha(color) < 240) continue;

                    opaquePixels++;
                    int key = ((Color.red(color) >> 4) << 8)
                            | ((Color.green(color) >> 4) << 4)
                            | (Color.blue(color) >> 4);
                    Integer count = colors.get(key);
                    colors.put(key, count == null ? 1 : count + 1);
                }
            }

            float coverage = opaquePixels / (float) (SAMPLE_SIZE * SAMPLE_SIZE);
            if (!opaqueCorners && coverage < MIN_OPAQUE_COVERAGE) {
                return new Sample(generation, false, Color.TRANSPARENT);
            }

            int backgroundColor = Color.TRANSPARENT;
            if (!opaqueCorners) {
                int mostCommon = 0;
                int mostCommonCount = 0;
                for (Map.Entry<Integer, Integer> entry : colors.entrySet()) {
                    if (entry.getValue() > mostCommonCount) {
                        mostCommon = entry.getKey();
                        mostCommonCount = entry.getValue();
                    }
                }
                backgroundColor = Color.rgb(
                        ((mostCommon >> 8) & 0xF) * 17,
                        ((mostCommon >> 4) & 0xF) * 17,
                        (mostCommon & 0xF) * 17);
            }

            return new Sample(generation, true, backgroundColor);
        } catch (Throwable ignored) {
            return new Sample(generation, false, Color.TRANSPARENT);
        } finally {
            if (readable != bitmap && readable != null) readable.recycle();
        }
    }

    private static boolean hasOpaqueCorners(Bitmap bitmap, int width, int height) {
        for (float fraction : new float[]{0.02f, 0.04f}) {
            int x = Math.max(0, (int) (width * fraction));
            int y = Math.max(0, (int) (height * fraction));
            if (!isOpaque(bitmap.getPixel(x, y))
                    || !isOpaque(bitmap.getPixel(width - 1 - x, y))
                    || !isOpaque(bitmap.getPixel(x, height - 1 - y))
                    || !isOpaque(bitmap.getPixel(width - 1 - x, height - 1 - y))) {
                return false;
            }
        }
        return true;
    }

    private static boolean isOpaque(int color) {
        return Color.alpha(color) >= 240;
    }

    private static final class Sample {
        final int generation;
        final boolean applyMask;
        final int backgroundColor;

        Sample(int generation, boolean applyMask, int backgroundColor) {
            this.generation = generation;
            this.applyMask = applyMask;
            this.backgroundColor = backgroundColor;
        }
    }

    private static final class Masked extends DrawableWrapper {
        private final AdaptiveIconDrawable mask = new AdaptiveIconDrawable(
                new ColorDrawable(Color.BLACK),
                new ColorDrawable(Color.TRANSPARENT));
        private final ColorDrawable background;

        Masked(Drawable source, int backgroundColor) {
            this(source, backgroundColor, new Rect(source.getBounds()));
        }

        private Masked(Drawable source, int backgroundColor, Rect originalBounds) {
            super(source);
            background = backgroundColor == Color.TRANSPARENT ? null : new ColorDrawable(backgroundColor);
            setBounds(originalBounds);
        }

        @Override
        protected void onBoundsChange(Rect bounds) {
            super.onBoundsChange(bounds);
            mask.setBounds(bounds);
            if (background != null) background.setBounds(bounds);
        }

        @Override
        public void draw(Canvas canvas) {
            int save = canvas.save();
            try {
                canvas.clipPath(mask.getIconMask());
                if (background != null) background.draw(canvas);
                super.draw(canvas);
            } finally {
                canvas.restoreToCount(save);
            }
        }

        @Override
        public void setAlpha(int alpha) {
            super.setAlpha(alpha);
            if (background != null) background.setAlpha(alpha);
        }

        @Override
        public void setColorFilter(android.graphics.ColorFilter filter) {
            super.setColorFilter(filter);
            if (background != null) background.setColorFilter(filter);
        }

        @Override
        public void setTint(int color) {
            super.setTint(color);
            if (background != null) background.setTint(color);
        }

        @Override
        public void setTintList(ColorStateList tint) {
            super.setTintList(tint);
            if (background != null) background.setTintList(tint);
        }

        @Override
        public void setTintMode(PorterDuff.Mode tintMode) {
            super.setTintMode(tintMode);
            if (background != null) background.setTintMode(tintMode);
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
            return inner == null ? null : new MaskState(inner, background == null ? Color.TRANSPARENT : background.getColor());
        }
    }

    private static final class MaskState extends Drawable.ConstantState {
        private final Drawable.ConstantState inner;
        private final int backgroundColor;

        MaskState(Drawable.ConstantState inner, int backgroundColor) {
            this.inner = inner;
            this.backgroundColor = backgroundColor;
        }

        @Override
        public Drawable newDrawable() {
            return new Masked(inner.newDrawable(), backgroundColor);
        }

        @Override
        public Drawable newDrawable(Resources resources) {
            return new Masked(inner.newDrawable(resources), backgroundColor);
        }

        @Override
        public int getChangingConfigurations() {
            return inner.getChangingConfigurations();
        }
    }
}
