package com.honeyspace.gesture.presentation;

import android.animation.ValueAnimator;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class c implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6227e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ GestureTaskListView f6228h;

    public /* synthetic */ c(GestureTaskListView gestureTaskListView, int i6) {
        this.f6227e = i6;
        this.f6228h = gestureTaskListView;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f6227e;
        GestureTaskListView gestureTaskListView = this.f6228h;
        switch (i6) {
            case 0:
                GestureTaskListView.getFadeInHomeValueAnimator$lambda$22$lambda$21(gestureTaskListView, valueAnimator);
                break;
            default:
                GestureTaskListView.finishWithFadeInHomeAnimation$lambda$15$lambda$13(gestureTaskListView, valueAnimator);
                break;
        }
    }
}
