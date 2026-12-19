package gl;

import android.content.Context;
import androidx.lifecycle.ViewModelProvider;
import com.honeyspace.common.di.CoroutineModule_ProvideDefaultDispatcherFactory;
import com.honeyspace.common.di.CoroutineModule_ProvideMainImmediateDispatcherFactory;
import com.honeyspace.common.di.HoneyCoroutineModule_ProvideHoneyScopeFactory;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.plugin.HPluginManager;
import com.honeyspace.common.ui.taskbar.TaskbarController;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.SupportedGridStyle;
import com.honeyspace.common.utils.whitebg.WhiteBgColorUpdater;
import com.honeyspace.recents.OverviewEventHandler;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneyFactory;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyWindowController;
import com.honeyspace.sdk.NavigationModeSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.AppTimerDataSource;
import com.honeyspace.sdk.source.BadgeDataSource;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.systemui.SystemUiProxy;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.entity.HoneyPot_MembersInjector;
import com.honeyspace.ui.common.entity.HoneyUIComponent_MembersInjector;
import com.honeyspace.ui.common.entity.HoneyViewModelStoreOwner;
import com.honeyspace.ui.common.folderlock.LockOperator;
import com.honeyspace.ui.common.gesture.GestureTouchEventTracker;
import com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager;
import com.honeyspace.ui.common.model.WorkProfileStringCache;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.taskbar.DockedTaskbarAnimationHelper;
import com.honeyspace.ui.common.taskbar.HotseatAndTaskbarSALoggingHelper;
import com.honeyspace.ui.common.taskbar.TaskbarInsetController;
import com.honeyspace.ui.common.taskbar.TaskbarVisibilityController;
import com.honeyspace.ui.common.util.BadgeInfoUpdater;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostHolder;
import com.honeyspace.ui.common.widget.ResizableFrameHolder;
import com.honeyspace.ui.common.widget.WidgetFocusOutlineHolder;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import com.samsung.app.honeyspace.edge.appsedge.app.viewmodel.AppsEdgeSettingViewModel;
import dagger.hilt.android.internal.modules.ApplicationContextModule_ProvideContextFactory;
import dagger.hilt.internal.GeneratedComponent;
import eb.h1;
import f9.k2;
import f9.p1;
import f9.t0;
import fd.v0;
import fd.w0;
import hc.k3;
import hc.l3;
import hc.m2;
import hc.n2;
import hc.q1;
import hc.r1;
import hc.x1;
import javax.inject.Provider;
import ka.y1;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import of.b5;
import of.d5;
import xd.f1;
import xd.r0;
import xd.s0;

/* JADX INFO: loaded from: classes2.dex */
public final class n implements Provider {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f12304a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final t f12305b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f12306c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final GeneratedComponent f12307d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final GeneratedComponent f12308e;

    public /* synthetic */ n(t tVar, GeneratedComponent generatedComponent, GeneratedComponent generatedComponent2, int i6, int i10) {
        this.f12304a = i10;
        this.f12305b = tVar;
        this.f12307d = generatedComponent;
        this.f12308e = generatedComponent2;
        this.f12306c = i6;
    }

    @Override // javax.inject.Provider
    public final Object get() {
        Object obj;
        Object obj2;
        Object obj3;
        int i6 = this.f12304a;
        int i10 = this.f12306c;
        t tVar = this.f12305b;
        switch (i6) {
            case 0:
                GeneratedComponent generatedComponent = this.f12308e;
                GeneratedComponent generatedComponent2 = this.f12307d;
                switch (i10) {
                    case 0:
                        o oVar = (o) generatedComponent;
                        qf.d dVar = new qf.d(oVar.f12309a);
                        dVar.honeyInfo = oVar.f12310b;
                        dVar.honeyData = oVar.f12311c;
                        dVar.badgeInfoUpdater = (BadgeInfoUpdater) oVar.f12314f.Q1.get();
                        obj2 = dVar;
                        return obj2;
                    case 1:
                        o oVar2 = (o) generatedComponent;
                        q qVar = (q) generatedComponent2;
                        ra.g0 g0Var = new ra.g0(oVar2.f12309a, (HoneySharedData) qVar.O0.get(), (QuickOptionUtil) qVar.f12372i1.get(), qVar.f12349d, (WhiteBgColorUpdater) qVar.J1.get(), (CoverSyncHelper) qVar.Y0.get(), (CommonSettingsDataSource) tVar.f12542x.get(), (DeviceStatusSource) tVar.w.get(), (SupportedGridStyle) qVar.K1.get(), (TaskbarUtil) qVar.B1.get());
                        q qVar2 = oVar2.f12314f;
                        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(g0Var, (HoneyViewModelStoreOwner) qVar2.f12339a1.get());
                        HoneyUIComponent_MembersInjector.injectViewModelFactory(g0Var, (ViewModelProvider.Factory) qVar2.f12394m3.get());
                        HoneyPot_MembersInjector.injectHoneyInfo(g0Var, oVar2.f12310b);
                        HoneyPot_MembersInjector.injectHoneyData(g0Var, oVar2.f12311c);
                        HoneyPot_MembersInjector.injectHoneyFactory(g0Var, (HoneyFactory) qVar2.f12343b1.get());
                        HoneyPot_MembersInjector.injectHoneyScreenManager(g0Var, (HoneyScreenManager) qVar2.P0.get());
                        t tVar2 = oVar2.f12313e;
                        HoneyPot_MembersInjector.injectBackgroundManager(g0Var, (BackgroundManager) tVar2.h1.get());
                        HoneyPot_MembersInjector.injectHoneySpaceInfo(g0Var, qVar2.f12337a);
                        HoneyPot_MembersInjector.injectHoneyPotScope(g0Var, (CoroutineScope) oVar2.f12316h.get());
                        HoneyPot_MembersInjector.injectAccessibilityUtils(g0Var, (AccessibilityUtils) tVar2.f12478g0.get());
                        HoneyPot_MembersInjector.injectUiLifecycleProvider(g0Var, oVar2.f12317i);
                        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(g0Var, (HoneyGeneratedComponentManager) tVar2.f12537v.get());
                        g0Var.honeyDataSource = (HoneyDataSource) qVar2.W0.get();
                        g0Var.honeyWindowController = (HoneyWindowController) qVar2.A1.get();
                        g0Var.globalSettingsDataSource = (GlobalSettingsDataSource) tVar2.f12522r.get();
                        g0Var.defaultDispatcher = CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar2.f12461c);
                        g0Var.combinedDexInfo = (CombinedDexInfo) qVar2.D1.get();
                        g0Var.appscreenSALogging = (ta.d) qVar2.f12348c2.get();
                        g0Var.appscreenMultiselectPanel = new ta.c(oVar2.f12309a, (CoroutineScope) oVar2.f12316h.get(), (HoneySharedData) qVar2.O0.get(), (HoneyScreenManager) qVar2.P0.get(), (DisableCandidateAppCache) tVar2.B0.get(), (CombinedDexInfo) qVar2.D1.get(), qVar2.f12349d);
                        return g0Var;
                    case 2:
                        return HoneyCoroutineModule_ProvideHoneyScopeFactory.provideHoneyScope(((o) generatedComponent).f12312d, CoroutineModule_ProvideMainImmediateDispatcherFactory.provideMainImmediateDispatcher(tVar.f12461c));
                    case 3:
                        o oVar3 = (o) generatedComponent;
                        q qVar3 = (q) generatedComponent2;
                        y1 y1Var = new y1(oVar3.f12309a, (HoneySharedData) qVar3.O0.get(), (QuickOptionUtil) qVar3.f12372i1.get(), qVar3.f12349d, (CoverSyncHelper) qVar3.Y0.get(), (DeviceStatusSource) tVar.w.get(), (WorkProfileStringCache) tVar.f12513o2.get(), qVar3.f12337a, (CombinedDexInfo) qVar3.D1.get(), (VibratorUtil) qVar3.f12404o3.get(), (ja.d) oVar3.f12319k.get(), (NavigationModeSource) tVar.f12483h0.get(), (TaskbarUtil) qVar3.B1.get());
                        q qVar4 = oVar3.f12314f;
                        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(y1Var, (HoneyViewModelStoreOwner) qVar4.f12339a1.get());
                        HoneyUIComponent_MembersInjector.injectViewModelFactory(y1Var, (ViewModelProvider.Factory) qVar4.f12394m3.get());
                        HoneyPot_MembersInjector.injectHoneyInfo(y1Var, oVar3.f12310b);
                        HoneyPot_MembersInjector.injectHoneyData(y1Var, oVar3.f12311c);
                        HoneyPot_MembersInjector.injectHoneyFactory(y1Var, (HoneyFactory) qVar4.f12343b1.get());
                        HoneyPot_MembersInjector.injectHoneyScreenManager(y1Var, (HoneyScreenManager) qVar4.P0.get());
                        t tVar3 = oVar3.f12313e;
                        HoneyPot_MembersInjector.injectBackgroundManager(y1Var, (BackgroundManager) tVar3.h1.get());
                        HoneyPot_MembersInjector.injectHoneySpaceInfo(y1Var, qVar4.f12337a);
                        HoneyPot_MembersInjector.injectHoneyPotScope(y1Var, (CoroutineScope) oVar3.f12316h.get());
                        HoneyPot_MembersInjector.injectAccessibilityUtils(y1Var, (AccessibilityUtils) tVar3.f12478g0.get());
                        HoneyPot_MembersInjector.injectUiLifecycleProvider(y1Var, oVar3.f12317i);
                        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(y1Var, (HoneyGeneratedComponentManager) tVar3.f12537v.get());
                        y1Var.honeyActionController = (HoneyActionController) qVar4.f12347c1.get();
                        y1Var.broadcastDispatcher = (BroadcastDispatcher) tVar3.A.get();
                        return y1Var;
                    case 4:
                        o oVar4 = (o) generatedComponent;
                        q qVar5 = (q) generatedComponent2;
                        ja.d dVar2 = new ja.d(oVar4.f12309a, (HoneySharedData) qVar5.O0.get(), (CoroutineScope) qVar5.H0.get());
                        t tVar4 = oVar4.f12313e;
                        dVar2.hPluginManager = (HPluginManager) tVar4.M.get();
                        dVar2.globalSettingsDataSource = (GlobalSettingsDataSource) tVar4.f12522r.get();
                        obj3 = dVar2;
                        return obj3;
                    case 5:
                        o oVar5 = (o) generatedComponent;
                        q qVar6 = (q) generatedComponent2;
                        yi.i iVar = new yi.i(oVar5.f12309a, qVar6.f12337a, (HoneySharedData) qVar6.O0.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c), (CoroutineDispatcher) tVar.f12466d0.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), qVar6.f12349d, (gi.m) tVar.S1.get());
                        q qVar7 = oVar5.f12314f;
                        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(iVar, (HoneyViewModelStoreOwner) qVar7.f12339a1.get());
                        HoneyUIComponent_MembersInjector.injectViewModelFactory(iVar, (ViewModelProvider.Factory) qVar7.f12394m3.get());
                        HoneyPot_MembersInjector.injectHoneyInfo(iVar, oVar5.f12310b);
                        HoneyPot_MembersInjector.injectHoneyData(iVar, oVar5.f12311c);
                        HoneyPot_MembersInjector.injectHoneyFactory(iVar, (HoneyFactory) qVar7.f12343b1.get());
                        HoneyPot_MembersInjector.injectHoneyScreenManager(iVar, (HoneyScreenManager) qVar7.P0.get());
                        t tVar5 = oVar5.f12313e;
                        HoneyPot_MembersInjector.injectBackgroundManager(iVar, (BackgroundManager) tVar5.h1.get());
                        HoneyPot_MembersInjector.injectHoneySpaceInfo(iVar, qVar7.f12337a);
                        HoneyPot_MembersInjector.injectHoneyPotScope(iVar, (CoroutineScope) oVar5.f12316h.get());
                        HoneyPot_MembersInjector.injectAccessibilityUtils(iVar, (AccessibilityUtils) tVar5.f12478g0.get());
                        HoneyPot_MembersInjector.injectUiLifecycleProvider(iVar, oVar5.f12317i);
                        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(iVar, (HoneyGeneratedComponentManager) tVar5.f12537v.get());
                        iVar.quickOptionUtil = (QuickOptionUtil) qVar7.f12372i1.get();
                        iVar.honeySystemSource = (HoneySystemSource) tVar5.E.get();
                        iVar.shortcutDataSource = (ShortcutDataSource) tVar5.D.get();
                        iVar.openFolderStore = oVar5.w();
                        iVar.openFolderFactory = oVar5.v();
                        iVar.whiteBgColorUpdater = (WhiteBgColorUpdater) qVar7.J1.get();
                        iVar.globalSettingsDataSourceProvider = tVar5.f12522r;
                        iVar.deviceStatusSource = (DeviceStatusSource) tVar5.w.get();
                        iVar.lockOperator = (LockOperator) qVar7.f12409p3.get();
                        iVar.broadcastDispatcher = (BroadcastDispatcher) tVar5.A.get();
                        iVar.vibratorUtil = (VibratorUtil) qVar7.f12404o3.get();
                        iVar.workProfileStringCache = (WorkProfileStringCache) tVar5.f12513o2.get();
                        iVar.appTimerDataSource = (AppTimerDataSource) tVar5.G1.get();
                        iVar.preferenceSettings = qVar7.f12349d;
                        return iVar;
                    case 6:
                        o oVar6 = (o) generatedComponent;
                        hj.e0 e0Var = new hj.e0(oVar6.f12309a, (HoneySharedData) ((q) generatedComponent2).O0.get(), (HoneySystemSource) tVar.E.get());
                        q qVar8 = oVar6.f12314f;
                        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(e0Var, (HoneyViewModelStoreOwner) qVar8.f12339a1.get());
                        HoneyUIComponent_MembersInjector.injectViewModelFactory(e0Var, (ViewModelProvider.Factory) qVar8.f12394m3.get());
                        HoneyPot_MembersInjector.injectHoneyInfo(e0Var, oVar6.f12310b);
                        HoneyPot_MembersInjector.injectHoneyData(e0Var, oVar6.f12311c);
                        HoneyPot_MembersInjector.injectHoneyFactory(e0Var, (HoneyFactory) qVar8.f12343b1.get());
                        HoneyPot_MembersInjector.injectHoneyScreenManager(e0Var, (HoneyScreenManager) qVar8.P0.get());
                        t tVar6 = oVar6.f12313e;
                        HoneyPot_MembersInjector.injectBackgroundManager(e0Var, (BackgroundManager) tVar6.h1.get());
                        HoneyPot_MembersInjector.injectHoneySpaceInfo(e0Var, qVar8.f12337a);
                        HoneyPot_MembersInjector.injectHoneyPotScope(e0Var, (CoroutineScope) oVar6.f12316h.get());
                        HoneyPot_MembersInjector.injectAccessibilityUtils(e0Var, (AccessibilityUtils) tVar6.f12478g0.get());
                        HoneyPot_MembersInjector.injectUiLifecycleProvider(e0Var, oVar6.f12317i);
                        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(e0Var, (HoneyGeneratedComponentManager) tVar6.f12537v.get());
                        obj3 = e0Var;
                        return obj3;
                    case 7:
                        o oVar7 = (o) generatedComponent;
                        xa.l lVar = new xa.l(oVar7.f12309a, (HoneySharedData) ((q) generatedComponent2).O0.get(), (DeviceStatusSource) tVar.w.get(), (SALogging) tVar.f12462c0.get());
                        q qVar9 = oVar7.f12314f;
                        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(lVar, (HoneyViewModelStoreOwner) qVar9.f12339a1.get());
                        HoneyUIComponent_MembersInjector.injectViewModelFactory(lVar, (ViewModelProvider.Factory) qVar9.f12394m3.get());
                        HoneyPot_MembersInjector.injectHoneyInfo(lVar, oVar7.f12310b);
                        HoneyPot_MembersInjector.injectHoneyData(lVar, oVar7.f12311c);
                        HoneyPot_MembersInjector.injectHoneyFactory(lVar, (HoneyFactory) qVar9.f12343b1.get());
                        HoneyPot_MembersInjector.injectHoneyScreenManager(lVar, (HoneyScreenManager) qVar9.P0.get());
                        t tVar7 = oVar7.f12313e;
                        HoneyPot_MembersInjector.injectBackgroundManager(lVar, (BackgroundManager) tVar7.h1.get());
                        HoneyPot_MembersInjector.injectHoneySpaceInfo(lVar, qVar9.f12337a);
                        HoneyPot_MembersInjector.injectHoneyPotScope(lVar, (CoroutineScope) oVar7.f12316h.get());
                        HoneyPot_MembersInjector.injectAccessibilityUtils(lVar, (AccessibilityUtils) tVar7.f12478g0.get());
                        HoneyPot_MembersInjector.injectUiLifecycleProvider(lVar, oVar7.f12317i);
                        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(lVar, (HoneyGeneratedComponentManager) tVar7.f12537v.get());
                        lVar.honeySystemController = (HoneySystemController) qVar9.R0.get();
                        lVar.globalSettingsDataSource = (GlobalSettingsDataSource) tVar7.f12522r.get();
                        return lVar;
                    case 8:
                        o oVar8 = (o) generatedComponent;
                        oj.g gVar = new oj.g(oVar8.f12309a, (HoneySharedData) ((q) generatedComponent2).O0.get());
                        q qVar10 = oVar8.f12314f;
                        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(gVar, (HoneyViewModelStoreOwner) qVar10.f12339a1.get());
                        HoneyUIComponent_MembersInjector.injectViewModelFactory(gVar, (ViewModelProvider.Factory) qVar10.f12394m3.get());
                        HoneyPot_MembersInjector.injectHoneyInfo(gVar, oVar8.f12310b);
                        HoneyPot_MembersInjector.injectHoneyData(gVar, oVar8.f12311c);
                        HoneyPot_MembersInjector.injectHoneyFactory(gVar, (HoneyFactory) qVar10.f12343b1.get());
                        HoneyPot_MembersInjector.injectHoneyScreenManager(gVar, (HoneyScreenManager) qVar10.P0.get());
                        t tVar8 = oVar8.f12313e;
                        HoneyPot_MembersInjector.injectBackgroundManager(gVar, (BackgroundManager) tVar8.h1.get());
                        HoneyPot_MembersInjector.injectHoneySpaceInfo(gVar, qVar10.f12337a);
                        HoneyPot_MembersInjector.injectHoneyPotScope(gVar, (CoroutineScope) oVar8.f12316h.get());
                        HoneyPot_MembersInjector.injectAccessibilityUtils(gVar, (AccessibilityUtils) tVar8.f12478g0.get());
                        HoneyPot_MembersInjector.injectUiLifecycleProvider(gVar, oVar8.f12317i);
                        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(gVar, (HoneyGeneratedComponentManager) tVar8.f12537v.get());
                        obj = gVar;
                        return obj;
                    case 9:
                        o oVar9 = (o) generatedComponent;
                        Context context = oVar9.f12309a;
                        q qVar11 = (q) generatedComponent2;
                        HoneySystemController honeySystemController = (HoneySystemController) qVar11.R0.get();
                        o9.h hVar = (o9.h) qVar11.f12373i2.get();
                        y9.b bVar = (y9.b) qVar11.f12383k2.get();
                        o9.k kVar = (o9.k) tVar.f12456a2.get();
                        k2 k2Var = (k2) tVar.f12491j0.get();
                        t0 t0Var = (t0) tVar.f12495k0.get();
                        p1 p1Var = (p1) tVar.f12535u0.get();
                        WhiteBgColorUpdater whiteBgColorUpdater = (WhiteBgColorUpdater) qVar11.J1.get();
                        h9.b bVar2 = (h9.b) tVar.f12531t0.get();
                        DeviceStatusSource deviceStatusSource = (DeviceStatusSource) tVar.w.get();
                        aa.g gVar2 = (aa.g) oVar9.f12325q.get();
                        s9.p0 p0Var = (s9.p0) oVar9.f12326r.get();
                        y9.a aVarU = oVar9.u();
                        q qVar12 = oVar9.f12314f;
                        r9.n nVar = new r9.n(context, honeySystemController, hVar, bVar, kVar, k2Var, t0Var, p1Var, whiteBgColorUpdater, bVar2, deviceStatusSource, new r9.q(gVar2, p0Var, aVarU, (y9.b) qVar12.f12383k2.get()), new ba.e(oVar9.f12309a, (WhiteBgColorUpdater) qVar12.J1.get(), (HoneyWindowController) qVar12.A1.get(), oVar9.u()), (f9.s) tVar.T1.get(), (HoneySharedData) qVar11.O0.get());
                        o.k(oVar9, nVar);
                        return nVar;
                    case 10:
                        aa.g gVar3 = new aa.g();
                        gVar3.honeyScreenManager = (HoneyScreenManager) ((o) generatedComponent).f12314f.P0.get();
                        return gVar3;
                    case 11:
                        return new s9.p0();
                    case 12:
                        o oVar10 = (o) generatedComponent;
                        q qVar13 = (q) generatedComponent2;
                        h1 h1Var = new h1(oVar10.f12309a, qVar13.f12337a, (HoneySharedData) qVar13.O0.get(), qVar13.f12349d, CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c), (CoroutineDispatcher) tVar.f12466d0.get(), (CombinedDexInfo) qVar13.D1.get());
                        o.a(oVar10, h1Var);
                        return h1Var;
                    case 13:
                        o oVar11 = (o) generatedComponent;
                        qk.n nVar2 = new qk.n(oVar11.f12309a);
                        o.b(oVar11, nVar2);
                        obj2 = nVar2;
                        return obj2;
                    case 14:
                        o oVar12 = (o) generatedComponent;
                        nb.l lVar2 = new nb.l(oVar12.f12309a, (HoneySharedData) ((q) generatedComponent2).O0.get(), (HoneySystemSource) tVar.E.get());
                        o.c(oVar12, lVar2);
                        obj3 = lVar2;
                        return obj3;
                    case 15:
                        o oVar13 = (o) generatedComponent;
                        q qVar14 = (q) generatedComponent2;
                        xb.m0 m0Var = new xb.m0(oVar13.f12309a, (HoneySharedData) qVar14.O0.get(), new wb.d(oVar13.f12309a, (SALogging) oVar13.f12313e.f12462c0.get()), (QuickOptionUtil) qVar14.f12372i1.get(), (SystemUiProxy) tVar.I1.get(), (ResizableFrameHolder) qVar14.N1.get(), (CommonSettingsDataSource) tVar.f12542x.get(), (WhiteBgColorUpdater) qVar14.J1.get(), (CoverSyncHelper) qVar14.Y0.get(), (SupportedGridStyle) qVar14.K1.get(), (TaskbarVisibilityController) qVar14.E1.get(), (GestureTouchEventTracker) tVar.f12521q2.get(), (SALogging) tVar.f12462c0.get(), (TaskbarUtil) qVar14.B1.get());
                        o.d(oVar13, m0Var);
                        return m0Var;
                    case 16:
                        o oVar14 = (o) generatedComponent;
                        q qVar15 = (q) generatedComponent2;
                        q1 q1VarA = r1.a(oVar14.f12309a, (HoneySharedData) qVar15.O0.get(), (QuickOptionUtil) qVar15.f12372i1.get(), (HoneySystemSource) tVar.E.get(), (ShortcutDataSource) tVar.D.get(), (HoneyActionController) qVar15.f12347c1.get(), (CombinedDexInfo) qVar15.D1.get(), (WhiteBgColorUpdater) qVar15.J1.get(), (DeviceStatusSource) tVar.w.get(), (cc.f) tVar.Z1.get(), (VibratorUtil) qVar15.f12404o3.get(), (HotseatAndTaskbarSALoggingHelper) qVar15.G1.get(), (SALogging) tVar.f12462c0.get(), (TaskbarController) qVar15.H1.get(), (TaskbarUtil) qVar15.B1.get());
                        o.e(oVar14, q1VarA);
                        return q1VarA;
                    case 17:
                        o oVar15 = (o) generatedComponent;
                        q qVar16 = (q) generatedComponent2;
                        x1 x1Var = new x1(oVar15.f12309a, (QuickOptionUtil) qVar16.f12372i1.get(), (HoneySharedData) qVar16.O0.get());
                        o.f(oVar15, x1Var);
                        obj3 = x1Var;
                        return obj3;
                    case 18:
                        o oVar16 = (o) generatedComponent;
                        q qVar17 = (q) generatedComponent2;
                        oc.s sVarA = oc.t.a(oVar16.f12309a, (HoneySharedData) qVar17.O0.get(), (HoneyDataSource) qVar17.W0.get(), (BackgroundUtils) tVar.f12454a0.get(), (CoverSyncHelper) qVar17.Y0.get(), (TaskbarUtil) qVar17.B1.get());
                        o.g(oVar16, sVarA);
                        return sVarA;
                    case 19:
                        o oVar17 = (o) generatedComponent;
                        q qVar18 = (q) generatedComponent2;
                        m2 m2VarA = n2.a(oVar17.f12309a, (HoneySharedData) qVar18.O0.get(), (HoneyActionController) qVar18.f12347c1.get(), (cc.f) tVar.Z1.get(), q.P0(qVar18));
                        o.h(oVar17, m2VarA);
                        return m2VarA;
                    case 20:
                        o oVar18 = (o) generatedComponent;
                        q qVar19 = (q) generatedComponent2;
                        vc.i iVarA = vc.j.a(oVar18.f12309a, (sf.e) tVar.H0.get(), (SystemUiProxy) tVar.I1.get(), (HoneySystemController) qVar19.R0.get(), (HoneySharedData) qVar19.O0.get(), (sf.d) tVar.f12525r2.get(), (RecentStyler) tVar.K0.get());
                        o.i(oVar18, iVarA);
                        return iVarA;
                    case 21:
                        o oVar19 = (o) generatedComponent;
                        q qVar20 = (q) generatedComponent2;
                        k3 k3VarA = l3.a(oVar19.f12309a, (QuickOptionUtil) qVar20.f12372i1.get(), (HoneySharedData) qVar20.O0.get(), (BadgeDataSource) tVar.O0.get(), (VibratorUtil) qVar20.f12404o3.get(), (HoneySystemSource) tVar.E.get(), (DockedTaskbarAnimationHelper) qVar20.f12418r3.get(), (CombinedDexInfo) qVar20.D1.get(), (CommonSettingsDataSource) tVar.f12542x.get(), (HoneySpacePackageSource) qVar20.f12448z1.get());
                        o.j(oVar19, k3VarA);
                        return k3VarA;
                    case 22:
                        o oVar20 = (o) generatedComponent;
                        q qVar21 = (q) generatedComponent2;
                        v0 v0VarA = w0.a(oVar20.f12309a, (HoneySharedData) qVar21.O0.get(), (HoneyAppWidgetHostHolder) qVar21.f12397n1.get(), (WidgetSizeUtil) qVar21.M1.get(), (IntelligentPlatformManager) qVar21.f12423s3.get(), qVar21.f12349d, (VibratorUtil) qVar21.f12404o3.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), (SALogging) tVar.f12462c0.get());
                        o.l(oVar20, v0VarA);
                        return v0VarA;
                    case 23:
                        o oVar21 = (o) generatedComponent;
                        qd.h hVar2 = new qd.h(oVar21.f12309a, (HoneySharedData) ((q) generatedComponent2).O0.get());
                        o.m(oVar21, hVar2);
                        obj = hVar2;
                        return obj;
                    case 24:
                        o oVar22 = (o) generatedComponent;
                        q qVar22 = (q) generatedComponent2;
                        ie.q1 q1VarA2 = ie.r1.a(oVar22.f12309a, (HoneySharedData) qVar22.O0.get(), (OverviewEventHandler) tVar.f12484h2.get(), (sf.d) tVar.f12525r2.get(), (sf.b) tVar.R0.get(), (sf.e) tVar.H0.get(), (sf.f) tVar.f12489i2.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), qVar22.f12349d, (RecentStyler) tVar.K0.get(), (sf.a) tVar.f12493j2.get(), (GestureTouchEventTracker) tVar.f12521q2.get());
                        o.n(oVar22, q1VarA2);
                        return q1VarA2;
                    case 25:
                        o oVar23 = (o) generatedComponent;
                        af.j jVar = new af.j(oVar23.f12309a);
                        o.o(oVar23, jVar);
                        obj2 = jVar;
                        return obj2;
                    case 26:
                        o oVar24 = (o) generatedComponent;
                        q qVar23 = (q) generatedComponent2;
                        r0 r0VarA = s0.a(oVar24.f12309a, ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (HoneySharedData) qVar23.O0.get(), (VibratorUtil) qVar23.f12404o3.get(), o.s(oVar24), (QuickOptionUtil) qVar23.f12372i1.get(), new td.b(oVar24.f12309a), (TaskbarController) qVar23.H1.get(), o.t(oVar24), (f1) qVar23.f12428t3.get(), (HoneyDataSource) qVar23.W0.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), (CoverSyncHelper) qVar23.Y0.get(), (OpenThemeDataSource) tVar.f12548z.get(), (TaskbarInsetController) qVar23.C1.get(), (HoneySystemSource) tVar.E.get(), (TaskbarVisibilityController) qVar23.E1.get(), (DockedTaskbarAnimationHelper) qVar23.f12418r3.get(), (BroadcastDispatcher) tVar.A.get(), (n8.e) tVar.f12483h0.get(), (TaskbarUtil) qVar23.B1.get(), (td.a) qVar23.f12432u3.get());
                        o.p(oVar24, r0VarA);
                        return r0VarA;
                    case 27:
                        o oVar25 = (o) generatedComponent;
                        gf.a0 a0Var = new gf.a0(oVar25.f12309a, (SALogging) tVar.f12462c0.get(), (TaskbarUtil) ((q) generatedComponent2).B1.get());
                        o.q(oVar25, a0Var);
                        obj3 = a0Var;
                        return obj3;
                    case 28:
                        o oVar26 = (o) generatedComponent;
                        q qVar24 = (q) generatedComponent2;
                        b5 b5VarA = d5.a(oVar26.f12309a, (HoneySharedData) qVar24.O0.get(), (HoneyAppWidgetHostHolder) qVar24.f12397n1.get(), (HoneyActionController) qVar24.f12347c1.get(), (HoneySystemSource) tVar.E.get(), (WidgetSizeUtil) qVar24.M1.get(), (ResizableFrameHolder) qVar24.N1.get(), (WidgetFocusOutlineHolder) qVar24.f12436v3.get(), (QuickOptionUtil) qVar24.f12372i1.get(), (WhiteBgColorUpdater) qVar24.J1.get(), (ShortcutDataSource) tVar.D.get(), (IntelligentPlatformManager) qVar24.f12423s3.get(), (CommonSettingsDataSource) tVar.f12542x.get(), (CoverSyncHelper) qVar24.Y0.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c), (VibratorUtil) qVar24.f12404o3.get(), (CombinedDexInfo) qVar24.D1.get(), (HoneySystemController) qVar24.R0.get(), qVar24.f12349d, (NavigationModeSource) tVar.f12483h0.get(), (DeviceStatusSource) tVar.w.get(), (TaskbarUtil) qVar24.B1.get());
                        o.r(oVar26, b5VarA);
                        return b5VarA;
                    default:
                        throw new AssertionError(i10);
                }
            default:
                if (i10 == 0) {
                    return new AppsEdgeSettingViewModel(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (pi.k) tVar.X0.get());
                }
                throw new AssertionError(i10);
        }
    }
}
