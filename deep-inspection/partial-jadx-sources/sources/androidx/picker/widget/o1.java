package androidx.picker.widget;

import android.animation.ValueAnimator;

/* JADX INFO: loaded from: classes.dex */
public final class o1 implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2684e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ t1 f2685h;

    public /* synthetic */ o1(t1 t1Var, int i6) {
        this.f2684e = i6;
        this.f2685h = t1Var;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f2684e;
        t1 t1Var = this.f2685h;
        switch (i6) {
            case 0:
                t1Var.f2767z0 = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                ((SeslSpinningDatePickerSpinner) t1Var.f2662b).invalidate();
                break;
            default:
                t1Var.f2736j0 = ((Integer) valueAnimator.getAnimatedValue()).intValue();
                ((SeslSpinningDatePickerSpinner) t1Var.f2662b).invalidate();
                break;
        }
    }
}
