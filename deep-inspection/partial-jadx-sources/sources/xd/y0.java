package xd;

import android.animation.ValueAnimator;
import android.view.View;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class y0 implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25607e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f25608h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ValueAnimator f25609i;

    public /* synthetic */ y0(int i6, View view, ValueAnimator valueAnimator) {
        this.f25607e = i6;
        this.f25608h = view;
        this.f25609i = valueAnimator;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f25607e;
        View view = this.f25608h;
        ValueAnimator valueAnimator2 = this.f25609i;
        switch (i6) {
            case 0:
                view.setAlpha(valueAnimator2.getAnimatedFraction());
                break;
            default:
                view.setAlpha(valueAnimator2.getAnimatedFraction());
                break;
        }
    }
}
