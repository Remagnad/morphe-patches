package of;

import android.animation.Animator;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;

/* JADX INFO: loaded from: classes2.dex */
public final class b1 implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceFastRecyclerView f18949e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f18950h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f18951i;

    public b1(WorkspaceFastRecyclerView workspaceFastRecyclerView, int i6, int i10) {
        this.f18949e = workspaceFastRecyclerView;
        this.f18950h = i6;
        this.f18951i = i10;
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
        WorkspaceFastRecyclerView workspaceFastRecyclerView = this.f18949e;
        LogTagBuildersKt.info(workspaceFastRecyclerView, "startAddPageAnimation");
        workspaceFastRecyclerView.bindEmptyViewHolder(this.f18950h);
        workspaceFastRecyclerView.getChildAt(this.f18951i).setVisibility(4);
        workspaceFastRecyclerView.getWorkspaceFRVModel().w = true;
    }
}
