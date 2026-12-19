package androidx.recyclerview.widget;

import android.animation.ValueAnimator;

/* JADX INFO: loaded from: classes.dex */
public final class b0 implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3121e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f3122h;

    public /* synthetic */ b0(int i6, Object obj) {
        this.f3121e = i6;
        this.f3122h = obj;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f3121e;
        Object obj = this.f3122h;
        switch (i6) {
            case 0:
                int iFloatValue = (int) (((Float) valueAnimator.getAnimatedValue()).floatValue() * 255.0f);
                c0 c0Var = (c0) obj;
                c0Var.f3134c.setAlpha(iFloatValue);
                c0Var.f3135d.setAlpha(iFloatValue);
                c0Var.f3150s.invalidate();
                break;
            case 1:
                ((k0) obj).f3279s = valueAnimator.getAnimatedFraction();
                break;
            default:
                q1 q1Var = (q1) obj;
                q1Var.f3396q = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                q1Var.invalidate();
                break;
        }
    }
}
