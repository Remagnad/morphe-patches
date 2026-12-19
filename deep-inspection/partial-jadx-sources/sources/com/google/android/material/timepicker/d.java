package com.google.android.material.timepicker;

import android.animation.ValueAnimator;

/* JADX INFO: loaded from: classes.dex */
public final class d implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ClockHandView f5391e;

    public d(ClockHandView clockHandView) {
        this.f5391e = clockHandView;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        float fFloatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        int i6 = ClockHandView.f5343x;
        this.f5391e.c(fFloatValue, true);
    }
}
