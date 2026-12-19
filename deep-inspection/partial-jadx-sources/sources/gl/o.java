package gl;

import android.content.Context;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.ViewModelProvider;
import com.honeyspace.common.di.CoroutineModule;
import com.honeyspace.common.di.CoroutineModule_ProvideDefaultDispatcherFactory;
import com.honeyspace.common.di.CoroutineModule_ProvideMainImmediateDispatcherFactory;
import com.honeyspace.common.di.HoneyCoroutineModule;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.performance.DeJankUtils;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.DisplayHelper;
import com.honeyspace.common.utils.whitebg.WhiteBgColorUpdater;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyFactory;
import com.honeyspace.sdk.HoneyInfo;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.HoneyWindowController;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.quickoption.DeepShortcut;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.AppTimerDataSource;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.systemui.SystemUiProxy;
import com.honeyspace.ui.common.LocatedAppBouncing;
import com.honeyspace.ui.common.SPayHandler;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import com.honeyspace.ui.common.entity.HoneyPot_MembersInjector;
import com.honeyspace.ui.common.entity.HoneyUIComponent_MembersInjector;
import com.honeyspace.ui.common.entity.HoneyViewModelStoreOwner;
import com.honeyspace.ui.common.folderlock.LockOperator;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import com.honeyspace.ui.common.model.ContainerDataRetriever;
import com.honeyspace.ui.common.model.FolderStyle;
import com.honeyspace.ui.common.model.WorkProfileStringCache;
import com.honeyspace.ui.common.pagereorder.PageReorder;
import com.honeyspace.ui.common.quickoption.DeepShortcutView;
import com.honeyspace.ui.common.quickoption.DeepShortcutView_MembersInjector;
import com.honeyspace.ui.common.quickoption.NotificationManager;
import com.honeyspace.ui.common.quickoption.NotificationView;
import com.honeyspace.ui.common.quickoption.NotificationView_MembersInjector;
import com.honeyspace.ui.common.quickoption.QuickOptionColorUtils;
import com.honeyspace.ui.common.quickoption.QuickOptionPopup;
import com.honeyspace.ui.common.quickoption.QuickOptionPopup_MembersInjector;
import com.honeyspace.ui.common.tips.TaskbarRecentTips;
import com.honeyspace.ui.common.tips.TaskbarStashTips;
import com.honeyspace.ui.common.tips.TaskbarTips;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.common.util.VibratorUtil;
import dagger.hilt.android.internal.modules.ApplicationContextModule_ProvideContextFactory;
import dagger.internal.DoubleCheck;
import dagger.internal.Factory;
import dagger.internal.InstanceFactory;
import eb.h1;
import eb.o2;
import eb.w2;
import fd.v0;
import hc.k3;
import hc.m2;
import hc.q1;
import hc.x1;
import java.util.Map;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import of.b5;
import xd.r0;
import xd.x0;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends m0 {
    public n A;
    public n B;
    public n C;
    public n D;
    public n E;
    public n F;
    public n G;
    public n H;
    public n I;
    public n J;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f12309a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HoneyInfo f12310b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HoneyData f12311c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final HoneyCoroutineModule f12312d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final t f12313e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final q f12314f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public n f12315g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Provider f12316h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Factory f12317i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public n f12318j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Provider f12319k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public n f12320l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public n f12321m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public n f12322n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public n f12323o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public n f12324p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Provider f12325q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public Provider f12326r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public n f12327s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public n f12328t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public n f12329u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public n f12330v;
    public n w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public n f12331x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public n f12332y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public n f12333z;

    public o(t tVar, q qVar, HoneyCoroutineModule honeyCoroutineModule, Context context, Lifecycle lifecycle, HoneyInfo honeyInfo, HoneyData honeyData) {
        this.f12313e = tVar;
        this.f12314f = qVar;
        this.f12309a = context;
        this.f12310b = honeyInfo;
        this.f12311c = honeyData;
        this.f12312d = honeyCoroutineModule;
        int i6 = 0;
        this.f12315g = new n(tVar, qVar, this, 0, 0);
        this.f12316h = DoubleCheck.provider(new n(tVar, qVar, this, 2, i6));
        this.f12317i = InstanceFactory.createNullable(lifecycle);
        int i10 = 0;
        this.f12318j = new n(tVar, qVar, this, 1, i10);
        this.f12319k = DoubleCheck.provider(new n(tVar, qVar, this, 4, i10));
        this.f12320l = new n(tVar, qVar, this, 3, i10);
        this.f12321m = new n(tVar, qVar, this, 5, i10);
        this.f12322n = new n(tVar, qVar, this, 6, i10);
        this.f12323o = new n(tVar, qVar, this, 7, i10);
        this.f12324p = new n(tVar, qVar, this, 8, i10);
        this.f12325q = DoubleCheck.provider(new n(tVar, qVar, this, 10, i10));
        this.f12326r = DoubleCheck.provider(new n(tVar, qVar, this, 11, i10));
        this.f12327s = new n(tVar, qVar, this, 9, i10);
        this.f12328t = new n(tVar, qVar, this, 12, i10);
        this.f12329u = new n(tVar, qVar, this, 13, i10);
        this.f12330v = new n(tVar, qVar, this, 14, i10);
        this.w = new n(tVar, qVar, this, 15, i10);
        this.f12331x = new n(tVar, qVar, this, 16, i10);
        this.f12332y = new n(tVar, qVar, this, 17, i10);
        this.f12333z = new n(tVar, qVar, this, 18, i10);
        this.A = new n(tVar, qVar, this, 19, i10);
        this.B = new n(tVar, qVar, this, 20, i10);
        this.C = new n(tVar, qVar, this, 21, i10);
        this.D = new n(tVar, qVar, this, 22, i10);
        this.E = new n(tVar, qVar, this, 23, i10);
        this.F = new n(tVar, qVar, this, 24, i10);
        this.G = new n(tVar, qVar, this, 25, i10);
        this.H = new n(tVar, qVar, this, 26, i6);
        this.I = new n(tVar, qVar, this, 27, 0);
        this.J = new n(tVar, qVar, this, 28, 0);
    }

    public static void a(o oVar, h1 h1Var) {
        q qVar = oVar.f12314f;
        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(h1Var, (HoneyViewModelStoreOwner) qVar.f12339a1.get());
        HoneyUIComponent_MembersInjector.injectViewModelFactory(h1Var, (ViewModelProvider.Factory) qVar.f12394m3.get());
        HoneyPot_MembersInjector.injectHoneyInfo(h1Var, oVar.f12310b);
        HoneyPot_MembersInjector.injectHoneyData(h1Var, oVar.f12311c);
        HoneyPot_MembersInjector.injectHoneyFactory(h1Var, (HoneyFactory) qVar.f12343b1.get());
        HoneyPot_MembersInjector.injectHoneyScreenManager(h1Var, (HoneyScreenManager) qVar.P0.get());
        t tVar = oVar.f12313e;
        HoneyPot_MembersInjector.injectBackgroundManager(h1Var, (BackgroundManager) tVar.h1.get());
        HoneyPot_MembersInjector.injectHoneySpaceInfo(h1Var, qVar.f12337a);
        HoneyPot_MembersInjector.injectHoneyPotScope(h1Var, (CoroutineScope) oVar.f12316h.get());
        HoneyPot_MembersInjector.injectAccessibilityUtils(h1Var, (AccessibilityUtils) tVar.f12478g0.get());
        HoneyPot_MembersInjector.injectUiLifecycleProvider(h1Var, oVar.f12317i);
        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(h1Var, (HoneyGeneratedComponentManager) tVar.f12537v.get());
        h1Var.quickOptionUtil = (QuickOptionUtil) qVar.f12372i1.get();
        h1Var.honeySystemSource = (HoneySystemSource) tVar.E.get();
        h1Var.shortcutDataSource = (ShortcutDataSource) tVar.D.get();
        h1Var.openFolderStore = oVar.w();
        h1Var.openFolderFactory = oVar.v();
        h1Var.whiteBgColorUpdater = (WhiteBgColorUpdater) qVar.J1.get();
        h1Var.globalSettingsDataSourceProvider = tVar.f12522r;
        h1Var.deviceStatusSource = (DeviceStatusSource) tVar.w.get();
        h1Var.lockOperator = (LockOperator) qVar.f12409p3.get();
        h1Var.broadcastDispatcher = (BroadcastDispatcher) tVar.A.get();
        h1Var.vibratorUtil = (VibratorUtil) qVar.f12404o3.get();
        h1Var.workProfileStringCache = (WorkProfileStringCache) tVar.f12513o2.get();
        h1Var.appTimerDataSource = (AppTimerDataSource) tVar.G1.get();
        h1Var.preferenceSettings = qVar.f12349d;
        h1Var.systemController = (HoneySystemController) qVar.R0.get();
    }

    public static void b(o oVar, qk.n nVar) {
        q qVar = oVar.f12314f;
        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(nVar, (HoneyViewModelStoreOwner) qVar.f12339a1.get());
        HoneyUIComponent_MembersInjector.injectViewModelFactory(nVar, (ViewModelProvider.Factory) qVar.f12394m3.get());
        HoneyPot_MembersInjector.injectHoneyInfo(nVar, oVar.f12310b);
        HoneyPot_MembersInjector.injectHoneyData(nVar, oVar.f12311c);
        HoneyPot_MembersInjector.injectHoneyFactory(nVar, (HoneyFactory) qVar.f12343b1.get());
        HoneyPot_MembersInjector.injectHoneyScreenManager(nVar, (HoneyScreenManager) qVar.P0.get());
        t tVar = oVar.f12313e;
        HoneyPot_MembersInjector.injectBackgroundManager(nVar, (BackgroundManager) tVar.h1.get());
        HoneyPot_MembersInjector.injectHoneySpaceInfo(nVar, qVar.f12337a);
        HoneyPot_MembersInjector.injectHoneyPotScope(nVar, (CoroutineScope) oVar.f12316h.get());
        HoneyPot_MembersInjector.injectAccessibilityUtils(nVar, (AccessibilityUtils) tVar.f12478g0.get());
        HoneyPot_MembersInjector.injectUiLifecycleProvider(nVar, oVar.f12317i);
        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(nVar, (HoneyGeneratedComponentManager) tVar.f12537v.get());
        nVar.sPayHandler = (SPayHandler) qVar.f12442x1.get();
    }

    public static void c(o oVar, nb.l lVar) {
        q qVar = oVar.f12314f;
        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(lVar, (HoneyViewModelStoreOwner) qVar.f12339a1.get());
        HoneyUIComponent_MembersInjector.injectViewModelFactory(lVar, (ViewModelProvider.Factory) qVar.f12394m3.get());
        HoneyPot_MembersInjector.injectHoneyInfo(lVar, oVar.f12310b);
        HoneyPot_MembersInjector.injectHoneyData(lVar, oVar.f12311c);
        HoneyPot_MembersInjector.injectHoneyFactory(lVar, (HoneyFactory) qVar.f12343b1.get());
        HoneyPot_MembersInjector.injectHoneyScreenManager(lVar, (HoneyScreenManager) qVar.P0.get());
        t tVar = oVar.f12313e;
        HoneyPot_MembersInjector.injectBackgroundManager(lVar, (BackgroundManager) tVar.h1.get());
        HoneyPot_MembersInjector.injectHoneySpaceInfo(lVar, qVar.f12337a);
        HoneyPot_MembersInjector.injectHoneyPotScope(lVar, (CoroutineScope) oVar.f12316h.get());
        HoneyPot_MembersInjector.injectAccessibilityUtils(lVar, (AccessibilityUtils) tVar.f12478g0.get());
        HoneyPot_MembersInjector.injectUiLifecycleProvider(lVar, oVar.f12317i);
        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(lVar, (HoneyGeneratedComponentManager) tVar.f12537v.get());
        lVar.taskbarTips = (TaskbarTips) qVar.O1.get();
    }

    public static void d(o oVar, xb.m0 m0Var) {
        q qVar = oVar.f12314f;
        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(m0Var, (HoneyViewModelStoreOwner) qVar.f12339a1.get());
        HoneyUIComponent_MembersInjector.injectViewModelFactory(m0Var, (ViewModelProvider.Factory) qVar.f12394m3.get());
        HoneyPot_MembersInjector.injectHoneyInfo(m0Var, oVar.f12310b);
        HoneyPot_MembersInjector.injectHoneyData(m0Var, oVar.f12311c);
        HoneyPot_MembersInjector.injectHoneyFactory(m0Var, (HoneyFactory) qVar.f12343b1.get());
        HoneyPot_MembersInjector.injectHoneyScreenManager(m0Var, (HoneyScreenManager) qVar.P0.get());
        t tVar = oVar.f12313e;
        HoneyPot_MembersInjector.injectBackgroundManager(m0Var, (BackgroundManager) tVar.h1.get());
        HoneyPot_MembersInjector.injectHoneySpaceInfo(m0Var, qVar.f12337a);
        HoneyPot_MembersInjector.injectHoneyPotScope(m0Var, (CoroutineScope) oVar.f12316h.get());
        HoneyPot_MembersInjector.injectAccessibilityUtils(m0Var, (AccessibilityUtils) tVar.f12478g0.get());
        HoneyPot_MembersInjector.injectUiLifecycleProvider(m0Var, oVar.f12317i);
        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(m0Var, (HoneyGeneratedComponentManager) tVar.f12537v.get());
        m0Var.honeyDataSource = (HoneyDataSource) qVar.W0.get();
        m0Var.payHandler = (SPayHandler) qVar.f12442x1.get();
        m0Var.honeyWindowController = (HoneyWindowController) qVar.A1.get();
        m0Var.clipDataHelper = (ClipDataHelper) qVar.f12363g1.get();
        m0Var.combinedDexInfo = (CombinedDexInfo) qVar.D1.get();
        m0Var.globalSettingsDataSource = (GlobalSettingsDataSource) tVar.f12522r.get();
        CoroutineModule coroutineModule = tVar.f12461c;
        m0Var.defaultDispatcher = CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(coroutineModule);
        m0Var.mainDispatcher = CoroutineModule_ProvideMainImmediateDispatcherFactory.provideMainImmediateDispatcher(coroutineModule);
        m0Var.minusOnePageUtils = (MinusOnePageUtils) tVar.N0.get();
        m0Var.honeySystemController = (HoneySystemController) qVar.R0.get();
        m0Var.disableCandidateAppCache = (DisableCandidateAppCache) tVar.B0.get();
        m0Var.homescreenMultiselectPanel = new ac.i(oVar.f12309a, (CoroutineScope) oVar.f12316h.get(), (HoneySharedData) qVar.O0.get(), (HoneyScreenManager) qVar.P0.get(), (DisableCandidateAppCache) tVar.B0.get(), qVar.f12337a, (WhiteBgColorUpdater) qVar.J1.get(), (CombinedDexInfo) qVar.D1.get(), qVar.f12349d);
    }

    public static void e(o oVar, q1 q1Var) {
        q qVar = oVar.f12314f;
        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(q1Var, (HoneyViewModelStoreOwner) qVar.f12339a1.get());
        HoneyUIComponent_MembersInjector.injectViewModelFactory(q1Var, (ViewModelProvider.Factory) qVar.f12394m3.get());
        HoneyPot_MembersInjector.injectHoneyInfo(q1Var, oVar.f12310b);
        HoneyPot_MembersInjector.injectHoneyData(q1Var, oVar.f12311c);
        HoneyPot_MembersInjector.injectHoneyFactory(q1Var, (HoneyFactory) qVar.f12343b1.get());
        HoneyPot_MembersInjector.injectHoneyScreenManager(q1Var, (HoneyScreenManager) qVar.P0.get());
        t tVar = oVar.f12313e;
        HoneyPot_MembersInjector.injectBackgroundManager(q1Var, (BackgroundManager) tVar.h1.get());
        HoneyPot_MembersInjector.injectHoneySpaceInfo(q1Var, qVar.f12337a);
        HoneyPot_MembersInjector.injectHoneyPotScope(q1Var, (CoroutineScope) oVar.f12316h.get());
        HoneyPot_MembersInjector.injectAccessibilityUtils(q1Var, (AccessibilityUtils) tVar.f12478g0.get());
        HoneyPot_MembersInjector.injectUiLifecycleProvider(q1Var, oVar.f12317i);
        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(q1Var, (HoneyGeneratedComponentManager) tVar.f12537v.get());
        q1Var.locatedAppBouncing = (LocatedAppBouncing) qVar.q3.get();
        q1Var.preferenceDataSource = qVar.f12349d;
        q1Var.taskbarTips = (TaskbarTips) qVar.O1.get();
        q1Var.clipDataHelper = (ClipDataHelper) qVar.f12363g1.get();
    }

    public static void f(o oVar, x1 x1Var) {
        q qVar = oVar.f12314f;
        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(x1Var, (HoneyViewModelStoreOwner) qVar.f12339a1.get());
        HoneyUIComponent_MembersInjector.injectViewModelFactory(x1Var, (ViewModelProvider.Factory) qVar.f12394m3.get());
        HoneyPot_MembersInjector.injectHoneyInfo(x1Var, oVar.f12310b);
        HoneyPot_MembersInjector.injectHoneyData(x1Var, oVar.f12311c);
        HoneyPot_MembersInjector.injectHoneyFactory(x1Var, (HoneyFactory) qVar.f12343b1.get());
        HoneyPot_MembersInjector.injectHoneyScreenManager(x1Var, (HoneyScreenManager) qVar.P0.get());
        t tVar = oVar.f12313e;
        HoneyPot_MembersInjector.injectBackgroundManager(x1Var, (BackgroundManager) tVar.h1.get());
        HoneyPot_MembersInjector.injectHoneySpaceInfo(x1Var, qVar.f12337a);
        HoneyPot_MembersInjector.injectHoneyPotScope(x1Var, (CoroutineScope) oVar.f12316h.get());
        HoneyPot_MembersInjector.injectAccessibilityUtils(x1Var, (AccessibilityUtils) tVar.f12478g0.get());
        HoneyPot_MembersInjector.injectUiLifecycleProvider(x1Var, oVar.f12317i);
        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(x1Var, (HoneyGeneratedComponentManager) tVar.f12537v.get());
    }

    public static void g(o oVar, oc.s sVar) {
        q qVar = oVar.f12314f;
        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(sVar, (HoneyViewModelStoreOwner) qVar.f12339a1.get());
        HoneyUIComponent_MembersInjector.injectViewModelFactory(sVar, (ViewModelProvider.Factory) qVar.f12394m3.get());
        HoneyPot_MembersInjector.injectHoneyInfo(sVar, oVar.f12310b);
        HoneyPot_MembersInjector.injectHoneyData(sVar, oVar.f12311c);
        HoneyPot_MembersInjector.injectHoneyFactory(sVar, (HoneyFactory) qVar.f12343b1.get());
        HoneyPot_MembersInjector.injectHoneyScreenManager(sVar, (HoneyScreenManager) qVar.P0.get());
        t tVar = oVar.f12313e;
        HoneyPot_MembersInjector.injectBackgroundManager(sVar, (BackgroundManager) tVar.h1.get());
        HoneyPot_MembersInjector.injectHoneySpaceInfo(sVar, qVar.f12337a);
        HoneyPot_MembersInjector.injectHoneyPotScope(sVar, (CoroutineScope) oVar.f12316h.get());
        HoneyPot_MembersInjector.injectAccessibilityUtils(sVar, (AccessibilityUtils) tVar.f12478g0.get());
        HoneyPot_MembersInjector.injectUiLifecycleProvider(sVar, oVar.f12317i);
        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(sVar, (HoneyGeneratedComponentManager) tVar.f12537v.get());
        sVar.globalSettingsDataSource = (GlobalSettingsDataSource) tVar.f12522r.get();
    }

    public static void h(o oVar, m2 m2Var) {
        q qVar = oVar.f12314f;
        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(m2Var, (HoneyViewModelStoreOwner) qVar.f12339a1.get());
        HoneyUIComponent_MembersInjector.injectViewModelFactory(m2Var, (ViewModelProvider.Factory) qVar.f12394m3.get());
        HoneyPot_MembersInjector.injectHoneyInfo(m2Var, oVar.f12310b);
        HoneyPot_MembersInjector.injectHoneyData(m2Var, oVar.f12311c);
        HoneyPot_MembersInjector.injectHoneyFactory(m2Var, (HoneyFactory) qVar.f12343b1.get());
        HoneyPot_MembersInjector.injectHoneyScreenManager(m2Var, (HoneyScreenManager) qVar.P0.get());
        t tVar = oVar.f12313e;
        HoneyPot_MembersInjector.injectBackgroundManager(m2Var, (BackgroundManager) tVar.h1.get());
        HoneyPot_MembersInjector.injectHoneySpaceInfo(m2Var, qVar.f12337a);
        HoneyPot_MembersInjector.injectHoneyPotScope(m2Var, (CoroutineScope) oVar.f12316h.get());
        HoneyPot_MembersInjector.injectAccessibilityUtils(m2Var, (AccessibilityUtils) tVar.f12478g0.get());
        HoneyPot_MembersInjector.injectUiLifecycleProvider(m2Var, oVar.f12317i);
        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(m2Var, (HoneyGeneratedComponentManager) tVar.f12537v.get());
        m2Var.screenManager = (HoneyScreenManager) qVar.P0.get();
    }

    public static void i(o oVar, vc.i iVar) {
        q qVar = oVar.f12314f;
        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(iVar, (HoneyViewModelStoreOwner) qVar.f12339a1.get());
        HoneyUIComponent_MembersInjector.injectViewModelFactory(iVar, (ViewModelProvider.Factory) qVar.f12394m3.get());
        HoneyPot_MembersInjector.injectHoneyInfo(iVar, oVar.f12310b);
        HoneyPot_MembersInjector.injectHoneyData(iVar, oVar.f12311c);
        HoneyPot_MembersInjector.injectHoneyFactory(iVar, (HoneyFactory) qVar.f12343b1.get());
        HoneyPot_MembersInjector.injectHoneyScreenManager(iVar, (HoneyScreenManager) qVar.P0.get());
        t tVar = oVar.f12313e;
        HoneyPot_MembersInjector.injectBackgroundManager(iVar, (BackgroundManager) tVar.h1.get());
        HoneyPot_MembersInjector.injectHoneySpaceInfo(iVar, qVar.f12337a);
        HoneyPot_MembersInjector.injectHoneyPotScope(iVar, (CoroutineScope) oVar.f12316h.get());
        HoneyPot_MembersInjector.injectAccessibilityUtils(iVar, (AccessibilityUtils) tVar.f12478g0.get());
        HoneyPot_MembersInjector.injectUiLifecycleProvider(iVar, oVar.f12317i);
        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(iVar, (HoneyGeneratedComponentManager) tVar.f12537v.get());
        iVar.honeyDataSource = (HoneyDataSource) qVar.W0.get();
        iVar.payHandler = (SPayHandler) qVar.f12442x1.get();
    }

    public static void j(o oVar, k3 k3Var) {
        q qVar = oVar.f12314f;
        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(k3Var, (HoneyViewModelStoreOwner) qVar.f12339a1.get());
        HoneyUIComponent_MembersInjector.injectViewModelFactory(k3Var, (ViewModelProvider.Factory) qVar.f12394m3.get());
        HoneyPot_MembersInjector.injectHoneyInfo(k3Var, oVar.f12310b);
        HoneyPot_MembersInjector.injectHoneyData(k3Var, oVar.f12311c);
        HoneyPot_MembersInjector.injectHoneyFactory(k3Var, (HoneyFactory) qVar.f12343b1.get());
        HoneyPot_MembersInjector.injectHoneyScreenManager(k3Var, (HoneyScreenManager) qVar.P0.get());
        t tVar = oVar.f12313e;
        HoneyPot_MembersInjector.injectBackgroundManager(k3Var, (BackgroundManager) tVar.h1.get());
        HoneyPot_MembersInjector.injectHoneySpaceInfo(k3Var, qVar.f12337a);
        HoneyPot_MembersInjector.injectHoneyPotScope(k3Var, (CoroutineScope) oVar.f12316h.get());
        HoneyPot_MembersInjector.injectAccessibilityUtils(k3Var, (AccessibilityUtils) tVar.f12478g0.get());
        HoneyPot_MembersInjector.injectUiLifecycleProvider(k3Var, oVar.f12317i);
        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(k3Var, (HoneyGeneratedComponentManager) tVar.f12537v.get());
        k3Var.clipDataHelper = (ClipDataHelper) qVar.f12363g1.get();
        k3Var.taskbarTips = (TaskbarTips) qVar.O1.get();
    }

    public static void k(o oVar, r9.n nVar) {
        q qVar = oVar.f12314f;
        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(nVar, (HoneyViewModelStoreOwner) qVar.f12339a1.get());
        HoneyUIComponent_MembersInjector.injectViewModelFactory(nVar, (ViewModelProvider.Factory) qVar.f12394m3.get());
        HoneyPot_MembersInjector.injectHoneyInfo(nVar, oVar.f12310b);
        HoneyPot_MembersInjector.injectHoneyData(nVar, oVar.f12311c);
        HoneyPot_MembersInjector.injectHoneyFactory(nVar, (HoneyFactory) qVar.f12343b1.get());
        HoneyPot_MembersInjector.injectHoneyScreenManager(nVar, (HoneyScreenManager) qVar.P0.get());
        t tVar = oVar.f12313e;
        HoneyPot_MembersInjector.injectBackgroundManager(nVar, (BackgroundManager) tVar.h1.get());
        HoneyPot_MembersInjector.injectHoneySpaceInfo(nVar, qVar.f12337a);
        HoneyPot_MembersInjector.injectHoneyPotScope(nVar, (CoroutineScope) oVar.f12316h.get());
        HoneyPot_MembersInjector.injectAccessibilityUtils(nVar, (AccessibilityUtils) tVar.f12478g0.get());
        HoneyPot_MembersInjector.injectUiLifecycleProvider(nVar, oVar.f12317i);
        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(nVar, (HoneyGeneratedComponentManager) tVar.f12537v.get());
        nVar.honeyWindowController = (HoneyWindowController) qVar.A1.get();
        nVar.searchHoneyPotManager = (e9.d) tVar.f12517p2.get();
        nVar.preferenceDataSource = qVar.f12349d;
    }

    public static void l(o oVar, v0 v0Var) {
        q qVar = oVar.f12314f;
        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(v0Var, (HoneyViewModelStoreOwner) qVar.f12339a1.get());
        HoneyUIComponent_MembersInjector.injectViewModelFactory(v0Var, (ViewModelProvider.Factory) qVar.f12394m3.get());
        HoneyPot_MembersInjector.injectHoneyInfo(v0Var, oVar.f12310b);
        HoneyPot_MembersInjector.injectHoneyData(v0Var, oVar.f12311c);
        HoneyPot_MembersInjector.injectHoneyFactory(v0Var, (HoneyFactory) qVar.f12343b1.get());
        HoneyPot_MembersInjector.injectHoneyScreenManager(v0Var, (HoneyScreenManager) qVar.P0.get());
        t tVar = oVar.f12313e;
        HoneyPot_MembersInjector.injectBackgroundManager(v0Var, (BackgroundManager) tVar.h1.get());
        HoneyPot_MembersInjector.injectHoneySpaceInfo(v0Var, qVar.f12337a);
        HoneyPot_MembersInjector.injectHoneyPotScope(v0Var, (CoroutineScope) oVar.f12316h.get());
        HoneyPot_MembersInjector.injectAccessibilityUtils(v0Var, (AccessibilityUtils) tVar.f12478g0.get());
        HoneyPot_MembersInjector.injectUiLifecycleProvider(v0Var, oVar.f12317i);
        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(v0Var, (HoneyGeneratedComponentManager) tVar.f12537v.get());
    }

    public static void m(o oVar, qd.h hVar) {
        q qVar = oVar.f12314f;
        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(hVar, (HoneyViewModelStoreOwner) qVar.f12339a1.get());
        HoneyUIComponent_MembersInjector.injectViewModelFactory(hVar, (ViewModelProvider.Factory) qVar.f12394m3.get());
        HoneyPot_MembersInjector.injectHoneyInfo(hVar, oVar.f12310b);
        HoneyPot_MembersInjector.injectHoneyData(hVar, oVar.f12311c);
        HoneyPot_MembersInjector.injectHoneyFactory(hVar, (HoneyFactory) qVar.f12343b1.get());
        HoneyPot_MembersInjector.injectHoneyScreenManager(hVar, (HoneyScreenManager) qVar.P0.get());
        t tVar = oVar.f12313e;
        HoneyPot_MembersInjector.injectBackgroundManager(hVar, (BackgroundManager) tVar.h1.get());
        HoneyPot_MembersInjector.injectHoneySpaceInfo(hVar, qVar.f12337a);
        HoneyPot_MembersInjector.injectHoneyPotScope(hVar, (CoroutineScope) oVar.f12316h.get());
        HoneyPot_MembersInjector.injectAccessibilityUtils(hVar, (AccessibilityUtils) tVar.f12478g0.get());
        HoneyPot_MembersInjector.injectUiLifecycleProvider(hVar, oVar.f12317i);
        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(hVar, (HoneyGeneratedComponentManager) tVar.f12537v.get());
        hVar.globalSettingsDataSource = (GlobalSettingsDataSource) tVar.f12522r.get();
    }

    public static void n(o oVar, ie.q1 q1Var) {
        q qVar = oVar.f12314f;
        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(q1Var, (HoneyViewModelStoreOwner) qVar.f12339a1.get());
        HoneyUIComponent_MembersInjector.injectViewModelFactory(q1Var, (ViewModelProvider.Factory) qVar.f12394m3.get());
        HoneyPot_MembersInjector.injectHoneyInfo(q1Var, oVar.f12310b);
        HoneyPot_MembersInjector.injectHoneyData(q1Var, oVar.f12311c);
        HoneyPot_MembersInjector.injectHoneyFactory(q1Var, (HoneyFactory) qVar.f12343b1.get());
        HoneyPot_MembersInjector.injectHoneyScreenManager(q1Var, (HoneyScreenManager) qVar.P0.get());
        t tVar = oVar.f12313e;
        HoneyPot_MembersInjector.injectBackgroundManager(q1Var, (BackgroundManager) tVar.h1.get());
        HoneyPot_MembersInjector.injectHoneySpaceInfo(q1Var, qVar.f12337a);
        HoneyPot_MembersInjector.injectHoneyPotScope(q1Var, (CoroutineScope) oVar.f12316h.get());
        HoneyPot_MembersInjector.injectAccessibilityUtils(q1Var, (AccessibilityUtils) tVar.f12478g0.get());
        HoneyPot_MembersInjector.injectUiLifecycleProvider(q1Var, oVar.f12317i);
        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(q1Var, (HoneyGeneratedComponentManager) tVar.f12537v.get());
        CoroutineModule coroutineModule = tVar.f12461c;
        CoroutineDispatcher coroutineDispatcherProvideMainImmediateDispatcher = CoroutineModule_ProvideMainImmediateDispatcherFactory.provideMainImmediateDispatcher(coroutineModule);
        Context context = oVar.f12309a;
        q1Var.gestureEventController = new ie.n(context, coroutineDispatcherProvideMainImmediateDispatcher);
        q1Var.gestureRecentViewController = new ie.u(CoroutineModule_ProvideMainImmediateDispatcherFactory.provideMainImmediateDispatcher(coroutineModule), (sf.b) tVar.R0.get(), context, (HoneyScreenManager) qVar.P0.get());
        q1Var.overviewCommandController = new ie.b0();
        q1Var.vibrator = tVar.n0();
    }

    public static void o(o oVar, af.j jVar) {
        q qVar = oVar.f12314f;
        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(jVar, (HoneyViewModelStoreOwner) qVar.f12339a1.get());
        HoneyUIComponent_MembersInjector.injectViewModelFactory(jVar, (ViewModelProvider.Factory) qVar.f12394m3.get());
        HoneyPot_MembersInjector.injectHoneyInfo(jVar, oVar.f12310b);
        HoneyPot_MembersInjector.injectHoneyData(jVar, oVar.f12311c);
        HoneyPot_MembersInjector.injectHoneyFactory(jVar, (HoneyFactory) qVar.f12343b1.get());
        HoneyPot_MembersInjector.injectHoneyScreenManager(jVar, (HoneyScreenManager) qVar.P0.get());
        t tVar = oVar.f12313e;
        HoneyPot_MembersInjector.injectBackgroundManager(jVar, (BackgroundManager) tVar.h1.get());
        HoneyPot_MembersInjector.injectHoneySpaceInfo(jVar, qVar.f12337a);
        HoneyPot_MembersInjector.injectHoneyPotScope(jVar, (CoroutineScope) oVar.f12316h.get());
        HoneyPot_MembersInjector.injectAccessibilityUtils(jVar, (AccessibilityUtils) tVar.f12478g0.get());
        HoneyPot_MembersInjector.injectUiLifecycleProvider(jVar, oVar.f12317i);
        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(jVar, (HoneyGeneratedComponentManager) tVar.f12537v.get());
    }

    public static void p(o oVar, r0 r0Var) {
        q qVar = oVar.f12314f;
        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(r0Var, (HoneyViewModelStoreOwner) qVar.f12339a1.get());
        HoneyUIComponent_MembersInjector.injectViewModelFactory(r0Var, (ViewModelProvider.Factory) qVar.f12394m3.get());
        HoneyPot_MembersInjector.injectHoneyInfo(r0Var, oVar.f12310b);
        HoneyPot_MembersInjector.injectHoneyData(r0Var, oVar.f12311c);
        HoneyPot_MembersInjector.injectHoneyFactory(r0Var, (HoneyFactory) qVar.f12343b1.get());
        HoneyPot_MembersInjector.injectHoneyScreenManager(r0Var, (HoneyScreenManager) qVar.P0.get());
        t tVar = oVar.f12313e;
        HoneyPot_MembersInjector.injectBackgroundManager(r0Var, (BackgroundManager) tVar.h1.get());
        HoneyPot_MembersInjector.injectHoneySpaceInfo(r0Var, qVar.f12337a);
        HoneyPot_MembersInjector.injectHoneyPotScope(r0Var, (CoroutineScope) oVar.f12316h.get());
        HoneyPot_MembersInjector.injectAccessibilityUtils(r0Var, (AccessibilityUtils) tVar.f12478g0.get());
        HoneyPot_MembersInjector.injectUiLifecycleProvider(r0Var, oVar.f12317i);
        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(r0Var, (HoneyGeneratedComponentManager) tVar.f12537v.get());
        r0Var.taskbarEventHandler = (xd.k) tVar.f12533t2.get();
        r0Var.taskbarTips = (TaskbarTips) qVar.O1.get();
        r0Var.taskbarStashTips = (TaskbarStashTips) qVar.F1.get();
        r0Var.taskbarRecentTips = (TaskbarRecentTips) qVar.P1.get();
        r0Var.folderStyle = (FolderStyle) qVar.f12377j1.get();
        r0Var.locatedAppBouncing = (LocatedAppBouncing) qVar.q3.get();
        r0Var.combinedDexInfo = (CombinedDexInfo) qVar.D1.get();
    }

    public static void q(o oVar, gf.a0 a0Var) {
        q qVar = oVar.f12314f;
        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(a0Var, (HoneyViewModelStoreOwner) qVar.f12339a1.get());
        HoneyUIComponent_MembersInjector.injectViewModelFactory(a0Var, (ViewModelProvider.Factory) qVar.f12394m3.get());
        HoneyPot_MembersInjector.injectHoneyInfo(a0Var, oVar.f12310b);
        HoneyPot_MembersInjector.injectHoneyData(a0Var, oVar.f12311c);
        HoneyPot_MembersInjector.injectHoneyFactory(a0Var, (HoneyFactory) qVar.f12343b1.get());
        HoneyPot_MembersInjector.injectHoneyScreenManager(a0Var, (HoneyScreenManager) qVar.P0.get());
        t tVar = oVar.f12313e;
        HoneyPot_MembersInjector.injectBackgroundManager(a0Var, (BackgroundManager) tVar.h1.get());
        HoneyPot_MembersInjector.injectHoneySpaceInfo(a0Var, qVar.f12337a);
        HoneyPot_MembersInjector.injectHoneyPotScope(a0Var, (CoroutineScope) oVar.f12316h.get());
        HoneyPot_MembersInjector.injectAccessibilityUtils(a0Var, (AccessibilityUtils) tVar.f12478g0.get());
        HoneyPot_MembersInjector.injectUiLifecycleProvider(a0Var, oVar.f12317i);
        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(a0Var, (HoneyGeneratedComponentManager) tVar.f12537v.get());
        a0Var.honeySystemController = (HoneySystemController) qVar.R0.get();
    }

    public static void r(o oVar, b5 b5Var) {
        q qVar = oVar.f12314f;
        HoneyUIComponent_MembersInjector.injectSpaceViewModelStoreOwner(b5Var, (HoneyViewModelStoreOwner) qVar.f12339a1.get());
        HoneyUIComponent_MembersInjector.injectViewModelFactory(b5Var, (ViewModelProvider.Factory) qVar.f12394m3.get());
        HoneyPot_MembersInjector.injectHoneyInfo(b5Var, oVar.f12310b);
        HoneyPot_MembersInjector.injectHoneyData(b5Var, oVar.f12311c);
        HoneyPot_MembersInjector.injectHoneyFactory(b5Var, (HoneyFactory) qVar.f12343b1.get());
        HoneyPot_MembersInjector.injectHoneyScreenManager(b5Var, (HoneyScreenManager) qVar.P0.get());
        t tVar = oVar.f12313e;
        HoneyPot_MembersInjector.injectBackgroundManager(b5Var, (BackgroundManager) tVar.h1.get());
        HoneyPot_MembersInjector.injectHoneySpaceInfo(b5Var, qVar.f12337a);
        HoneyPot_MembersInjector.injectHoneyPotScope(b5Var, (CoroutineScope) oVar.f12316h.get());
        HoneyPot_MembersInjector.injectAccessibilityUtils(b5Var, (AccessibilityUtils) tVar.f12478g0.get());
        HoneyPot_MembersInjector.injectUiLifecycleProvider(b5Var, oVar.f12317i);
        HoneyPot_MembersInjector.injectHoneyGeneratedComponentManager(b5Var, (HoneyGeneratedComponentManager) tVar.f12537v.get());
        b5Var.deJankUtils = (DeJankUtils) tVar.f12536u2.get();
        b5Var.pageReorder = (PageReorder) qVar.f12439w3.get();
        b5Var.honeyWindowController = (HoneyWindowController) qVar.A1.get();
        b5Var.locatedAppBouncing = (LocatedAppBouncing) qVar.q3.get();
        b5Var.containerDataRetriever = (ContainerDataRetriever) qVar.L1.get();
    }

    public static xd.m s(o oVar) {
        return new xd.m(oVar.f12309a, (SystemUiProxy) oVar.f12313e.I1.get());
    }

    public static x0 t(o oVar) {
        return new x0(oVar.f12309a, (TaskbarUtil) oVar.f12314f.B1.get());
    }

    @Override // com.honeyspace.common.di.HoneyComponentEntryPoint
    public final Map getHoneys() {
        k9.c.i(25, "expectedSize");
        j6.d dVar = new j6.d(25);
        dVar.c(HoneyType.APPICON, this.f12315g);
        dVar.c(HoneyType.APP_SCREEN, this.f12318j);
        dVar.c(HoneyType.APPLIST, this.f12320l);
        dVar.c(HoneyType.EDGE_FOLDER, this.f12321m);
        dVar.c(HoneyType.APPSEDGE, this.f12322n);
        dVar.c(HoneyType.APPS_PICKER, this.f12323o);
        dVar.c(HoneyType.VERTICAL_APPLIST, this.f12324p);
        dVar.c(HoneyType.FINDER, this.f12327s);
        dVar.c(HoneyType.FOLDER, this.f12328t);
        dVar.c(HoneyType.FROMRECENT, this.f12329u);
        dVar.c(HoneyType.HISTORY, this.f12330v);
        dVar.c(HoneyType.HOME_SCREEN, this.w);
        dVar.c(HoneyType.HOTSEAT, this.f12331x);
        dVar.c(HoneyType.MORETASKS, this.f12332y);
        dVar.c(HoneyType.OVERLAY_APPS, this.f12333z);
        dVar.c(HoneyType.PREVIEW_WINDOW, this.A);
        dVar.c(HoneyType.RECENT_SCREEN, this.B);
        dVar.c(HoneyType.RUNNINGTASKS, this.C);
        dVar.c(HoneyType.STACKEDWIDGET, this.D);
        dVar.c(HoneyType.SUGGESTED_APPS, this.E);
        dVar.c(HoneyType.TASKLIST, this.F);
        dVar.c(HoneyType.TASKSWITCHER, this.G);
        dVar.c(HoneyType.TASKBAR, this.H);
        dVar.c(HoneyType.WIDGETLIST, this.I);
        dVar.c(HoneyType.WORKSPACE, this.J);
        return dVar.a();
    }

    @Override // com.honeyspace.ui.common.di.UiCommonEntryPoint
    public final void inject(QuickOptionPopup quickOptionPopup) {
        t tVar = this.f12313e;
        QuickOptionPopup_MembersInjector.injectQuickOptionColorUtils(quickOptionPopup, (QuickOptionColorUtils) tVar.v2.get());
        QuickOptionPopup_MembersInjector.injectSaLogging(quickOptionPopup, (SALogging) tVar.f12462c0.get());
    }

    public final y9.a u() {
        Context contextProvideContext = ApplicationContextModule_ProvideContextFactory.provideContext(this.f12313e.f12453a);
        q qVar = this.f12314f;
        return new y9.a(contextProvideContext, (QuickOptionUtil) qVar.f12372i1.get(), (y9.b) qVar.f12383k2.get(), qVar.f12337a);
    }

    public final o2 v() {
        o2 o2Var = new o2();
        o2Var.displayHelper = (DisplayHelper) this.f12313e.f12518q.get();
        q qVar = this.f12314f;
        o2Var.spaceInfo = qVar.f12337a;
        o2Var.honeyWindowController = (HoneyWindowController) qVar.A1.get();
        return o2Var;
    }

    public final w2 w() {
        w2 w2Var = new w2();
        q qVar = this.f12314f;
        w2Var.honeyScreenManager = (HoneyScreenManager) qVar.P0.get();
        w2Var.broadcastDispatcher = (BroadcastDispatcher) this.f12313e.A.get();
        w2Var.quickOptionUtil = (QuickOptionUtil) qVar.f12372i1.get();
        return w2Var;
    }

    @Override // com.honeyspace.ui.common.di.UiCommonEntryPoint
    public final void inject(NotificationView notificationView) {
        t tVar = this.f12313e;
        NotificationView_MembersInjector.injectNotificationManager(notificationView, (NotificationManager) tVar.E1.get());
        NotificationView_MembersInjector.injectQuickOptionColorUtils(notificationView, (QuickOptionColorUtils) tVar.v2.get());
        NotificationView_MembersInjector.injectSaLogging(notificationView, (SALogging) tVar.f12462c0.get());
    }

    @Override // com.honeyspace.ui.common.di.UiCommonEntryPoint
    public final void inject(DeepShortcutView deepShortcutView) {
        DeepShortcutView_MembersInjector.injectDeepShortcut(deepShortcutView, (DeepShortcut) this.f12314f.h1.get());
        t tVar = this.f12313e;
        DeepShortcutView_MembersInjector.injectCommonDataSource(deepShortcutView, (CommonSettingsDataSource) tVar.f12542x.get());
        DeepShortcutView_MembersInjector.injectShortcutDataSource(deepShortcutView, (ShortcutDataSource) tVar.D.get());
        DeepShortcutView_MembersInjector.injectSaLogging(deepShortcutView, (SALogging) tVar.f12462c0.get());
    }
}
