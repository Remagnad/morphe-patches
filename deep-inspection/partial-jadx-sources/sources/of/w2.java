package of;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.MultiSelectPanel;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class w2 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f19335e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19336h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ kf.m f19337i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w2(WorkspaceViewModel workspaceViewModel, b5 b5Var, kf.m mVar) {
        super(0);
        this.f19335e = workspaceViewModel;
        this.f19336h = b5Var;
        this.f19337i = mVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        WorkspaceViewModel workspaceViewModel = this.f19335e;
        LogTagBuildersKt.info(workspaceViewModel, "handleCellLayoutLongPress, state = " + workspaceViewModel.N());
        HoneyState honeyStateN = workspaceViewModel.N();
        boolean zD = gi.k.d(honeyStateN, HomeScreen.Normal.INSTANCE);
        kf.m mVar = this.f19337i;
        b5 b5Var = this.f19336h;
        if (!zD) {
            if (gi.k.d(honeyStateN, HomeScreen.Select.INSTANCE)) {
                FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter = mVar.f16525j.getAdapter();
                gi.k.k(adapter, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerViewAdapter");
                n2 n2Var = (n2) adapter;
                MultiSelectPanel multiSelectPanelN = n2Var.n();
                if (multiSelectPanelN != null && !multiSelectPanelN.getSelectedItems().isEmpty()) {
                    BaseItem baseItem = multiSelectPanelN.getSelectedItems().get(0);
                    gi.k.l(baseItem, "selectedItems[0]");
                    IconView itemView = multiSelectPanelN.getItemView(baseItem);
                    if (itemView != null) {
                        BaseItem baseItem2 = multiSelectPanelN.getSelectedItems().get(0);
                        gi.k.l(baseItem2, "selectedItems[0]");
                        n2Var.startDrag(baseItem2, itemView, 0, null);
                    }
                }
            }
            return mm.n.f17980a;
        }
        if (!((Boolean) b5Var.k().f7584h0.getValue()).booleanValue()) {
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(b5Var.getHoneyScreenManager(), HomeScreen.Edit.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
            pf.k.e(workspaceViewModel.e0(), SALogging.Constants.Screen.HOME_PAGE, SALogging.Constants.Event.ENTER_EDIT, 0L, "2", null, 20);
        }
        VibratorUtil vibratorUtil = b5Var.f18976u;
        WorkspaceFastRecyclerView workspaceFastRecyclerView = mVar.f16525j;
        gi.k.l(workspaceFastRecyclerView, "workspaceFastRecyclerView");
        VibratorUtil.performHapticFeedback$default(vibratorUtil, workspaceFastRecyclerView, 0, 2, null);
        return mm.n.f17980a;
    }
}
