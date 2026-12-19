package eb;

import android.animation.ValueAnimator;
import android.view.View;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class e3 implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9356e = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f9357h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ValueAnimator f9358i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ h3 f9359j;

    public /* synthetic */ e3(h3 h3Var, boolean z2, ValueAnimator valueAnimator) {
        this.f9359j = h3Var;
        this.f9357h = z2;
        this.f9358i = valueAnimator;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        float animatedFraction;
        float animatedFraction2;
        int i6 = this.f9356e;
        ValueAnimator valueAnimator2 = this.f9358i;
        boolean z2 = this.f9357h;
        h3 h3Var = this.f9359j;
        switch (i6) {
            case 0:
                gi.k.m(h3Var, "this$0");
                gi.k.m(valueAnimator, "it");
                if (z2) {
                    animatedFraction2 = valueAnimator2.getAnimatedFraction();
                } else {
                    float f10 = 1;
                    animatedFraction2 = f10 - (valueAnimator2.getAnimatedFraction() * f10);
                }
                h3Var.f9391e.setAlpha(animatedFraction2);
                break;
            default:
                gi.k.m(h3Var, "this$0");
                gi.k.m(valueAnimator, "it");
                if (z2) {
                    animatedFraction = (valueAnimator2.getAnimatedFraction() * 0.7f) + 0.3f;
                } else {
                    float f11 = 1;
                    animatedFraction = f11 - (valueAnimator2.getAnimatedFraction() * f11);
                }
                View view = h3Var.f9391e;
                view.setScaleX(animatedFraction);
                view.setScaleY(animatedFraction);
                break;
        }
    }

    public /* synthetic */ e3(boolean z2, ValueAnimator valueAnimator, h3 h3Var) {
        this.f9357h = z2;
        this.f9358i = valueAnimator;
        this.f9359j = h3Var;
    }
}
