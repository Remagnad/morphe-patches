package m0;

import android.animation.Animator;
import gi.k;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public final class a implements Animator.AnimatorPauseListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ c f17393e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ c f17394h;

    public a(c cVar, c cVar2) {
        this.f17393e = cVar;
        this.f17394h = cVar2;
    }

    @Override // android.animation.Animator.AnimatorPauseListener
    public final void onAnimationPause(Animator animator) {
        k.m(animator, "animator");
        this.f17393e.invoke(animator);
    }

    @Override // android.animation.Animator.AnimatorPauseListener
    public final void onAnimationResume(Animator animator) {
        k.m(animator, "animator");
        this.f17394h.invoke(animator);
    }
}
