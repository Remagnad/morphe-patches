package q6;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.support.v4.media.n;

/* JADX INFO: loaded from: classes.dex */
public final class e extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ boolean f20650e = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n f20651h = null;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ j f20652i;

    public e(j jVar) {
        this.f20652i = jVar;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        j jVar = this.f20652i;
        jVar.f20690r = 0;
        jVar.f20684l = null;
        n nVar = this.f20651h;
        if (nVar == null) {
            return;
        }
        android.support.v4.media.e.w(nVar.f587h);
        throw null;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        j jVar = this.f20652i;
        jVar.f20691s.a(0, this.f20650e);
        jVar.f20690r = 2;
        jVar.f20684l = animator;
    }
}
