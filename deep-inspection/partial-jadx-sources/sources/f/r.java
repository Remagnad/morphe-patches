package f;

import android.content.Context;
import com.android.homescreen.settings.BnrSetupActivity;
import com.android.quickstep.RecentsActivity;
import com.android.quickstep.RecentsSettingsActivity;
import com.honeyspace.common.di.CoroutineModule_ProvideMainDispatcherFactory;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.performance.PerformanceManager;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.ClassicDexModeHelper;
import com.honeyspace.common.utils.DisplayHelper;
import com.honeyspace.dexservice.SecondaryLauncher;
import com.honeyspace.recents.OverviewEventHandler;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.search.ui.honeypot.presentation.DexSearchTipCardDialogLaunchActivity;
import com.honeyspace.search.ui.honeypot.presentation.privacy.SearchPrivacyPermissionActivity;
import com.honeyspace.search.ui.setting.SearchLocationSettingActivity;
import com.honeyspace.search.ui.setting.SearchMainSettingActivity;
import com.honeyspace.ui.common.model.WorkProfileStringCache;
import com.honeyspace.ui.common.widget.SamsungWidgetSupportedSpans;
import com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeSettings;
import com.samsung.app.honeyspace.edge.appsedge.app.DeletePairAppActivity;
import com.samsung.app.honeyspace.edge.fromrecent.FromRecentActivity;
import com.sec.android.app.launcher.AddItemActivity;
import com.sec.android.app.launcher.Launcher;
import com.sec.android.app.launcher.apppicker.AppPickerActivity;
import com.sec.android.app.launcher.search.SearchActivity;
import dagger.hilt.internal.UnsafeCasts;
import f9.k2;
import f9.p1;
import h8.y2;

/* JADX INFO: loaded from: classes.dex */
public final class r implements b.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f10096a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ androidx.activity.i f10097b;

    public /* synthetic */ r(androidx.activity.i iVar, int i6) {
        this.f10096a = i6;
        this.f10097b = iVar;
    }

    @Override // b.b
    public final void a(Context context) {
        int i6 = this.f10096a;
        androidx.activity.i iVar = this.f10097b;
        switch (i6) {
            case 0:
                androidx.appcompat.app.a aVar = (androidx.appcompat.app.a) iVar;
                w delegate = aVar.getDelegate();
                delegate.c();
                aVar.getSavedStateRegistry().a("androidx:appcompat");
                delegate.f();
                break;
            case 1:
                ((q4.r) iVar).h();
                break;
            case 2:
                q4.s sVar = (q4.s) iVar;
                if (!sVar.f20583l) {
                    sVar.f20583l = true;
                    q4.m mVar = (q4.m) sVar.generatedComponent();
                    BnrSetupActivity bnrSetupActivity = (BnrSetupActivity) UnsafeCasts.unsafeCast(sVar);
                    gl.t tVar = ((gl.i) mVar).f12284a;
                    bnrSetupActivity.generatedComponentManager = (HoneyGeneratedComponentManager) tVar.f12537v.get();
                    bnrSetupActivity.saLogging = (SALogging) tVar.f12462c0.get();
                }
                break;
            case 3:
                ((q4.t) iVar).h();
                break;
            case 4:
                ((q4.t) iVar).h();
                break;
            case 5:
                ((q4.t) iVar).h();
                break;
            case 6:
                ((q4.t) iVar).h();
                break;
            case 7:
                x4.a aVar2 = (x4.a) iVar;
                if (!aVar2.f25147i) {
                    aVar2.f25147i = true;
                    x4.g gVar = (x4.g) aVar2.generatedComponent();
                    RecentsActivity recentsActivity = (RecentsActivity) UnsafeCasts.unsafeCast(aVar2);
                    gl.t tVar2 = ((gl.i) gVar).f12284a;
                    recentsActivity.honeySpaceManagerContainer = (y2) tVar2.P.get();
                    recentsActivity.backgroundManager = (BackgroundManager) tVar2.h1.get();
                    recentsActivity.dexModeHelper = (ClassicDexModeHelper) tVar2.f12487i0.get();
                    recentsActivity.overviewEventHandler = (OverviewEventHandler) tVar2.f12484h2.get();
                    recentsActivity.componentManager = (HoneyGeneratedComponentManager) tVar2.f12537v.get();
                    recentsActivity.globalSettingsDataSource = (GlobalSettingsDataSource) tVar2.f12522r.get();
                    recentsActivity.honeySystemSource = (HoneySystemSource) tVar2.E.get();
                }
                break;
            case 8:
                x4.b bVar = (x4.b) iVar;
                if (!bVar.f25150i) {
                    bVar.f25150i = true;
                    x4.h hVar = (x4.h) bVar.generatedComponent();
                    ((RecentsSettingsActivity) UnsafeCasts.unsafeCast(bVar)).overviewEventHandler = (OverviewEventHandler) ((gl.i) hVar).f12284a.f12484h2.get();
                }
                break;
            case 9:
                x8.e eVar = (x8.e) iVar;
                if (!eVar.f25238i) {
                    eVar.f25238i = true;
                    x8.i iVar2 = (x8.i) eVar.generatedComponent();
                    SecondaryLauncher secondaryLauncher = (SecondaryLauncher) UnsafeCasts.unsafeCast(eVar);
                    gl.t tVar3 = ((gl.i) iVar2).f12284a;
                    secondaryLauncher.honeySpaceManagerContainer = (y2) tVar3.P.get();
                    secondaryLauncher.displayHelper = (DisplayHelper) tVar3.f12518q.get();
                    secondaryLauncher.dexModeHelper = (ClassicDexModeHelper) tVar3.f12487i0.get();
                    secondaryLauncher.mainDispatcher = CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar3.f12461c);
                }
                break;
            case 10:
                r9.d dVar = (r9.d) iVar;
                if (!dVar.f21394i) {
                    dVar.f21394i = true;
                    r9.a aVar3 = (r9.a) dVar.generatedComponent();
                    aVar3.getClass();
                }
                break;
            case 11:
                r9.e eVar2 = (r9.e) iVar;
                if (!eVar2.f21397i) {
                    eVar2.f21397i = true;
                    r9.c cVar = (r9.c) eVar2.generatedComponent();
                    DexSearchTipCardDialogLaunchActivity dexSearchTipCardDialogLaunchActivity = (DexSearchTipCardDialogLaunchActivity) UnsafeCasts.unsafeCast(eVar2);
                    gl.t tVar4 = ((gl.i) cVar).f12284a;
                    dexSearchTipCardDialogLaunchActivity.searchableManager = (p1) tVar4.f12535u0.get();
                    dexSearchTipCardDialogLaunchActivity.tipCardDataManager = (k2) tVar4.f12491j0.get();
                }
                break;
            case 12:
                ba.a aVar4 = (ba.a) iVar;
                if (!aVar4.f3648i) {
                    aVar4.f3648i = true;
                    ba.i iVar3 = (ba.i) aVar4.generatedComponent();
                    ((SearchPrivacyPermissionActivity) UnsafeCasts.unsafeCast(aVar4)).globalSettingsDataSource = (GlobalSettingsDataSource) ((gl.i) iVar3).f12284a.f12522r.get();
                }
                break;
            case 13:
                ca.j jVar = (ca.j) iVar;
                if (!jVar.f4321i) {
                    jVar.f4321i = true;
                    ca.r rVar = (ca.r) jVar.generatedComponent();
                    SearchLocationSettingActivity searchLocationSettingActivity = (SearchLocationSettingActivity) UnsafeCasts.unsafeCast(jVar);
                    gl.t tVar5 = ((gl.i) rVar).f12284a;
                    searchLocationSettingActivity.globalSettingsDataSource = (GlobalSettingsDataSource) tVar5.f12522r.get();
                    searchLocationSettingActivity.foldStateManager = (f9.s) tVar5.T1.get();
                    searchLocationSettingActivity.backgroundManager = (BackgroundManager) tVar5.h1.get();
                }
                break;
            case 14:
                ca.k kVar = (ca.k) iVar;
                if (!kVar.f4324i) {
                    kVar.f4324i = true;
                    ca.w wVar = (ca.w) kVar.generatedComponent();
                    SearchMainSettingActivity searchMainSettingActivity = (SearchMainSettingActivity) UnsafeCasts.unsafeCast(kVar);
                    gl.t tVar6 = ((gl.i) wVar).f12284a;
                    searchMainSettingActivity.globalSettingsDataSource = (GlobalSettingsDataSource) tVar6.f12522r.get();
                    searchMainSettingActivity.foldStateManager = (f9.s) tVar6.T1.get();
                    searchMainSettingActivity.backgroundManager = (BackgroundManager) tVar6.h1.get();
                }
                break;
            case 15:
                bi.t tVar7 = (bi.t) iVar;
                if (!tVar7.f3851i) {
                    tVar7.f3851i = true;
                    bi.k kVar2 = (bi.k) tVar7.generatedComponent();
                    AppsEdgeSettings appsEdgeSettings = (AppsEdgeSettings) UnsafeCasts.unsafeCast(tVar7);
                    gl.t tVar8 = ((gl.i) kVar2).f12284a;
                    appsEdgeSettings.generatedComponentManager = (HoneyGeneratedComponentManager) tVar8.f12537v.get();
                    appsEdgeSettings.globalSettingsDataSource = (GlobalSettingsDataSource) tVar8.f12522r.get();
                    appsEdgeSettings.settingUtils = (pi.k) tVar8.X0.get();
                    appsEdgeSettings.preferencesHelper = (wi.a) tVar8.W0.get();
                    appsEdgeSettings.appLauncher = (gi.a) tVar8.Q1.get();
                    appsEdgeSettings.honeySystemSource = (HoneySystemSource) tVar8.E.get();
                }
                break;
            case 16:
                bi.u uVar = (bi.u) iVar;
                if (!uVar.f3854i) {
                    uVar.f3854i = true;
                    bi.s sVar2 = (bi.s) uVar.generatedComponent();
                    ((DeletePairAppActivity) UnsafeCasts.unsafeCast(uVar)).dbHelper = (ti.w) ((gl.i) sVar2).f12284a.U0.get();
                }
                break;
            case 17:
                kk.e eVar3 = (kk.e) iVar;
                if (!eVar3.f16567i) {
                    eVar3.f16567i = true;
                    kk.c cVar2 = (kk.c) eVar3.generatedComponent();
                    FromRecentActivity fromRecentActivity = (FromRecentActivity) UnsafeCasts.unsafeCast(eVar3);
                    gl.t tVar9 = ((gl.i) cVar2).f12284a;
                    fromRecentActivity.generatedComponentManager = (HoneyGeneratedComponentManager) tVar9.f12537v.get();
                    fromRecentActivity.settingUtils = (pi.k) tVar9.X0.get();
                    fromRecentActivity.reflectionContainer = (mi.e) tVar9.N1.get();
                    fromRecentActivity.runningTaskStateChecker = (li.c) tVar9.P1.get();
                }
                break;
            case 18:
                gl.a0 a0Var = (gl.a0) iVar;
                if (!a0Var.f12258i) {
                    a0Var.f12258i = true;
                    gl.h hVar2 = (gl.h) a0Var.generatedComponent();
                    AddItemActivity addItemActivity = (AddItemActivity) UnsafeCasts.unsafeCast(a0Var);
                    gl.t tVar10 = ((gl.i) hVar2).f12284a;
                    addItemActivity.generatedComponentManager = (HoneyGeneratedComponentManager) tVar10.f12537v.get();
                    addItemActivity.shortcutDataSource = (ShortcutDataSource) tVar10.D.get();
                    addItemActivity.samsungWidgetSupportedSpans = new SamsungWidgetSupportedSpans();
                    addItemActivity.globalSettingsDataSource = (GlobalSettingsDataSource) tVar10.f12522r.get();
                    addItemActivity.saLogging = (SALogging) tVar10.f12462c0.get();
                }
                break;
            case 19:
                gl.b0 b0Var = (gl.b0) iVar;
                if (!b0Var.f12262i) {
                    b0Var.f12262i = true;
                    gl.p0 p0Var = (gl.p0) b0Var.generatedComponent();
                    Launcher launcher = (Launcher) UnsafeCasts.unsafeCast(b0Var);
                    gl.t tVar11 = ((gl.i) p0Var).f12284a;
                    launcher.honeySpaceManagerContainer = (y2) tVar11.P.get();
                    launcher.honeySystemSource = (HoneySystemSource) tVar11.E.get();
                    launcher.secondaryLauncherService = (x8.h) tVar11.z2.get();
                    launcher.taskSwitcherEventHandler = (vl.b) tVar11.A2.get();
                    launcher.moreTaskEventHandler = (ol.c) tVar11.B2.get();
                    launcher.previewWindowEventHandler = (ql.c) tVar11.C2.get();
                    launcher.backgroundManager = (BackgroundManager) tVar11.h1.get();
                    launcher.performanceManager = (PerformanceManager) tVar11.G2.get();
                    launcher.broadcastDispatcher = (BroadcastDispatcher) tVar11.A.get();
                    launcher.deviceStatusSource = (DeviceStatusSource) tVar11.w.get();
                    launcher.saLogging = (SALogging) tVar11.f12462c0.get();
                    launcher.workProfileStringCache = (WorkProfileStringCache) tVar11.f12513o2.get();
                    launcher.settingSALogging = (q4.k0) tVar11.H2.get();
                    launcher.generatedComponentManager = (HoneyGeneratedComponentManager) tVar11.f12537v.get();
                }
                break;
            case 20:
                hl.i iVar4 = (hl.i) iVar;
                if (!iVar4.f13946i) {
                    iVar4.f13946i = true;
                    hl.h hVar3 = (hl.h) iVar4.generatedComponent();
                    AppPickerActivity appPickerActivity = (AppPickerActivity) UnsafeCasts.unsafeCast(iVar4);
                    gl.t tVar12 = ((gl.i) hVar3).f12284a;
                    appPickerActivity.honeySpaceManagerContainer = (y2) tVar12.P.get();
                    appPickerActivity.generatedComponentManager = (HoneyGeneratedComponentManager) tVar12.f12537v.get();
                    appPickerActivity.backgroundManager = (BackgroundManager) tVar12.h1.get();
                    appPickerActivity.componentManager = (HoneyGeneratedComponentManager) tVar12.f12537v.get();
                }
                break;
            default:
                sl.c cVar3 = (sl.c) iVar;
                if (!cVar3.f22632i) {
                    cVar3.f22632i = true;
                    sl.e eVar4 = (sl.e) cVar3.generatedComponent();
                    SearchActivity searchActivity = (SearchActivity) UnsafeCasts.unsafeCast(cVar3);
                    gl.t tVar13 = ((gl.i) eVar4).f12284a;
                    searchActivity.honeySpaceManagerContainer = (y2) tVar13.P.get();
                    searchActivity.globalSettingsDataSource = (GlobalSettingsDataSource) tVar13.f12522r.get();
                    searchActivity.backgroundManager = (BackgroundManager) tVar13.h1.get();
                    searchActivity.oneUiSpaceAccessor = new y8.b((HoneyGeneratedComponentManager) tVar13.f12537v.get());
                    searchActivity.searchableManager = (p1) tVar13.f12535u0.get();
                }
                break;
        }
    }
}
