package com.android.systemui.animation;

import android.util.MathUtils;

/* JADX INFO: loaded from: classes.dex */
public final class ShadeInterpolation {
    public static final ShadeInterpolation INSTANCE = new ShadeInterpolation();

    private ShadeInterpolation() {
    }

    public static final float getContentAlpha(float f10, int i6, int i10, float f11) {
        if (9 <= i6) {
            i6 = 9;
        }
        if (20 <= i10) {
            i10 = 20;
        }
        float f12 = (i6 * ((0.95f - f11) / i10)) + f11;
        float f13 = 0.95f > f12 ? f12 : 0.95f;
        float f14 = ((i10 - i6) - 1) * 0.005f;
        if (0.045f <= f14) {
            f14 = 0.045f;
        }
        float f15 = 1;
        float f16 = (f15 - f13) - f14;
        if (f10 < f13) {
            return 0.0f;
        }
        if (f10 <= f15 - f14) {
            if (!(f10 == 1.0f) || f14 >= 0.0f) {
                return (f10 - f13) / f16;
            }
        }
        return 1.0f;
    }

    public static final float getNotificationScrimAlpha(float f10) {
        return INSTANCE.interpolateEaseInOut(MathUtils.constrainedMap(0.0f, 1.0f, 0.0f, 0.5f, f10));
    }

    private final float interpolateEaseInOut(float f10) {
        float f11 = (f10 * 1.2f) - 0.2f;
        if (f11 <= 0.0f) {
            return 0.0f;
        }
        float f12 = 1.0f - f11;
        double d3 = 1.0f;
        return (float) (d3 - ((d3 - Math.cos((3.14159f * f12) * f12)) * ((double) 0.5f)));
    }

    public static final float getContentAlpha(float f10) {
        return INSTANCE.interpolateEaseInOut(MathUtils.constrainedMap(0.0f, 1.0f, 0.3f, 1.0f, f10));
    }
}
