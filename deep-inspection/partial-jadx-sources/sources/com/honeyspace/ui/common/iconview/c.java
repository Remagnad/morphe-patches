package com.honeyspace.ui.common.iconview;

import android.animation.ValueAnimator;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class c implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6533e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ IconView f6534h;

    public /* synthetic */ c(IconView iconView, int i6) {
        this.f6533e = i6;
        this.f6534h = iconView;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f6533e;
        IconView iconView = this.f6534h;
        switch (i6) {
            case 0:
                IconView.bounceAnimationCallback$lambda$36$lambda$35(iconView, valueAnimator);
                break;
            default:
                int i10 = HotseatCellLayout.w;
                k.m(iconView, "$iconView");
                k.m(valueAnimator, "it");
                Object animatedValue = valueAnimator.getAnimatedValue();
                k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
                iconView.setScaleX(((Float) animatedValue).floatValue());
                Object animatedValue2 = valueAnimator.getAnimatedValue();
                k.k(animatedValue2, "null cannot be cast to non-null type kotlin.Float");
                iconView.setScaleY(((Float) animatedValue2).floatValue());
                break;
        }
    }
}
