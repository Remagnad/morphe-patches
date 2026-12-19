package of;

import android.animation.Animator;
import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class a1 implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceFastRecyclerView f18936e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f18937h;

    public a1(int i6, WorkspaceFastRecyclerView workspaceFastRecyclerView) {
        this.f18936e = workspaceFastRecyclerView;
        this.f18937h = i6;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        gi.k.m(animator, "animator");
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        gi.k.m(animator, "animator");
        WorkspaceFastRecyclerView workspaceFastRecyclerView = this.f18936e;
        LogTagBuildersKt.info(workspaceFastRecyclerView, "endAddPageAnimation");
        int i6 = WorkspaceFastRecyclerView.f7525r;
        View viewI = workspaceFastRecyclerView.i(this.f18937h);
        if (viewI != null) {
            viewI.setVisibility(0);
        }
        WorkspaceFastRecyclerViewModel workspaceFRVModel = workspaceFastRecyclerView.getWorkspaceFRVModel();
        pf.k kVar = workspaceFRVModel.saLoggingHelper;
        if (kVar == null) {
            gi.k.Z("saLoggingHelper");
            throw null;
        }
        pf.k.e(kVar, SALogging.Constants.Screen.HOME_PAGE_EDIT, SALogging.Constants.Event.EDIT_ADD_PAGE, ((Number) workspaceFRVModel.f7552u.getValue()).intValue(), null, null, 24);
        workspaceFRVModel.w = false;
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
