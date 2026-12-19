package ie;

import android.animation.Animator;
import android.view.View;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskListContainerView;

/* JADX INFO: loaded from: classes2.dex */
public final class z0 implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14533e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskListContainerView f14534h;

    public /* synthetic */ z0(TaskListContainerView taskListContainerView, int i6) {
        this.f14533e = i6;
        this.f14534h = taskListContainerView;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        switch (this.f14533e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i6 = this.f14533e;
        TaskListContainerView taskListContainerView = this.f14534h;
        switch (i6) {
            case 0:
                gi.k.m(animator, "animator");
                View view = taskListContainerView.f7286l;
                if (view != null) {
                    view.setTranslationY(0.0f);
                    return;
                } else {
                    gi.k.Z("animateView");
                    throw null;
                }
            default:
                gi.k.m(animator, "animator");
                View view2 = taskListContainerView.f7286l;
                if (view2 != null) {
                    ViewExtensionKt.setScale(view2, 1.0f);
                    return;
                } else {
                    gi.k.Z("animateView");
                    throw null;
                }
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        switch (this.f14533e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        switch (this.f14533e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }
}
