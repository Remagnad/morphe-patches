package com.android.systemui.animation.back;

import android.util.DisplayMetrics;
import android.view.animation.Interpolator;
import android.view.animation.LinearInterpolator;
import android.view.animation.PathInterpolator;
import android.window.BackEvent;
import com.android.systemui.util.DimensionKt;
import gi.k;
import o4.a;

/* JADX INFO: loaded from: classes.dex */
public final class BackAnimationSpecKt {
    public static final BackAnimationSpec createFloatingSurfaceAnimationSpec(BackAnimationSpec.Companion companion, DisplayMetrics displayMetrics, float f10, float f11, float f12, final Interpolator interpolator, final Interpolator interpolator2, final Interpolator interpolator3) {
        k.m(companion, "<this>");
        k.m(displayMetrics, "displayMetrics");
        k.m(interpolator, "translateXEasing");
        k.m(interpolator2, "translateYEasing");
        k.m(interpolator3, "scaleEasing");
        int i6 = displayMetrics.widthPixels;
        int i10 = displayMetrics.heightPixels;
        float fDpToPx = DimensionKt.dpToPx(Float.valueOf(f10), displayMetrics);
        float fDpToPx2 = DimensionKt.dpToPx(Float.valueOf(f11), displayMetrics);
        float f13 = i6;
        float f14 = 2;
        final float f15 = ((f13 - (f13 * f12)) / f14) - fDpToPx;
        float f16 = i10;
        final float f17 = ((f16 - (f16 * f12)) / f14) - fDpToPx2;
        final float f18 = 1.0f - f12;
        return new BackAnimationSpec() { // from class: com.android.systemui.animation.back.BackAnimationSpecKt.createFloatingSurfaceAnimationSpec.1
            @Override // com.android.systemui.animation.back.BackAnimationSpec
            public final void getBackTransformation(BackEvent backEvent, float f19, BackTransformation backTransformation) {
                k.m(backEvent, "backEvent");
                k.m(backTransformation, "result");
                int i11 = backEvent.getSwipeEdge() == 0 ? 1 : -1;
                float progress = backEvent.getProgress();
                float interpolation = interpolator.getInterpolation(progress);
                float interpolation2 = interpolator2.getInterpolation(f19);
                float interpolation3 = interpolator3.getInterpolation(progress);
                float f20 = f15;
                float f21 = f17;
                float f22 = f18;
                backTransformation.setTranslateX(interpolation * i11 * f20);
                backTransformation.setTranslateY(interpolation2 * f21);
                backTransformation.setScale(1.0f - (interpolation3 * f22));
            }
        };
    }

    public static /* synthetic */ BackAnimationSpec createFloatingSurfaceAnimationSpec$default(BackAnimationSpec.Companion companion, DisplayMetrics displayMetrics, float f10, float f11, float f12, Interpolator interpolator, Interpolator interpolator2, Interpolator interpolator3, int i6, Object obj) {
        Interpolator interpolator4;
        Interpolator interpolator5;
        Interpolator interpolator6;
        if ((i6 & 16) != 0) {
            PathInterpolator pathInterpolator = a.f18548d;
            k.l(pathInterpolator, "STANDARD_DECELERATE");
            interpolator4 = pathInterpolator;
        } else {
            interpolator4 = interpolator;
        }
        if ((i6 & 32) != 0) {
            LinearInterpolator linearInterpolator = a.f18549e;
            k.l(linearInterpolator, "LINEAR");
            interpolator5 = linearInterpolator;
        } else {
            interpolator5 = interpolator2;
        }
        if ((i6 & 64) != 0) {
            PathInterpolator pathInterpolator2 = a.f18548d;
            k.l(pathInterpolator2, "STANDARD_DECELERATE");
            interpolator6 = pathInterpolator2;
        } else {
            interpolator6 = interpolator3;
        }
        return createFloatingSurfaceAnimationSpec(companion, displayMetrics, f10, f11, f12, interpolator4, interpolator5, interpolator6);
    }
}
