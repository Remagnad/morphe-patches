package a7;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;

/* JADX INFO: loaded from: classes.dex */
public final class c extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f162e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ d f163h;

    public /* synthetic */ c(d dVar, int i6) {
        this.f162e = i6;
        this.f163h = dVar;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        switch (this.f162e) {
            case 1:
                this.f163h.f206b.g(false);
                break;
            default:
                super.onAnimationEnd(animator);
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        switch (this.f162e) {
            case 0:
                this.f163h.f206b.g(true);
                break;
            default:
                super.onAnimationStart(animator);
                break;
        }
    }
}
