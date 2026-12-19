package q6;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.support.v4.media.n;

/* JADX INFO: loaded from: classes.dex */
public final class d extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f20646e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f20647h = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ n f20648i = null;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ j f20649j;

    public d(j jVar) {
        this.f20649j = jVar;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        this.f20646e = true;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        j jVar = this.f20649j;
        jVar.f20690r = 0;
        jVar.f20684l = null;
        if (this.f20646e) {
            return;
        }
        boolean z2 = this.f20647h;
        jVar.f20691s.a(z2 ? 8 : 4, z2);
        n nVar = this.f20648i;
        if (nVar == null) {
            return;
        }
        android.support.v4.media.e.w(nVar.f587h);
        throw null;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        j jVar = this.f20649j;
        jVar.f20691s.a(0, this.f20647h);
        jVar.f20690r = 1;
        jVar.f20684l = animator;
        this.f20646e = false;
    }
}
