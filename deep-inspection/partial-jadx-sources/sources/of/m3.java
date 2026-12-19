package of;

import android.graphics.Point;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.dialog.DeletePageDialog;
import com.honeyspace.ui.common.widget.ResizableFrameHolder;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceSharedViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class m3 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ b5 f19179e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m3(b5 b5Var) {
        super(0);
        this.f19179e = b5Var;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        boolean widget_image_cache = Rune.Companion.getWIDGET_IMAGE_CACHE();
        b5 b5Var = this.f19179e;
        if (widget_image_cache) {
            WorkspaceViewModel workspaceViewModelK = b5Var.k();
            if (!workspaceViewModelK.X1) {
                try {
                    workspaceViewModelK.f7577e.unregisterReceiver(workspaceViewModelK.A1);
                } catch (Exception e3) {
                    LogTagBuildersKt.errorInfo(workspaceViewModelK, "exception occurred while unregistering shutdown receiver : " + e3);
                }
            }
        }
        WorkspaceFastRecyclerView workspaceFastRecyclerView = b5Var.H;
        if (workspaceFastRecyclerView == null) {
            gi.k.Z("workspaceFastRecyclerView");
            throw null;
        }
        FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter = workspaceFastRecyclerView.getAdapter();
        if (adapter != null) {
            adapter.release();
        }
        ResizableFrameHolder.clearResizeFrameIfExists$default(b5Var.f18967l, null, 1, null);
        b5Var.j().f7556i = ((Number) b5Var.h().f7551t.getValue()).intValue();
        b5Var.j().f7557j = b5Var.h().getCurrentPage().getValue().intValue();
        b5Var.j().f7558k = b5Var.k().f7605o1;
        b5Var.j().f7559l = b5Var.k().f7608p1;
        WorkspaceSharedViewModel workspaceSharedViewModelJ = b5Var.j();
        HoneyState honeyState = b5Var.I;
        workspaceSharedViewModelJ.getClass();
        gi.k.m(honeyState, "<set-?>");
        workspaceSharedViewModelJ.f7560m = honeyState;
        WorkspaceViewModel workspaceViewModelK2 = b5Var.k();
        if (workspaceViewModelK2.E1 != null && gi.k.d(workspaceViewModelK2.N(), HomeScreen.Grid.INSTANCE)) {
            WorkspaceSharedViewModel workspaceSharedViewModelJ2 = b5Var.j();
            pf.a aVar = b5Var.k().E1;
            if (aVar == null) {
                gi.k.Z("gridUpdater");
                throw null;
            }
            workspaceSharedViewModelJ2.f7561n = new pf.l(aVar, (Point) b5Var.k().D1.getValue(), nm.m.W0(b5Var.k().f0));
        }
        WorkspaceSharedViewModel workspaceSharedViewModelJ3 = b5Var.j();
        workspaceSharedViewModelJ3.getClass();
        LogTagBuildersKt.info(workspaceSharedViewModelJ3, "saveViewModelData - " + workspaceSharedViewModelJ3 + "");
        DeletePageDialog.Companion.closeDialog();
        super/*com.honeyspace.ui.common.entity.HoneyPot*/.onDestroy();
        return mm.n.f17980a;
    }
}
