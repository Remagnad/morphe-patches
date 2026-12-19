package com.honeyspace.core.repository;

import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.LauncherApps;
import android.content.pm.PackageManager;
import android.os.Process;
import android.os.UserHandle;
import android.os.UserManager;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.common.utils.PersonUtils;
import com.honeyspace.sdk.source.PackageSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.transition.data.AppTransitionParams;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import javax.inject.Inject;
import javax.inject.Provider;
import kotlinx.coroutines.BuildersKt__BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.channels.BufferOverflow;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;
import kotlinx.coroutines.flow.SharingStarted;

/* JADX INFO: loaded from: classes.dex */
public final class q1 implements PackageSource, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CoroutineScope f6068e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Context f6069h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final v8.i0 f6070i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ShortcutDataSource f6071j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final q8.g f6072k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f6073l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final MutableSharedFlow f6074m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final MutableSharedFlow f6075n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final SharedFlow f6076o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final LauncherApps f6077p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final AppWidgetManager f6078q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final ArrayList f6079r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final LinkedHashMap f6080s;

    @Inject
    public Provider<HoneySpaceUtility> spaceUtilityProvider;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final LinkedHashMap f6081t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final Job f6082u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f6083v;

    @Inject
    public q1(CoroutineScope coroutineScope, h1 h1Var, @ApplicationContext Context context, v8.i0 i0Var, ShortcutDataSource shortcutDataSource, BroadcastDispatcher broadcastDispatcher, q8.g gVar) {
        gi.k.m(coroutineScope, "applicationScope");
        gi.k.m(h1Var, "packageOperationTracker");
        gi.k.m(context, "context");
        gi.k.m(i0Var, "iconCache");
        gi.k.m(shortcutDataSource, "shortcutDataSource");
        gi.k.m(broadcastDispatcher, "broadcastDispatcher");
        gi.k.m(gVar, "honeySpaceComponentManager");
        this.f6068e = coroutineScope;
        this.f6069h = context;
        this.f6070i = i0Var;
        this.f6071j = shortcutDataSource;
        this.f6072k = gVar;
        this.f6073l = "PackageSourceImpl";
        BufferOverflow bufferOverflow = BufferOverflow.SUSPEND;
        MutableSharedFlow MutableSharedFlow = SharedFlowKt.MutableSharedFlow(0, 64, bufferOverflow);
        this.f6074m = MutableSharedFlow;
        MutableSharedFlow MutableSharedFlow2 = SharedFlowKt.MutableSharedFlow(0, 64, bufferOverflow);
        this.f6075n = MutableSharedFlow2;
        this.f6076o = FlowKt.shareIn(FlowKt.onEach(FlowKt.merge(h1Var.f5959h, i0Var.f24310q, MutableSharedFlow, MutableSharedFlow2), new n1(this, null)), coroutineScope, SharingStarted.Companion.getEagerly(), 0);
        Object systemService = context.getSystemService((Class<Object>) LauncherApps.class);
        gi.k.k(systemService, "null cannot be cast to non-null type android.content.pm.LauncherApps");
        this.f6077p = (LauncherApps) systemService;
        this.f6078q = (AppWidgetManager) context.getSystemService(AppWidgetManager.class);
        this.f6079r = new ArrayList();
        this.f6080s = new LinkedHashMap();
        this.f6081t = new LinkedHashMap();
        this.f6082u = BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new m1(this, null), 3, null);
        FlowKt.launchIn(FlowKt.onEach(broadcastDispatcher.invoke("android.intent.action.MANAGED_PROFILE_ADDED", "android.intent.action.MANAGED_PROFILE_REMOVED", "android.intent.action.USER_REMOVED", "android.app.action.DEVICE_POLICY_MANAGER_STATE_CHANGED"), new j1(this, null)), coroutineScope);
        FlowKt.launchIn(FlowKt.onEach(broadcastDispatcher.invoke("android.intent.action.MANAGED_PROFILE_AVAILABLE", "android.intent.action.MANAGED_PROFILE_UNAVAILABLE", "android.intent.action.MANAGED_PROFILE_UNLOCKED"), new k1(this, null)), coroutineScope);
        if (Rune.Companion.getSUPPORT_CHINA_MODEL()) {
            FlowKt.launchIn(FlowKt.onEach(broadcastDispatcher.invoke("com.samsung.android.intent.action.PACKAGE_UNINSTALL_STARTED", "com.samsung.android.intent.action.PACKAGE_UNINSTALL_FAILED"), new l1(this, null)), coroutineScope);
        }
        f();
    }

    /* JADX WARN: Code duplicated, block: B:9:0x002f  */
    public static final void a(q1 q1Var, LauncherActivityInfo launcherActivityInfo, UserHandle userHandle) {
        boolean z2;
        q1Var.getClass();
        if ((launcherActivityInfo.getApplicationInfo().flags & 1073741824) == 0) {
            z2 = !gi.k.d(userHandle, Process.myUserHandle()) ? ((UserManager) q1Var.f6069h.getSystemService(UserManager.class)).isQuietModeEnabled(userHandle) : false;
        }
        boolean z3 = z2;
        synchronized (q1Var.f6079r) {
            ComponentName componentName = launcherActivityInfo.getComponentName();
            gi.k.l(componentName, "info.componentName");
            ComponentKey componentKey = new ComponentKey(componentName, userHandle, launcherActivityInfo.getFirstInstallTime(), z3);
            if (q1Var.f6079r.contains(componentKey)) {
                LogTagBuildersKt.info(q1Var, "addActivityToList [Already Exist] : " + componentKey);
            } else {
                LogTagBuildersKt.info(q1Var, "addActivityToList [ADD] : " + componentKey);
                q1Var.f6079r.add(componentKey);
            }
        }
    }

    public static final void b(q1 q1Var, String str, UserHandle userHandle) {
        synchronized (q1Var.f6079r) {
            q1Var.f6079r.removeIf(new u4.o0(9, new o0(str, userHandle, 2)));
        }
    }

    public static final void c(q1 q1Var, UserHandle userHandle) {
        synchronized (q1Var.f6080s) {
            LinkedHashMap linkedHashMap = q1Var.f6080s;
            LinkedHashMap linkedHashMap2 = new LinkedHashMap();
            for (Map.Entry entry : linkedHashMap.entrySet()) {
                if (gi.k.d(((ComponentKey) entry.getKey()).getUser(), userHandle)) {
                    linkedHashMap2.put(entry.getKey(), entry.getValue());
                }
            }
            Iterator it = linkedHashMap2.keySet().iterator();
            while (it.hasNext()) {
                q1Var.f6080s.remove((ComponentKey) it.next());
            }
        }
        synchronized (q1Var.f6081t) {
            LinkedHashMap linkedHashMap3 = q1Var.f6081t;
            LinkedHashMap linkedHashMap4 = new LinkedHashMap();
            for (Map.Entry entry2 : linkedHashMap3.entrySet()) {
                if (gi.k.d(((ComponentKey) entry2.getKey()).getUser(), userHandle)) {
                    linkedHashMap4.put(entry2.getKey(), entry2.getValue());
                }
            }
            Iterator it2 = linkedHashMap4.keySet().iterator();
            while (it2.hasNext()) {
                q1Var.f6081t.remove((ComponentKey) it2.next());
            }
        }
    }

    public static final void d(q1 q1Var, String str, UserHandle userHandle) {
        synchronized (q1Var.f6080s) {
        }
        synchronized (q1Var.f6081t) {
        }
    }

    public final void e(String str, UserHandle userHandle) {
        List<AppWidgetProviderInfo> installedProvidersForProfile;
        if (str == null || (installedProvidersForProfile = this.f6078q.getInstalledProvidersForPackage(str, userHandle)) == null) {
            installedProvidersForProfile = this.f6078q.getInstalledProvidersForProfile(userHandle);
        }
        gi.k.l(installedProvidersForProfile, "packageName?.let {\n     …ersForProfile(userHandle)");
        Iterator<T> it = installedProvidersForProfile.iterator();
        while (true) {
            boolean z2 = false;
            if (!it.hasNext()) {
                break;
            }
            AppWidgetProviderInfo appWidgetProviderInfo = (AppWidgetProviderInfo) it.next();
            gi.k.l(appWidgetProviderInfo, "info");
            synchronized (this.f6080s) {
                if ((appWidgetProviderInfo.widgetFeatures & 2) != 0) {
                    LogTagBuildersKt.info(this, "info :" + appWidgetProviderInfo + " hidden from map as requested by provider");
                } else {
                    String packageName = appWidgetProviderInfo.provider.getPackageName();
                    ComponentKey componentKey = new ComponentKey(new ComponentName(packageName, packageName + "."), userHandle);
                    if (this.f6080s.get(componentKey) == null) {
                        LogTagBuildersKt.info(this, "addWidgetToList make key:" + componentKey + "  info:" + appWidgetProviderInfo);
                        this.f6080s.put(componentKey, uh.a.c(appWidgetProviderInfo));
                    } else {
                        List list = (List) this.f6080s.get(componentKey);
                        if (list != null && list.removeIf(new u4.o0(7, new androidx.compose.ui.platform.e(18, appWidgetProviderInfo)))) {
                            z2 = true;
                        }
                        if (z2) {
                            LogTagBuildersKt.info(this, "addWidgetToList remove duplicated key:" + componentKey + "  info:" + appWidgetProviderInfo);
                        }
                        if (((List) this.f6080s.get(componentKey)) != null) {
                            LogTagBuildersKt.info(this, "addWidgetToList add key:" + componentKey + "  info:" + appWidgetProviderInfo);
                            List list2 = (List) this.f6080s.get(componentKey);
                            if (list2 != null) {
                                list2.add(appWidgetProviderInfo);
                            }
                        }
                    }
                }
            }
        }
        List<LauncherActivityInfo> shortcutConfigActivityList = this.f6077p.getShortcutConfigActivityList(str, userHandle);
        gi.k.l(shortcutConfigActivityList, "launcherApps.getShortcut…(packageName, userHandle)");
        for (LauncherActivityInfo launcherActivityInfo : shortcutConfigActivityList) {
            gi.k.l(launcherActivityInfo, "info");
            synchronized (this.f6081t) {
                String packageName2 = launcherActivityInfo.getComponentName().getPackageName();
                ComponentKey componentKey2 = new ComponentKey(new ComponentName(packageName2, packageName2 + "."), userHandle);
                if (this.f6081t.get(componentKey2) == null) {
                    LogTagBuildersKt.info(this, "addShortcutToList make key:" + componentKey2 + "  info:" + launcherActivityInfo);
                    this.f6081t.put(componentKey2, uh.a.c(launcherActivityInfo));
                } else {
                    List list3 = (List) this.f6081t.get(componentKey2);
                    if (list3 != null && list3.removeIf(new u4.o0(6, new androidx.compose.ui.platform.e(17, launcherActivityInfo)))) {
                        LogTagBuildersKt.info(this, "addShortcutToList remove duplicated key:" + componentKey2 + "  info:" + launcherActivityInfo);
                    }
                    if (((List) this.f6081t.get(componentKey2)) != null) {
                        LogTagBuildersKt.info(this, "addShortcutToList add key:" + componentKey2 + "  info:" + launcherActivityInfo);
                        List list4 = (List) this.f6081t.get(componentKey2);
                        if (list4 != null) {
                            list4.add(launcherActivityInfo);
                        }
                    }
                }
            }
        }
    }

    public final void f() {
        List<UserHandle> profiles = this.f6077p.getProfiles();
        gi.k.l(profiles, "launcherApps.profiles");
        boolean z2 = false;
        if (!profiles.isEmpty()) {
            for (UserHandle userHandle : profiles) {
                PersonUtils personUtils = PersonUtils.INSTANCE;
                gi.k.l(userHandle, "it");
                if (personUtils.isWorkspaceUserId(userHandle)) {
                    z2 = true;
                    break;
                }
            }
        }
        this.f6083v = z2;
        LogTagBuildersKt.info(this, "exist work profile : " + z2);
    }

    public final void g() {
        if (this.f6082u.isCompleted()) {
            return;
        }
        BuildersKt__BuildersKt.runBlocking$default(null, new p1(this, null), 1, null);
    }

    @Override // com.honeyspace.sdk.source.PackageSource
    public final List getActivityList() {
        List listW0;
        g();
        synchronized (this.f6079r) {
            listW0 = nm.m.W0(this.f6079r);
        }
        return listW0;
    }

    @Override // com.honeyspace.sdk.source.PackageSource
    public final Flow getPackageUpdateEvent() {
        return this.f6076o;
    }

    @Override // com.honeyspace.sdk.source.PackageSource
    public final Map getShortCutMap() {
        LinkedHashMap linkedHashMap;
        g();
        synchronized (this.f6081t) {
            linkedHashMap = new LinkedHashMap();
            for (Map.Entry entry : this.f6081t.entrySet()) {
                ComponentKey componentKey = (ComponentKey) entry.getKey();
                List list = (List) entry.getValue();
                ArrayList arrayList = new ArrayList();
                arrayList.addAll(list);
                linkedHashMap.put(componentKey, arrayList);
            }
        }
        return linkedHashMap;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f6073l;
    }

    @Override // com.honeyspace.sdk.source.PackageSource
    public final Map getWidgetMap() {
        LinkedHashMap linkedHashMap;
        g();
        synchronized (this.f6080s) {
            linkedHashMap = new LinkedHashMap();
            for (Map.Entry entry : this.f6080s.entrySet()) {
                ComponentKey componentKey = (ComponentKey) entry.getKey();
                List list = (List) entry.getValue();
                ArrayList arrayList = new ArrayList();
                arrayList.addAll(list);
                linkedHashMap.put(componentKey, arrayList);
            }
        }
        return linkedHashMap;
    }

    @Override // com.honeyspace.sdk.source.PackageSource
    public final boolean isAppOnSdcard(ComponentKey componentKey) {
        gi.k.m(componentKey, "componentKey");
        try {
            ApplicationInfo applicationInfo = this.f6077p.getApplicationInfo(componentKey.getPackageName(), AppTransitionParams.TransitionParams.FLAG_CROP, componentKey.getUser());
            if (applicationInfo == null) {
                return false;
            }
            int i6 = applicationInfo.flags;
            return ((8388608 & i6) != 0 || applicationInfo.enabled) && (262144 & i6) != 0;
        } catch (PackageManager.NameNotFoundException unused) {
            return false;
        }
    }

    @Override // com.honeyspace.sdk.source.PackageSource
    public final boolean isComponentExist(ComponentKey componentKey) {
        LauncherApps launcherApps = this.f6077p;
        gi.k.m(componentKey, "componentKey");
        try {
            return launcherApps.getProfiles().contains(componentKey.getUser()) && launcherApps.isPackageEnabled(componentKey.getPackageName(), componentKey.getUser()) && launcherApps.isActivityEnabled(componentKey.getComponentName(), componentKey.getUser());
        } catch (IllegalArgumentException unused) {
            return false;
        }
    }

    @Override // com.honeyspace.sdk.source.PackageSource
    public final boolean isExistWorkProfile() {
        return this.f6083v;
    }

    @Override // com.honeyspace.sdk.source.PackageSource
    public final boolean isInvalidWidget(String str, UserHandle userHandle, boolean z2) {
        Object next;
        Iterable iterable;
        gi.k.m(str, "component");
        gi.k.m(userHandle, "user");
        if (isSafeMode()) {
            return false;
        }
        ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(str);
        Object obj = null;
        String packageName = componentNameUnflattenFromString != null ? componentNameUnflattenFromString.getPackageName() : null;
        List list = (List) ((LinkedHashMap) getWidgetMap()).get(packageName != null ? new ComponentKey(new ComponentName(packageName, packageName.concat(".")), userHandle) : null);
        if (list == null) {
            next = null;
            break;
        }
        Iterator it = list.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!gi.k.d(componentNameUnflattenFromString, ((AppWidgetProviderInfo) next).provider));
        Context context = this.f6069h;
        if (next == null) {
            try {
                Method declaredMethod = Class.forName("android.appwidget.AppWidgetManager").getDeclaredMethod("getInstalledProvidersForProfile", (Class[]) Arrays.copyOf(new Class[]{Integer.TYPE, UserHandle.class, String.class}, 3));
                declaredMethod.setAccessible(true);
                Object objInvoke = declaredMethod.invoke((AppWidgetManager) context.getSystemService(AppWidgetManager.class), Integer.valueOf(z2 ? 256 : AppTransitionParams.TransitionParams.FLAG_ALPHA), Process.myUserHandle(), null);
                gi.k.k(objInvoke, "null cannot be cast to non-null type kotlin.collections.List<android.appwidget.AppWidgetProviderInfo>");
                iterable = (List) objInvoke;
            } catch (Exception e3) {
                LogTagBuildersKt.errorInfo(this, "Cannot get easy mode widgets " + e3);
                iterable = nm.o.f18313e;
            }
            Iterator it2 = iterable.iterator();
            do {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                }
                next = it2.next();
            } while (!gi.k.d(componentNameUnflattenFromString, ((AppWidgetProviderInfo) next).provider));
        }
        if (next == null) {
            if (BnrUtils.INSTANCE.isFirstRestore(context)) {
                return false;
            }
            if (packageName != null) {
                List<AppWidgetProviderInfo> installedProvidersForPackage = this.f6078q.getInstalledProvidersForPackage(packageName, userHandle);
                gi.k.l(installedProvidersForPackage, "widgetManager.getInstall…   user\n                )");
                for (Object obj2 : installedProvidersForPackage) {
                    if (gi.k.d(componentNameUnflattenFromString, ((AppWidgetProviderInfo) obj2).provider)) {
                        obj = obj2;
                        break;
                    }
                }
                next = obj;
            }
        }
        return next == null;
    }

    @Override // com.honeyspace.sdk.source.PackageSource
    public final boolean isSafeMode() {
        return this.f6069h.getPackageManager().isSafeMode();
    }

    @Override // com.honeyspace.sdk.source.PackageSource
    public final void updateWidgetMap() {
        List<UserHandle> profiles = this.f6077p.getProfiles();
        gi.k.l(profiles, "launcherApps.profiles");
        for (UserHandle userHandle : profiles) {
            gi.k.l(userHandle, "user");
            e(null, userHandle);
        }
    }
}
