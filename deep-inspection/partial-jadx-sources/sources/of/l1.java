package of;

import android.animation.Animator;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;

/* JADX INFO: loaded from: classes2.dex */
public final class l1 implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceFastRecyclerView f19153e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f19154h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f19155i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f19156j;

    public l1(WorkspaceFastRecyclerView workspaceFastRecyclerView, int i6, boolean z2, int i10) {
        this.f19153e = workspaceFastRecyclerView;
        this.f19154h = i6;
        this.f19155i = z2;
        this.f19156j = i10;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        gi.k.m(animator, "animator");
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        gi.k.m(animator, "animator");
        WorkspaceFastRecyclerView workspaceFastRecyclerView = this.f19153e;
        LogTagBuildersKt.info(workspaceFastRecyclerView, "endDeletePageAnimation");
        FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter = workspaceFastRecyclerView.getAdapter();
        if (adapter != null) {
            adapter.notifyRemoveViewHolder(this.f19154h);
        }
        if (!this.f19155i) {
            int i6 = this.f19156j - 1;
            int i10 = WorkspaceFastRecyclerView.f7525r;
            workspaceFastRecyclerView.setCurrentPage(i6);
        }
        workspaceFastRecyclerView.getWorkspaceFRVModel().w = false;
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
