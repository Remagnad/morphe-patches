package al;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f513e = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f514h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ b f515i;

    public a(b bVar, int i6) {
        this.f515i = bVar;
        this.f514h = i6;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        this.f513e = true;
        super.onAnimationCancel(animator);
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        super.onAnimationEnd(animator);
        if (this.f513e) {
            return;
        }
        b bVar = this.f515i;
        bVar.e(bVar.f519c.a(this.f514h));
        wk.a.f(bVar.f517a).g(false);
    }
}
