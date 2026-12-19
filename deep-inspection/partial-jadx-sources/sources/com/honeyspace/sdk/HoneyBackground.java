package com.honeyspace.sdk;

import android.content.res.Resources;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public interface HoneyBackground {

    public static final class DefaultImpls {
        public static int getDimColor(HoneyBackground honeyBackground, BackgroundUtils backgroundUtils) {
            k.m(backgroundUtils, "backgroundUtils");
            return R.color.apps_dim_color;
        }

        public static float getDimFactor(HoneyBackground honeyBackground, Resources resources, BackgroundUtils backgroundUtils) {
            k.m(resources, "res");
            k.m(backgroundUtils, "backgroundUtils");
            return 0.0f;
        }

        public static boolean getNeedToUpdateDimColor(HoneyBackground honeyBackground) {
            return true;
        }

        public static boolean getNeedToUpdateProperty(HoneyBackground honeyBackground) {
            return true;
        }

        public static boolean supportHomeUpBlur(HoneyBackground honeyBackground) {
            return false;
        }

        public static boolean supportHomeUpDim(HoneyBackground honeyBackground) {
            return false;
        }
    }

    float getBlurFactor(BackgroundUtils backgroundUtils);

    float getCapturedBlurFactor();

    int getDimColor(BackgroundUtils backgroundUtils);

    int getDimColorResourceId(BackgroundUtils backgroundUtils);

    float getDimFactor(Resources resources, BackgroundUtils backgroundUtils);

    float getMaxY(Resources resources, BackgroundUtils backgroundUtils);

    boolean getNeedToUpdateDimColor();

    boolean getNeedToUpdateProperty();

    boolean supportHomeUpBlur();

    boolean supportHomeUpDim();
}
