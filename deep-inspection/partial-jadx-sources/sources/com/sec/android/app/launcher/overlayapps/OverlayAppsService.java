package com.sec.android.app.launcher.overlayapps;

import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.os.Handler;
import android.provider.Settings;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyFactory;
import com.honeyspace.sdk.HoneyInfo;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.view.SemWindowManager;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.AndroidEntryPoint;
import eb.q0;
import gi.k;
import gl.q;
import h8.y2;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.j;
import pl.a;
import pl.b;
import pl.c;
import pl.d;
import pl.e;
import pl.f;
import yi.g;

/* JADX INFO: loaded from: classes2.dex */
@AndroidEntryPoint
public final class OverlayAppsService extends a implements LogTag {
    public static final /* synthetic */ int w = 0;

    @Inject
    public CoroutineDispatcher dispatcher;

    @Inject
    public HoneyGeneratedComponentManager<HoneySpaceComponent> generatedComponentManager;

    @Inject
    public y2 honeySpaceManagerContainer;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f8165k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Context f8166l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public b f8167m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final j f8168n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Honey f8169o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Configuration f8170p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f8171q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f8172r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public WindowManager f8173s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f8174t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final q0 f8175u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final g f8176v;

    public OverlayAppsService() {
        super(0);
        this.f8165k = "OverlayAppsService";
        this.f8168n = k.G(new gf.a(17, this));
        this.f8172r = -1;
        this.f8175u = new q0(1, this);
        this.f8176v = new g(this, 1);
    }

    public final CoroutineScope c() {
        return (CoroutineScope) this.f8168n.getValue();
    }

    public final boolean d(Configuration configuration) {
        Configuration configuration2 = this.f8170p;
        if (configuration2 != null && configuration2.orientation == configuration.orientation) {
            return !(configuration2 != null && configuration2.semDisplayDeviceType == configuration.semDisplayDeviceType);
        }
        return true;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8165k;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void onConfigurationChanged(Configuration configuration) {
        View view;
        k.m(configuration, "newConfig");
        LogTagBuildersKt.info(this, "Service onConfigurationChanged " + this.f8170p + ", " + configuration);
        if (d(configuration)) {
            Honey honey = this.f8169o;
            if (honey != null && (view = honey.getView()) != null) {
                view.setVisibility(8);
            }
            if (this.f8174t) {
                return;
            }
            this.f8174t = true;
            stopSelf();
        }
    }

    @Override // pl.a
    public final void onCreate() {
        Flow flowOnEach;
        Flow flowOnEach2;
        Flow flowOnEach3;
        Flow flowOnEach4;
        super.onCreate();
        LogTagBuildersKt.info(this, "onCreate");
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager = this.generatedComponentManager;
        if (honeyGeneratedComponentManager == null) {
            k.Z("generatedComponentManager");
            throw null;
        }
        Object obj = EntryPoints.get(honeyGeneratedComponentManager.generatedComponent(0), b.class);
        k.l(obj, "get(\n            generat…int::class.java\n        )");
        b bVar = (b) obj;
        this.f8167m = bVar;
        HoneySharedData honeySharedData = ((q) bVar).getHoneySharedData();
        OverlayAppsHelper.INSTANCE.notifyCloseOverlayApps(c(), honeySharedData);
        MutableSharedFlow event = HoneySharedDataKt.getEvent(honeySharedData, "ExecuteCloseExternal");
        if (event != null && (flowOnEach4 = FlowKt.onEach(event, new c(this, null))) != null) {
            FlowKt.launchIn(flowOnEach4, c());
        }
        MutableSharedFlow event2 = HoneySharedDataKt.getEvent(honeySharedData, "TaskbarLongClickEvent");
        if (event2 != null && (flowOnEach3 = FlowKt.onEach(event2, new d(this, null))) != null) {
            FlowKt.launchIn(flowOnEach3, c());
        }
        MutableSharedFlow event3 = HoneySharedDataKt.getEvent(honeySharedData, "TaskbarOpenFolder");
        if (event3 != null && (flowOnEach2 = FlowKt.onEach(event3, new e(this, null))) != null) {
            FlowKt.launchIn(flowOnEach2, c());
        }
        MutableSharedFlow event4 = HoneySharedDataKt.getEvent(honeySharedData, "OverlayAppsVisible");
        if (event4 == null || (flowOnEach = FlowKt.onEach(event4, new f(this, null))) == null) {
            return;
        }
        FlowKt.launchIn(flowOnEach, c());
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void onDestroy() {
        LogTagBuildersKt.info(this, "onDestroy");
        super/*android.app.Service*/.onDestroy();
        WindowManager windowManager = this.f8173s;
        if (windowManager != null) {
            Honey honey = this.f8169o;
            windowManager.removeView(honey != null ? honey.getView() : null);
        }
        OverlayAppsHelper.INSTANCE.clearOverlayAppsInfo();
        Context context = this.f8166l;
        if (context == null) {
            k.Z("windowContext");
            throw null;
        }
        context.unregisterComponentCallbacks(this.f8175u);
        SemWindowManager.getInstance().unregisterFoldStateListener(this.f8176v);
        CoroutineScopeKt.cancel$default(c(), null, 1, null);
        Honey honey2 = this.f8169o;
        if (honey2 != null) {
            honey2.onDestroy();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final int onStartCommand(Intent intent, int i6, int i10) {
        LogTagBuildersKt.info(this, "onStartCommand");
        if (intent == null) {
            return 2;
        }
        if (this.f8172r != -1) {
            Honey honey = this.f8169o;
            if (honey != null) {
                honey.updateData(new HoneyData(-1, uh.a.O(OverlayAppsHelper.DATA_HIDE_BY_TOGGLE), null, null, 12, null));
            }
            return 2;
        }
        int intExtra = intent.getIntExtra("mode", 0);
        this.f8172r = intExtra;
        Context contextCreateWindowContext = createWindowContext((intExtra == 1 || !Settings.canDrawOverlays(getContext())) ? 2226 : 2038, null);
        k.l(contextCreateWindowContext, "createWindowContext(\n   …           null\n        )");
        this.f8166l = contextCreateWindowContext;
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager = this.generatedComponentManager;
        if (honeyGeneratedComponentManager == null) {
            k.Z("generatedComponentManager");
            throw null;
        }
        ((q) ((b) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(honeyGeneratedComponentManager, 0, 1, null), b.class))).getDataParser().fillDefaultData();
        Context context = this.f8166l;
        if (context == null) {
            k.Z("windowContext");
            throw null;
        }
        context.registerComponentCallbacks(this.f8175u);
        Context context2 = this.f8166l;
        if (context2 == null) {
            k.Z("windowContext");
            throw null;
        }
        Configuration configuration = context2.getResources().getConfiguration();
        this.f8170p = configuration;
        this.f8171q = configuration != null && configuration.semDisplayDeviceType == 5;
        SemWindowManager.getInstance().registerFoldStateListener(this.f8176v, (Handler) null);
        y2 y2Var = this.honeySpaceManagerContainer;
        if (y2Var == null) {
            k.Z("honeySpaceManagerContainer");
            throw null;
        }
        Context context3 = this.f8166l;
        if (context3 == null) {
            k.Z("windowContext");
            throw null;
        }
        WindowBounds windowBound = y2Var.getWindowBound(context3);
        Context context4 = this.f8166l;
        if (context4 == null) {
            k.Z("windowContext");
            throw null;
        }
        windowBound.update(context4);
        b bVar = this.f8167m;
        if (bVar == null) {
            k.Z("honeySpaceEntryPoints");
            throw null;
        }
        HoneyFactory honeyFactory = ((q) bVar).getHoneyFactory();
        HoneyInfo honeyInfo = new HoneyInfo(null, getPackageName(), HoneyType.OVERLAY_APPS.getType());
        HoneyData honeyData = new HoneyData(-1, uh.a.Q(intent), null, null, 8, null);
        Context context5 = this.f8166l;
        if (context5 == null) {
            k.Z("windowContext");
            throw null;
        }
        this.f8169o = honeyFactory.create(honeyInfo, honeyData, context5);
        WindowManager.LayoutParams windowAttributes = getWindowAttributes();
        windowAttributes.type = (this.f8172r == 1 || !Settings.canDrawOverlays(getContext())) ? 2226 : 2038;
        windowAttributes.setTitle("Overlay Apps");
        windowAttributes.packageName = getContext().getPackageName();
        windowAttributes.gravity = 17;
        windowAttributes.setFitInsetsTypes(0);
        windowAttributes.softInputMode = 48;
        windowAttributes.layoutInDisplayCutoutMode = 3;
        windowAttributes.flags |= AppTransitionParams.TransitionParams.FLAG_GESTURE;
        Window window = getWindow();
        if (window != null) {
            window.setStatusBarColor(0);
            window.setNavigationBarColor(0);
            window.setNavigationBarContrastEnforced(false);
        }
        WindowManager windowManager = (WindowManager) getSystemService("window");
        this.f8173s = windowManager;
        if (windowManager != null) {
            Honey honey2 = this.f8169o;
            windowManager.addView(honey2 != null ? honey2.getView() : null, getWindowAttributes());
        }
        OverlayAppsHelper overlayAppsHelper = OverlayAppsHelper.INSTANCE;
        overlayAppsHelper.setUpOverlayAppsInfo(this, this.f8172r, intent.getIntExtra(OverlayAppsHelper.EXTRA_LAUNCH_TASK_ID, -1));
        overlayAppsHelper.setModeForSaLogging(this.f8172r);
        return 2;
    }
}
