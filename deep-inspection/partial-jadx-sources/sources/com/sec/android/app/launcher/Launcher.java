package com.sec.android.app.launcher;

import android.app.WallpaperManager;
import android.content.ComponentName;
import android.content.Intent;
import android.content.IntentSender;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.os.Bundle;
import android.os.IBinder;
import android.provider.Settings;
import android.service.notification.NotificationListenerService;
import android.util.Log;
import android.view.Display;
import android.view.Menu;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwnerKt;
import com.android.launcher3.notification.NotificationListener;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceComponentEntryPoint;
import com.honeyspace.common.log.FileLog;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.performance.PerformanceManager;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.DeviceType;
import com.honeyspace.common.utils.IconBaseInfo;
import com.honeyspace.sdk.ActivityResultInfo;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySpace;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.dump.DBDumpHelper;
import com.honeyspace.ui.common.dump.EngineeringMode;
import com.honeyspace.ui.common.dump.SettingsDumpHelper;
import com.honeyspace.ui.common.iconview.LiveIconSupplier;
import com.honeyspace.ui.common.model.WorkProfileStringCache;
import com.sec.android.app.launcher.proxy.ProxyActivityStarter;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.AndroidEntryPoint;
import gi.k;
import gl.b0;
import gl.d0;
import gl.e0;
import gl.f0;
import gl.g0;
import h8.j3;
import h8.y2;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.List;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;
import ol.c;
import q4.k0;
import uh.a;
import vl.b;
import x8.h;
import y0.m1;

/* JADX INFO: loaded from: classes2.dex */
@AndroidEntryPoint
public final class Launcher extends b0 implements LogTag {

    @Inject
    public BackgroundManager backgroundManager;

    @Inject
    public BroadcastDispatcher broadcastDispatcher;

    @Inject
    public DeviceStatusSource deviceStatusSource;

    @Inject
    public HoneyGeneratedComponentManager<HoneySpaceComponent> generatedComponentManager;

    @Inject
    public y2 honeySpaceManagerContainer;

    @Inject
    public HoneySystemSource honeySystemSource;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f8123j = "Launcher";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Configuration f8124k;

    @Inject
    public c moreTaskEventHandler;

    @Inject
    public PerformanceManager performanceManager;

    @Inject
    public ql.c previewWindowEventHandler;

    @Inject
    public SALogging saLogging;

    @Inject
    public h secondaryLauncherService;

    @Inject
    public k0 settingSALogging;

    @Inject
    public b taskSwitcherEventHandler;

    @Inject
    public WorkProfileStringCache workProfileStringCache;

    public final DeviceStatusSource d() {
        DeviceStatusSource deviceStatusSource = this.deviceStatusSource;
        if (deviceStatusSource != null) {
            return deviceStatusSource;
        }
        k.Z("deviceStatusSource");
        throw null;
    }

    @Override // android.app.Activity
    public final void dump(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) throws Throwable {
        k.m(str, "prefix");
        k.m(printWriter, "writer");
        if (strArr != null) {
            if ((!(strArr.length == 0)) && k.d(strArr[0], EngineeringMode.GOOGLE_APPROVAL_KEY)) {
                if (EngineeringMode.INSTANCE.isAllowed(this)) {
                    e().d(this, str, printWriter, true);
                    return;
                }
                return;
            }
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        super.dump(str, fileDescriptor, printWriter, strArr);
        LogTagBuildersKt.info(this, "super dump - " + (System.currentTimeMillis() - jCurrentTimeMillis));
        if (strArr != null) {
            if ((!(strArr.length == 0)) && k.d(strArr[0], "--history")) {
                long jCurrentTimeMillis2 = System.currentTimeMillis();
                e().d(this, str, printWriter, false);
                long jCurrentTimeMillis3 = System.currentTimeMillis();
                LogTagBuildersKt.info(this, "view model dump - " + (jCurrentTimeMillis3 - jCurrentTimeMillis2));
                FileLog.INSTANCE.flush(this, printWriter);
                long jCurrentTimeMillis4 = System.currentTimeMillis();
                LogTagBuildersKt.info(this, "file log dump - " + (jCurrentTimeMillis4 - jCurrentTimeMillis3));
                new SettingsDumpHelper(this).dump(printWriter);
                long jCurrentTimeMillis5 = System.currentTimeMillis();
                LogTagBuildersKt.info(this, "setting dump - " + (jCurrentTimeMillis5 - jCurrentTimeMillis4));
                DBDumpHelper.dump$default(new DBDumpHelper(this), printWriter, false, 2, null);
                long jCurrentTimeMillis6 = System.currentTimeMillis();
                LogTagBuildersKt.info(this, "DB dump - " + (jCurrentTimeMillis6 - jCurrentTimeMillis5));
                f().getIconSource().dump(printWriter);
                LogTagBuildersKt.info(this, "icon cache dump - " + (System.currentTimeMillis() - jCurrentTimeMillis6));
            }
        }
    }

    public final y2 e() {
        y2 y2Var = this.honeySpaceManagerContainer;
        if (y2Var != null) {
            return y2Var;
        }
        k.Z("honeySpaceManagerContainer");
        throw null;
    }

    public final HoneySystemSource f() {
        HoneySystemSource honeySystemSource = this.honeySystemSource;
        if (honeySystemSource != null) {
            return honeySystemSource;
        }
        k.Z("honeySystemSource");
        throw null;
    }

    public final void g(Configuration configuration) {
        d().setCurrentDisplay(configuration.semDisplayDeviceType == 5 ? DeviceStatusSource.Companion.getDISPLAY_COVER() : DeviceStatusSource.Companion.getDISPLAY_MAIN());
        d().setCurrentApplicationDisplay(d().getCurrentDisplay());
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8123j;
    }

    public final void h(boolean z2) {
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager = this.generatedComponentManager;
        if (honeyGeneratedComponentManager == null) {
            k.Z("generatedComponentManager");
            throw null;
        }
        Display display = getDisplay();
        MutableStateFlow state = HoneySharedDataKt.getState(((HoneySpaceComponentEntryPoint) EntryPoints.get(honeyGeneratedComponentManager.generatedComponent(display != null ? display.getDisplayId() : 0), HoneySpaceComponentEntryPoint.class)).getHoneySharedData(), "LauncherShowing");
        if (state != null) {
            LogTagBuildersKt.info(this, "updateLauncherShowing " + state.getValue() + " -> " + z2);
            state.setValue(Boolean.valueOf(z2));
        }
    }

    @Override // androidx.activity.i, android.app.Activity
    public final void onActivityResult(int i6, int i10, Intent intent) {
        super.onActivityResult(i6, i10, intent);
        y2 y2VarE = e();
        ActivityResultInfo activityResultInfo = new ActivityResultInfo(i6, i10, intent);
        Display display = getDisplay();
        HoneySpace honeySpace = (HoneySpace) y2VarE.f12917z.get(Integer.valueOf(display != null ? display.getDisplayId() : 0));
        if (honeySpace != null) {
            honeySpace.onActivityResult(activityResultInfo);
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        IBinder windowToken = getWindow().getDecorView().getWindowToken();
        Object systemService = getSystemService("wallpaper");
        k.k(systemService, "null cannot be cast to non-null type android.app.WallpaperManager");
        ((WallpaperManager) systemService).setWallpaperOffsets(windowToken, Settings.System.getFloat(getContentResolver(), "wallpaper_x_offset", 0.5f), Settings.System.getFloat(getContentResolver(), "wallpaper_y_offset", 0.5f));
    }

    @Override // androidx.activity.i, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        n nVar;
        k.m(configuration, "newConfig");
        Configuration configuration2 = this.f8124k;
        if (configuration2 == null) {
            k.Z("oldConfig");
            throw null;
        }
        int iDiff = configuration.diff(configuration2);
        LogTagBuildersKt.info(this, "onConfigurationChanged newConfig: " + configuration);
        Configuration configuration3 = this.f8124k;
        if (configuration3 == null) {
            k.Z("oldConfig");
            throw null;
        }
        LogTagBuildersKt.info(this, "onConfigurationChanged oldConfig: " + configuration3);
        DisplayType currentDisplay = d().getCurrentDisplay();
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            g(configuration);
        }
        Configuration configuration4 = this.f8124k;
        if (configuration4 == null) {
            k.Z("oldConfig");
            throw null;
        }
        configuration4.setTo(configuration);
        y2 y2VarE = e();
        boolean z2 = currentDisplay != d().getCurrentDisplay();
        Display display = getDisplay();
        int displayId = display != null ? display.getDisplayId() : 0;
        HashMap map = y2VarE.f12917z;
        LogTagBuildersKt.info(y2VarE, "onConfigurationChanged " + displayId + " " + map.get(Integer.valueOf(displayId)));
        WindowBounds windowBound = y2VarE.getWindowBound(this);
        if (!windowBound.hasDifferentBounds(configuration)) {
            windowBound = null;
        }
        if (windowBound != null) {
            windowBound.update(this);
            nVar = n.f17980a;
        } else {
            nVar = null;
        }
        if (nVar == null) {
            LogTagBuildersKt.info(y2VarE, "skip update windowBounds with same bounds");
        }
        Job job = (Job) y2VarE.A.get(Integer.valueOf(displayId));
        if ((job == null || job.isActive()) ? false : true) {
            HoneySpace honeySpace = (HoneySpace) map.get(Integer.valueOf(displayId));
            if (honeySpace != null) {
                honeySpace.configurationChanged(this, configuration, iDiff, z2);
            }
        } else {
            LogTagBuildersKt.infoToFile$default(y2VarE, this, y2VarE.f12902j, "skip notifying config changes to space, configDiff: " + iDiff + ", newConfig: " + configuration, null, 8, null);
        }
        BackgroundManager backgroundManager = this.backgroundManager;
        if (backgroundManager == null) {
            k.Z("backgroundManager");
            throw null;
        }
        Resources resources = getResources();
        k.l(resources, "resources");
        backgroundManager.onConfigurationChanged(resources, this);
        super.onConfigurationChanged(configuration);
        if ((iDiff & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0) {
            f().getIconSource().reload("changing UI_NIGHT_MODE");
        }
        LogTagBuildersKt.info(this, "onConfigurationChanged end");
    }

    @Override // androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        LogTagBuildersKt.info(this, "!@Boot_EBS_D: Launcher.onCreate()");
        super.onCreate(bundle);
        this.f8124k = new Configuration(getResources().getConfiguration());
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            Configuration configuration = this.f8124k;
            if (configuration == null) {
                k.Z("oldConfig");
                throw null;
            }
            g(configuration);
        }
        WorkProfileStringCache workProfileStringCache = this.workProfileStringCache;
        if (workProfileStringCache == null) {
            k.Z("workProfileStringCache");
            throw null;
        }
        workProfileStringCache.loadString();
        setContentView(R.layout.launcher);
        e().getWindowBound(this).update(this);
        m1.a(getWindow(), false);
        f().getIconSource().addLiveIconClearCallBack(new e0(this));
        y2 y2VarE = e();
        Window window = getWindow();
        k.l(window, "window");
        y2VarE.g(this, window, bundle);
        BackgroundManager backgroundManager = this.backgroundManager;
        if (backgroundManager == null) {
            k.Z("backgroundManager");
            throw null;
        }
        View rootView = getWindow().getDecorView().getRootView();
        k.k(rootView, "null cannot be cast to non-null type android.view.ViewGroup");
        Lifecycle lifecycle = getLifecycle();
        k.l(lifecycle, "lifecycle");
        backgroundManager.addViews(this, (ViewGroup) rootView, lifecycle);
        f().getPredictionDataSource().initAllPredictionData();
        if (DeviceType.Companion.getIS_DEBUG_DEVICE()) {
            BroadcastDispatcher broadcastDispatcher = this.broadcastDispatcher;
            if (broadcastDispatcher == null) {
                k.Z("broadcastDispatcher");
                throw null;
            }
            FlowKt.launchIn(FlowKt.onEach(broadcastDispatcher.invoke("com.honeyspace.action.closeall"), new f0(this, null)), LifecycleOwnerKt.getLifecycleScope(this));
        }
        IconBaseInfo.INSTANCE.updateHoneySpaceIconTextRatio(this);
        int i6 = getResources().getConfiguration().densityDpi;
        if (d().getCurrentDensity() > 0 && d().getCurrentDensity() != i6) {
            LogTagBuildersKt.info(this, "densityDpi Changed - updateWidgetMap");
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), Dispatchers.getDefault(), null, new d0(this, null), 2, null);
        }
        d().setCurrentDensity(getResources().getConfiguration().densityDpi);
        SALogging sALogging = this.saLogging;
        if (sALogging != null) {
            sALogging.registerStatusLoggingList();
        } else {
            k.Z("saLogging");
            throw null;
        }
    }

    @Override // android.app.Activity
    public final void onDestroy() {
        super.onDestroy();
        LogTagBuildersKt.info(this, "onDestroy");
        e().c(this);
        j3 j3Var = e().f12907o;
        j3Var.f12847k = null;
        j3Var.f12848l = -1;
    }

    @Override // android.app.Activity
    public final void onEnterAnimationComplete() {
        super.onEnterAnimationComplete();
        LogTagBuildersKt.info(this, "onEnterAnimationComplete");
        y2 y2VarE = e();
        Display display = getDisplay();
        HoneySpace honeySpace = (HoneySpace) y2VarE.f12917z.get(Integer.valueOf(display != null ? display.getDisplayId() : 0));
        if (honeySpace != null) {
            honeySpace.enterAnimationComplete();
        }
    }

    @Override // androidx.activity.i, android.app.Activity
    public final void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        y2 y2VarE = e();
        Display display = getDisplay();
        HoneySpace honeySpace = (HoneySpace) y2VarE.f12917z.get(Integer.valueOf(display != null ? display.getDisplayId() : 0));
        if (honeySpace != null) {
            honeySpace.onNewIntent(intent);
        }
    }

    @Override // android.app.Activity
    public final void onPause() {
        LogTagBuildersKt.info(this, "!@Boot_EBS_D: Launcher.onPause()");
        super.onPause();
        h(false);
        LiveIconSupplier.Companion.cancelTimer();
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public final void onProvideKeyboardShortcuts(List list, Menu menu, int i6) {
        Display display = getDisplay();
        k.j(display);
        int displayId = display.getDisplayId();
        e().getHoneySystemController(displayId).onProvideKeyboardShortcuts(this, displayId, list);
        super.onProvideKeyboardShortcuts(list, menu, i6);
    }

    @Override // android.app.Activity
    public final void onResume() {
        LogTagBuildersKt.info(this, "!@Boot_EBS_D: Launcher.onResume()");
        super.onResume();
        h(true);
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), Dispatchers.getDefault(), null, new g0(this, null), 2, null);
        LiveIconSupplier.Companion.createTimer();
        y2 y2VarE = e();
        Window window = getWindow();
        k.l(window, "window");
        y2VarE.f12907o.a(window);
        boolean z2 = NotificationListener.f4831k;
        if (NotificationListener.f4831k) {
            return;
        }
        if (Settings.Secure.getInt(getContentResolver(), "notification_badging", 0) == 1) {
            Log.i("NotificationListener", "send rebind broadcast and request rebind");
            Intent intent = new Intent("com.samsung.notification.REQUEST_REBIND_LISTENER");
            intent.putExtra(ParserConstants.ATTR_PACKAGE_NAME, getPackageName());
            intent.putExtra(ParserConstants.ATTR_CLASS_NAME, "com.android.launcher3.notification.NotificationListener");
            intent.putExtra("android.intent.extra.user_handle", UserHandleWrapper.INSTANCE.getMyUserId());
            sendBroadcast(intent);
            NotificationListenerService.requestRebind(new ComponentName(this, (Class<?>) NotificationListener.class));
        }
    }

    @Override // androidx.activity.i, n0.m, android.app.Activity
    public final void onSaveInstanceState(Bundle bundle) {
        k.m(bundle, "outState");
        super.onSaveInstanceState(bundle);
        y2 y2VarE = e();
        Display display = getDisplay();
        HoneySpace honeySpace = (HoneySpace) y2VarE.f12917z.get(Integer.valueOf(display != null ? display.getDisplayId() : 0));
        if (honeySpace != null) {
            honeySpace.onSaveInstanceState(bundle);
        }
    }

    @Override // android.app.Activity
    public final void onStart() {
        LogTagBuildersKt.info(this, "!@Boot_EBS_D: Launcher.onStart()");
        super.onStart();
    }

    @Override // android.app.Activity
    public final void onStop() {
        LogTagBuildersKt.info(this, "!@Boot_EBS_D: Launcher.onStop()");
        super.onStop();
    }

    @Override // androidx.activity.i, android.app.Activity, android.content.ComponentCallbacks2
    public final void onTrimMemory(int i6) {
        LogTagBuildersKt.info(this, "onTrimMemory : " + i6);
        f().getIconSource().clearPackageIcons();
        super.onTrimMemory(i6);
    }

    @Override // androidx.activity.i, android.app.Activity
    public final void startActivityForResult(Intent intent, int i6, Bundle bundle) {
        k.m(intent, "intent");
        LogTagBuildersKt.info(this, "startActivityForResult request : " + i6);
        if (i6 == -1 || i6 == 10) {
            super.startActivityForResult(intent, i6, bundle);
            return;
        }
        rl.b bVar = new rl.b(this, i6);
        bVar.f21817j = intent;
        bVar.f21823p = bundle;
        Intent intentAddFlags = new Intent(this, (Class<?>) ProxyActivityStarter.class).putExtra("start-activity-params", bVar).addFlags(270565376);
        k.l(intentAddFlags, "Intent(context, ProxyAct…AR_TASK\n                )");
        startActivity(intentAddFlags);
    }

    @Override // androidx.activity.i, android.app.Activity
    public final void startIntentSenderForResult(IntentSender intentSender, int i6, Intent intent, int i10, int i11, int i12, Bundle bundle) {
        Object objN;
        k.m(intentSender, "intent");
        LogTagBuildersKt.info(this, "startIntentSenderForResult request : " + i6);
        if (i6 != -1) {
            rl.b bVar = new rl.b(this, i6);
            bVar.f21818k = intentSender;
            bVar.f21819l = intent;
            bVar.f21820m = i10;
            bVar.f21821n = i11;
            bVar.f21822o = i12;
            bVar.f21823p = bundle;
            Intent intentAddFlags = new Intent(this, (Class<?>) ProxyActivityStarter.class).putExtra("start-activity-params", bVar).addFlags(270565376);
            k.l(intentAddFlags, "Intent(context, ProxyAct…AR_TASK\n                )");
            startActivity(intentAddFlags);
            return;
        }
        try {
            super.startIntentSenderForResult(intentSender, i6, intent, i10, i11, i12, bundle);
            objN = n.f17980a;
        } catch (Throwable th2) {
            objN = a.n(th2);
        }
        Throwable thA = mm.h.a(objN);
        if (thA != null) {
            LogTagBuildersKt.info(this, "Error occurred : " + thA);
        }
    }
}
