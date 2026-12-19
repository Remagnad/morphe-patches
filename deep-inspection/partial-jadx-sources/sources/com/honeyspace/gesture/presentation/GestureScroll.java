package com.honeyspace.gesture.presentation;

import android.view.animation.Interpolator;
import android.view.animation.PathInterpolator;

/* JADX INFO: loaded from: classes.dex */
public class GestureScroll implements Interpolator {
    private static final Interpolator INTERPOLATOR;
    private static final long MAX_DURATION = 350;
    private static final long MIN_DURATION = 250;
    public static final Interpolator SCROLL;
    public static final Interpolator SINE_OUT_80;
    private static final long VERTICAL_LIST_DURATION = 300;
    private boolean mIsGestureScrolling;

    static {
        PathInterpolator pathInterpolator = new PathInterpolator(0.17f, 0.17f, 0.2f, 1.0f);
        SINE_OUT_80 = pathInterpolator;
        INTERPOLATOR = pathInterpolator;
        SCROLL = new Interpolator() { // from class: com.honeyspace.gesture.presentation.GestureScroll.1
            @Override // android.animation.TimeInterpolator
            public float getInterpolation(float f10) {
                float f11 = f10 - 1.0f;
                return (f11 * f11 * f11 * f11 * f11) + 1.0f;
            }
        };
    }

    public static long getDuration(float f10, float f11) {
        return (long) Math.max(250.0f, 350.0f - (((f10 * 100.0f) / f11) * 2.0f));
    }

    public static Interpolator getInterpolator() {
        return INTERPOLATOR;
    }

    @Override // android.animation.TimeInterpolator
    public float getInterpolation(float f10) {
        return (this.mIsGestureScrolling ? INTERPOLATOR : SCROLL).getInterpolation(f10);
    }

    public void set(boolean z2) {
        this.mIsGestureScrolling = z2;
    }
}
