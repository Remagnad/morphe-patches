package androidx.picker.widget;

import android.animation.ValueAnimator;

/* JADX INFO: loaded from: classes.dex */
public final class z0 implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2811e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ e1 f2812h;

    public /* synthetic */ z0(e1 e1Var, int i6) {
        this.f2811e = i6;
        this.f2812h = e1Var;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f2811e;
        e1 e1Var = this.f2812h;
        switch (i6) {
            case 0:
                e1Var.M0 = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                ((SeslNumberPicker) e1Var.f2662b).invalidate();
                break;
            default:
                e1Var.f2579q0 = ((Integer) valueAnimator.getAnimatedValue()).intValue();
                ((SeslNumberPicker) e1Var.f2662b).invalidate();
                break;
        }
    }
}
