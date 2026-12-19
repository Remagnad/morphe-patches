package ka;

import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.source.action.FolderPreClickListener;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.ui.common.MultiSelectPanel;
import com.honeyspace.ui.common.databinding.MultiSelectPanelBinding;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.sec.android.app.launcher.R;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class h implements FolderPreClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ q f16266e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FolderItem f16267h;

    public h(q qVar, FolderItem folderItem) {
        this.f16266e = qVar;
        this.f16267h = folderItem;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.sdk.source.action.FolderPreClickListener
    public final boolean onClick(View view, int i6) {
        MultiSelectPanel vm2;
        Object next;
        View view2;
        FrameLayout frameLayout;
        MultiSelectPanelBinding multiSelectPanelBinding;
        gi.k.m(view, "view");
        q qVar = this.f16266e;
        MultiSelectMode multiSelectMode = (MultiSelectMode) qVar.f16329h.f0.getValue();
        if (!(multiSelectMode != null && multiSelectMode.getVisibility())) {
            ApplistViewModel applistViewModel = qVar.f16329h;
            if (applistViewModel.f6693u0) {
                LogTagBuildersKt.info(qVar, "folder preClick, state is changing");
                return true;
            }
            HoneyState honeyState = applistViewModel.f6695v0;
            AppScreen.Drag drag = AppScreen.Drag.INSTANCE;
            if (gi.k.d(honeyState, drag) && qVar.f16329h.h1) {
                LogTagBuildersKt.info(qVar, "folder preClick, folder is dragging");
                return true;
            }
            if (gi.k.d(qVar.f16329h.f6695v0, drag) && !qVar.f16329h.F()) {
                LogTagBuildersKt.info(qVar, "folder preClick, in alphabeticOrderMode");
                return true;
            }
            if (qVar.w) {
                OverlayAppsHelper.INSTANCE.sendSaLoggingForTapFolder();
            }
            return false;
        }
        IconView iconView = (IconView) view;
        iconView.toggleCheckBox();
        int id2 = this.f16267h.getId();
        boolean zIsChecked = iconView.isChecked();
        Iterator it = qVar.f16338q.iterator();
        do {
            vm2 = null;
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((ha.e) next).c().getId() == id2));
        ha.e eVar = (ha.e) next;
        if (eVar != null) {
            Honey parent = qVar.f16330i.getParent();
            if (parent != null && (view2 = parent.getView()) != null && (frameLayout = (FrameLayout) view2.findViewById(R.id.multi_select_panel)) != null && (multiSelectPanelBinding = (MultiSelectPanelBinding) DataBindingUtil.getBinding(frameLayout)) != null) {
                vm2 = multiSelectPanelBinding.getVm();
            }
            if (vm2 != null) {
                if (zIsChecked) {
                    vm2.addItem(eVar.c());
                } else {
                    vm2.removeItem(eVar.c());
                }
            }
        }
        return true;
    }
}
