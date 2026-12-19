package ie;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;

/* JADX INFO: loaded from: classes2.dex */
public final class e0 extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ j0 f14336e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f14337h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f14338i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ um.a f14339j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ boolean f14340k;

    public e0(j0 j0Var, View view, View view2, um.a aVar, boolean z2) {
        this.f14336e = j0Var;
        this.f14337h = view;
        this.f14338i = view2;
        this.f14339j = aVar;
        this.f14340k = z2;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        gi.k.m(animator, "animation");
        j0 j0Var = this.f14336e;
        LogTagBuildersKt.info(j0Var, "enteringAnimator end");
        View view = this.f14337h;
        if (view != null) {
            view.setTranslationX(0.0f);
        }
        View view2 = this.f14338i;
        if (view2 != null) {
            view2.setTranslationX(0.0f);
        }
        this.f14339j.mo181invoke();
        if (this.f14340k && j0Var.isInTouchMode()) {
            j0Var.requestFocusFromTouch();
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        gi.k.m(animator, "animation");
        j0 j0Var = this.f14336e;
        LogTagBuildersKt.info(j0Var, "enteringAnimator start");
        j0Var.setAlpha(1.0f);
    }
}
