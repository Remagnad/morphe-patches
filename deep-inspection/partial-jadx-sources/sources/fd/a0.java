package fd;

import android.animation.Animator;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetFastRecyclerView;

/* JADX INFO: loaded from: classes2.dex */
public final class a0 implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11024e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ StackedWidgetFastRecyclerView f11025h;

    public /* synthetic */ a0(StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView, int i6) {
        this.f11024e = i6;
        this.f11025h = stackedWidgetFastRecyclerView;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        int i6 = this.f11024e;
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView = this.f11025h;
        switch (i6) {
            case 0:
                gi.k.m(animator, "animator");
                int i10 = StackedWidgetFastRecyclerView.f7104u;
                stackedWidgetFastRecyclerView.g();
                break;
            default:
                gi.k.m(animator, "animator");
                stackedWidgetFastRecyclerView.getFrViewModel().updateIndicatorAlpha(0.0f);
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        switch (this.f11024e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        switch (this.f11024e) {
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
        switch (this.f11024e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }
}
