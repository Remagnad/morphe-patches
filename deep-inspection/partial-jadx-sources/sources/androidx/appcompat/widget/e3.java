package androidx.appcompat.widget;

import android.animation.ValueAnimator;

/* JADX INFO: loaded from: classes.dex */
public final class e3 implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1021e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ g3 f1022h;

    public /* synthetic */ e3(g3 g3Var, int i6) {
        this.f1021e = i6;
        this.f1022h = g3Var;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f1021e;
        g3 g3Var = this.f1022h;
        switch (i6) {
            case 0:
                float fFloatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                g3Var.f1038a.setStrokeWidth(fFloatValue);
                g3Var.f1039b = fFloatValue / 2.0f;
                g3Var.invalidateSelf();
                break;
            default:
                float fFloatValue2 = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                g3Var.f1038a.setStrokeWidth(fFloatValue2);
                g3Var.f1039b = fFloatValue2 / 2.0f;
                g3Var.invalidateSelf();
                break;
        }
    }
}
