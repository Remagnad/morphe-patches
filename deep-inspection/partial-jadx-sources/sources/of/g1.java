package of;

import android.animation.Animator;
import android.view.View;

/* JADX INFO: loaded from: classes2.dex */
public final class g1 implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ View f19071e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ float f19072h;

    public g1(View view, float f10) {
        this.f19071e = view;
        this.f19072h = f10;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        gi.k.m(animator, "animator");
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        gi.k.m(animator, "animator");
        this.f19071e.setTranslationX(this.f19072h);
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        gi.k.m(animator, "animator");
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        gi.k.m(animator, "animator");
    }
}
