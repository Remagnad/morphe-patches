package of;

import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.source.action.FolderPreClickListener;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class a2 implements FolderPreClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ n2 f18938e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FolderItem f18939h;

    public a2(n2 n2Var, FolderItem folderItem) {
        this.f18938e = n2Var;
        this.f18939h = folderItem;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.sdk.source.action.FolderPreClickListener
    public final boolean onClick(View view, int i6) {
        gi.k.m(view, "view");
        n2 n2Var = this.f18938e;
        MultiSelectMode multiSelectMode = (MultiSelectMode) n2Var.f19187e.f7575d0.getValue();
        if (multiSelectMode != null && multiSelectMode.getVisibility()) {
            IconView iconView = (IconView) view;
            iconView.toggleCheckBox();
            n2Var.w(this.f18939h.getId(), iconView.isChecked());
            return true;
        }
        WorkspaceViewModel workspaceViewModel = n2Var.f19187e;
        if (workspaceViewModel.L1) {
            LogTagBuildersKt.info(n2Var, "folder preClick, state is changing");
            return true;
        }
        HoneyState honeyStateN = workspaceViewModel.N();
        if (!gi.k.d(honeyStateN, HomeScreen.Normal.INSTANCE) && !gi.k.d(honeyStateN, HomeScreen.Drag.INSTANCE)) {
            LogTagBuildersKt.info(n2Var, "folder preClick, state is " + honeyStateN);
            return true;
        }
        if (!gi.k.d(honeyStateN, HomeScreen.Drag.INSTANCE) || !n2Var.f19187e.P) {
            return false;
        }
        LogTagBuildersKt.info(n2Var, "folder preClick, folder is dragging");
        return true;
    }
}
