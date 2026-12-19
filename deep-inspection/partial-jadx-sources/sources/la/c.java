package la;

import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.ui.common.MultiSelectPanel;
import com.honeyspace.ui.common.databinding.MultiSelectPanelBinding;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class c implements a, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ApplistViewModel f16787e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f16788h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyPot f16789i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneyActionController f16790j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f16791k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final mm.j f16792l;

    public c(ApplistViewModel applistViewModel, ArrayList arrayList, HoneyPot honeyPot, HoneyActionController honeyActionController) {
        gi.k.m(applistViewModel, "viewModel");
        gi.k.m(arrayList, "appItems");
        gi.k.m(honeyPot, "parentHoney");
        this.f16787e = applistViewModel;
        this.f16788h = arrayList;
        this.f16789i = honeyPot;
        this.f16790j = honeyActionController;
        this.f16791k = "AppScreenClickAction";
        this.f16792l = gi.k.G(new r9.b(6, this));
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // la.a
    public final boolean a(View view, ha.e eVar) {
        Object next;
        View view2;
        FrameLayout frameLayout;
        MultiSelectPanelBinding multiSelectPanelBinding;
        gi.k.m(view, ParserConstants.ATTR_ICON);
        HoneyPot honeyPot = this.f16789i;
        if (honeyPot.getHoneyScreenManager().isOnStateTransition()) {
            LogTagBuildersKt.info(this, "onAppClick() skip click item state is in transition");
            return false;
        }
        ApplistViewModel applistViewModel = this.f16787e;
        MultiSelectMode multiSelectMode = (MultiSelectMode) applistViewModel.f0.getValue();
        MultiSelectPanel vm2 = null;
        if (multiSelectMode != null && multiSelectMode.getVisibility()) {
            IconView iconView = (IconView) view;
            iconView.toggleCheckBox();
            int id2 = eVar.c().getId();
            boolean zIsChecked = iconView.isChecked();
            Iterator it = this.f16788h.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!(((ha.e) next).c().getId() == id2));
            ha.e eVar2 = (ha.e) next;
            if (eVar2 != null) {
                Honey parent = honeyPot.getParent();
                if (parent != null && (view2 = parent.getView()) != null && (frameLayout = (FrameLayout) view2.findViewById(R.id.multi_select_panel)) != null && (multiSelectPanelBinding = (MultiSelectPanelBinding) DataBindingUtil.getBinding(frameLayout)) != null) {
                    vm2 = multiSelectPanelBinding.getVm();
                }
                if (vm2 != null) {
                    if (zIsChecked) {
                        vm2.addItem(eVar2.c());
                    } else {
                        vm2.removeItem(eVar2.c());
                    }
                }
            }
            LogTagBuildersKt.info(this, "onAppClick() skip click item while multi select mode");
        } else if (gi.k.d(applistViewModel.f6695v0, AppScreen.Drag.INSTANCE)) {
            LogTagBuildersKt.info(this, "onAppClick() skip click item in drag state");
        } else {
            if (!QuickOptionUtil.Companion.isShowQuickOption()) {
                LogTagBuildersKt.info(this, "onAppClick() id: " + eVar.c().getId() + ", isNewDex: " + applistViewModel.V());
                boolean zV = applistViewModel.V();
                HoneyActionController honeyActionController = this.f16790j;
                if (zV) {
                    honeyActionController.getStartActivity().invoke(honeyPot.getContext(), null, eVar.c());
                    honeyPot.getHoneyScreenManager().gotoScreen(HomeScreen.Normal.INSTANCE);
                } else {
                    honeyActionController.getStartShellTransition().invoke(eVar.c(), view);
                }
                ((SALogging) this.f16792l.getValue()).loggingForLaunchingIcon(honeyPot.getContext(), SALogging.Constants.Screen.APPS_PAGE, "3", eVar.c());
                return false;
            }
            LogTagBuildersKt.info(this, "onAppClick() skip click item quickoption is showing");
        }
        return true;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f16791k;
    }
}
