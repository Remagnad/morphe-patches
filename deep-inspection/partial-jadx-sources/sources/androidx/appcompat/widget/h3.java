package androidx.appcompat.widget;

import android.animation.ValueAnimator;

/* JADX INFO: loaded from: classes.dex */
public final class h3 implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1062e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i3 f1063h;

    public /* synthetic */ h3(i3 i3Var, int i6) {
        this.f1062e = i6;
        this.f1063h = i3Var;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f1062e;
        i3 i3Var = this.f1063h;
        switch (i6) {
            case 0:
                i3Var.f1074e = (int) ((Float) valueAnimator.getAnimatedValue()).floatValue();
                i3Var.invalidateSelf();
                break;
            default:
                i3Var.f1074e = (int) ((Float) valueAnimator.getAnimatedValue()).floatValue();
                i3Var.invalidateSelf();
                break;
        }
    }
}
