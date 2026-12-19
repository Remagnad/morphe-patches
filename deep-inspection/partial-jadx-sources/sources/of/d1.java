package of;

import android.animation.Animator;
import android.view.View;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;

/* JADX INFO: loaded from: classes2.dex */
public final class d1 implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceFastRecyclerView f19006e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f19007h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f19008i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ float f19009j;

    public d1(WorkspaceFastRecyclerView workspaceFastRecyclerView, int i6, int i10, float f10) {
        this.f19006e = workspaceFastRecyclerView;
        this.f19007h = i6;
        this.f19008i = i10;
        this.f19009j = f10;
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
        int i6 = WorkspaceFastRecyclerView.f7525r;
        WorkspaceFastRecyclerView workspaceFastRecyclerView = this.f19006e;
        View viewI = workspaceFastRecyclerView.i(this.f19007h);
        if (viewI != null) {
            viewI.setVisibility(0);
        }
        View childAt = workspaceFastRecyclerView.getChildAt(this.f19008i);
        if (childAt != null) {
            childAt.setAlpha(0.0f);
            ViewExtensionKt.setScale(childAt, this.f19009j * 0.8f);
        }
    }
}
