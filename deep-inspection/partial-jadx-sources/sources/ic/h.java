package ic;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.List;
import lf.i0;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14236e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f14237h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ List f14238i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ IconView f14239j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ LogTag f14240k;

    public /* synthetic */ h(LogTag logTag, int i6, List list, IconView iconView, int i10) {
        this.f14236e = i10;
        this.f14240k = logTag;
        this.f14237h = i6;
        this.f14238i = list;
        this.f14239j = iconView;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator, boolean z2) {
        int i6 = this.f14236e;
        int i10 = this.f14237h;
        List list = this.f14238i;
        IconView iconView = this.f14239j;
        LogTag logTag = this.f14240k;
        switch (i6) {
            case 0:
                gi.k.m(animator, "animation");
                o oVar = (o) logTag;
                LogTagBuildersKt.info(oVar, "dropToExistFolder onAnimationEnd");
                HotseatCellLayout hotseatCellLayout = oVar.f14263h;
                p8.t tVar = new p8.t(oVar, list, 11, iconView);
                HotseatViewModel hotseatViewModel = hotseatCellLayout.f6964n;
                if (hotseatViewModel == null) {
                    gi.k.Z("viewModel");
                    throw null;
                }
                fc.i iVarG = hotseatViewModel.G(i10);
                if (iVarG != null) {
                    hotseatViewModel.A0.l(iVarG, tVar);
                    return;
                }
                return;
            default:
                gi.k.m(animator, "animation");
                WorkspaceCellLayout workspaceCellLayout = (WorkspaceCellLayout) logTag;
                LogTagBuildersKt.info(workspaceCellLayout, "dropToExistFolder onAnimationEnd");
                WorkspaceViewModel viewModel = workspaceCellLayout.getViewModel();
                p8.t tVar2 = new p8.t(workspaceCellLayout, list, 12, iconView);
                i0 i0VarH0 = viewModel.h0(i10);
                if (i0VarH0 != null) {
                    viewModel.T1.l(i0VarH0, tVar2);
                    return;
                }
                return;
        }
    }
}
