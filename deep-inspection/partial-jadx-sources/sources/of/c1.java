package of;

import android.animation.Animator;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayoutContainer;

/* JADX INFO: loaded from: classes2.dex */
public final class c1 implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceCellLayoutContainer f18989e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ float f18990h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ float f18991i;

    public c1(WorkspaceCellLayoutContainer workspaceCellLayoutContainer, float f10, float f11) {
        this.f18989e = workspaceCellLayoutContainer;
        this.f18990h = f10;
        this.f18991i = f11;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        gi.k.m(animator, "animator");
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        gi.k.m(animator, "animator");
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        gi.k.m(animator, "animator");
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        gi.k.m(animator, "animator");
        this.f18989e.setTranslationX(this.f18990h - this.f18991i);
    }
}
