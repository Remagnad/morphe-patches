package ka;

import androidx.recyclerview.widget.t2;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.plugin.HPluginManager;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.tips.TipPopup;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistSharedViewModel;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.sec.android.app.launcher.plugins.monetize.Monetize;

/* JADX INFO: loaded from: classes2.dex */
public final class l0 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ y1 f16296e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l0(y1 y1Var) {
        super(0);
        this.f16296e = y1Var;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        y1 y1Var = this.f16296e;
        ga.c cVar = y1Var.f16424v;
        if (cVar == null) {
            gi.k.Z("applistContainerBinding");
            throw null;
        }
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = cVar.f12092h.getAdapter();
        if (adapter != null) {
            adapter.release();
        }
        y1Var.g().f6628h = y1Var.h().T0;
        y1Var.g().f6629i = y1Var.h().U0;
        ApplistSharedViewModel applistSharedViewModelG = y1Var.g();
        String str = y1Var.h().V0;
        applistSharedViewModelG.getClass();
        gi.k.m(str, "<set-?>");
        applistSharedViewModelG.f6630j = str;
        y1Var.g().f6639s = y1Var.h().W1;
        HoneyState honeyState = y1Var.h().f6695v0;
        if (gi.k.d(honeyState, AppScreen.OpenPopupFolder.INSTANCE) ? true : gi.k.d(honeyState, AppScreen.AddWidgetPopupFolder.INSTANCE) ? true : gi.k.d(honeyState, AppScreen.PopupFolderSelect.INSTANCE)) {
            ApplistSharedViewModel applistSharedViewModelG2 = y1Var.g();
            AppScreen.Normal normal = AppScreen.Normal.INSTANCE;
            applistSharedViewModelG2.getClass();
            gi.k.m(normal, "<set-?>");
            applistSharedViewModelG2.f6631k = normal;
        } else if (gi.k.d(honeyState, AppScreen.Grid.INSTANCE)) {
            ApplistSharedViewModel applistSharedViewModelG3 = y1Var.g();
            DeviceStatusSource deviceStatusSource = applistSharedViewModelG3.deviceStatusSource;
            if (deviceStatusSource == null) {
                gi.k.Z("deviceStatusSource");
                throw null;
            }
            if (deviceStatusSource.isMainState(y1Var.j()) == applistSharedViewModelG3.f6638r) {
                applistSharedViewModelG3.f6633m = y1Var.h().f6660j0;
                applistSharedViewModelG3.f6634n = y1Var.h().f6663k0;
                applistSharedViewModelG3.clear();
                applistSharedViewModelG3.f6635o.addAll(y1Var.h().D);
                applistSharedViewModelG3.f6636p.addAll(y1Var.h().E);
                applistSharedViewModelG3.f6637q.addAll(y1Var.h().f6703y0);
                HoneyState honeyState2 = y1Var.h().f6695v0;
                gi.k.m(honeyState2, "<set-?>");
                applistSharedViewModelG3.f6631k = honeyState2;
            } else {
                AppScreen.Normal normal2 = AppScreen.Normal.INSTANCE;
                gi.k.m(normal2, "<set-?>");
                applistSharedViewModelG3.f6631k = normal2;
                y1Var.getHoneyScreenManager().gotoScreen(HomeScreen.Normal.INSTANCE);
            }
        } else {
            ApplistSharedViewModel applistSharedViewModelG4 = y1Var.g();
            HoneyState honeyState3 = y1Var.h().f6695v0;
            applistSharedViewModelG4.getClass();
            gi.k.m(honeyState3, "<set-?>");
            applistSharedViewModelG4.f6631k = honeyState3;
        }
        y1Var.g().f6638r = y1Var.f16413k.isMainState(y1Var.j());
        y1Var.g().f6632l = y1Var.h().f6651f1;
        TipPopup tipPopup = y1Var.f16426y;
        if (tipPopup != null && tipPopup.isShowing()) {
            tipPopup.dismiss(false);
        }
        if (y1Var.j()) {
            fa.q qVar = (fa.q) y1Var.h().f6654h;
            qVar.f10942z.clear();
            qVar.A.clear();
        }
        LogTagBuildersKt.info(y1Var, "unregisterMonetize()");
        if (y1Var.k()) {
            HPluginManager hPluginManager = y1Var.f16418p.hPluginManager;
            if (hPluginManager == null) {
                gi.k.Z("hPluginManager");
                throw null;
            }
            hPluginManager.removePluginListener(Monetize.class);
            ApplistViewModel applistViewModelH = y1Var.h();
            applistViewModelH.getClass();
            LogTagBuildersKt.info(applistViewModelH, "unregister DiscoverValueChangeObserver");
            applistViewModelH.f6648e.getContentResolver().unregisterContentObserver(applistViewModelH.T1);
        }
        super/*com.honeyspace.ui.common.entity.HoneyPot*/.onDestroy();
        return mm.n.f17980a;
    }
}
