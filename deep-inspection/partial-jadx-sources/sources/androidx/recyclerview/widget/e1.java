package androidx.recyclerview.widget;

import android.animation.ValueAnimator;

/* JADX INFO: loaded from: classes.dex */
public final class e1 implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3193e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f3194h;

    public /* synthetic */ e1(RecyclerView recyclerView, int i6) {
        this.f3193e = i6;
        this.f3194h = recyclerView;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f3193e;
        RecyclerView recyclerView = this.f3194h;
        switch (i6) {
            case 0:
                recyclerView.mAnimatedBlackTop = ((Integer) valueAnimator.getAnimatedValue()).intValue();
                recyclerView.invalidate();
                break;
            case 1:
                try {
                    recyclerView.mGoToTopView.setAlpha(((Float) valueAnimator.getAnimatedValue()).floatValue());
                } catch (Exception unused) {
                    return;
                }
                break;
            default:
                try {
                    recyclerView.mGoToTopView.setAlpha(((Float) valueAnimator.getAnimatedValue()).floatValue());
                } catch (Exception unused2) {
                    return;
                }
                break;
        }
    }
}
