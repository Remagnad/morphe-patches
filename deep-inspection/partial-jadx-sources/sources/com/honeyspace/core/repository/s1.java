package com.honeyspace.core.repository;

import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.pm.ServiceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.plugin.PluginContextWrapper;
import com.honeyspace.sdk.BuildConfig;
import com.honeyspace.sdk.HoneyFactory;
import com.honeyspace.sdk.HoneyPlugin;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import dagger.hilt.android.qualifiers.ApplicationContext;
import dalvik.system.PathClassLoader;
import java.lang.ref.WeakReference;
import java.util.LinkedHashMap;
import java.util.List;
import javax.inject.Inject;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes.dex */
public final class s1 implements LogTag {

    @Inject
    public Provider<HoneyPlugin> builtInPluginProver;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f6116e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f6117h;

    @Inject
    public HoneySharedData honeySharedData;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LinkedHashMap f6118i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public HoneyFactory f6119j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public HoneyDataSource f6120k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public HoneySystemSource f6121l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public HoneySystemController f6122m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final PackageManager f6123n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public r1 f6124o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public WeakReference f6125p;

    @Inject
    public s1(@ApplicationContext Context context) {
        gi.k.m(context, "applicationContext");
        this.f6116e = context;
        this.f6117h = "PluginManager";
        this.f6118i = new LinkedHashMap();
        this.f6123n = context.getPackageManager();
        this.f6125p = new WeakReference(context);
    }

    public final HoneyPlugin a(String str) {
        ServiceInfo serviceInfo;
        HoneyPlugin honeyPlugin;
        boolean z2 = str == null || dn.n.s0(str);
        Context context = this.f6116e;
        String packageName = z2 ? context.getPackageName() : str;
        LinkedHashMap linkedHashMap = this.f6118i;
        HoneyPlugin honeyPlugin2 = (HoneyPlugin) linkedHashMap.get(packageName);
        if (honeyPlugin2 != null) {
            return honeyPlugin2;
        }
        if (dn.n.k0(packageName, context.getPackageName(), false)) {
            String packageName2 = context.getPackageName();
            gi.k.l(packageName2, "applicationContext.packageName");
            Object obj = linkedHashMap.get(packageName2);
            if (obj == null) {
                Provider<HoneyPlugin> provider = this.builtInPluginProver;
                if (provider == null) {
                    gi.k.Z("builtInPluginProver");
                    throw null;
                }
                Object obj2 = provider.get();
                HoneyPlugin honeyPlugin3 = (HoneyPlugin) obj2;
                Context context2 = this.f6116e;
                Context context3 = (Context) this.f6125p.get();
                Context context4 = context3 == null ? context : context3;
                HoneyFactory honeyFactory = this.f6119j;
                if (honeyFactory == null) {
                    gi.k.Z("honeyFactory");
                    throw null;
                }
                HoneyDataSource honeyDataSource = this.f6120k;
                if (honeyDataSource == null) {
                    gi.k.Z("honeyDataSource");
                    throw null;
                }
                HoneySystemSource honeySystemSource = this.f6121l;
                if (honeySystemSource == null) {
                    gi.k.Z("honeySystemSource");
                    throw null;
                }
                HoneySystemController honeySystemController = this.f6122m;
                if (honeySystemController == null) {
                    gi.k.Z("honeySystemController");
                    throw null;
                }
                HoneySharedData honeySharedData = this.honeySharedData;
                if (honeySharedData == null) {
                    gi.k.Z("honeySharedData");
                    throw null;
                }
                honeyPlugin3.onCreate(context2, context4, honeyFactory, honeyDataSource, honeySystemSource, honeySystemController, honeySharedData);
                gi.k.l(obj2, "builtInPluginProver.get(…          )\n            }");
                obj = (HoneyPlugin) obj2;
                linkedHashMap.put(packageName2, obj);
            }
            return (HoneyPlugin) obj;
        }
        Intent intent = new Intent("com.samsung.android.app.honeyspace.action.PLUGIN_HONEY").setPackage(packageName);
        PackageManager.ResolveInfoFlags resolveInfoFlagsOf = PackageManager.ResolveInfoFlags.of(512L);
        PackageManager packageManager = this.f6123n;
        List<ResolveInfo> listQueryIntentServices = packageManager.queryIntentServices(intent, resolveInfoFlagsOf);
        gi.k.l(listQueryIntentServices, "packageManager.queryInte…  )\n                    )");
        LogTagBuildersKt.info(this, "get() packageName=" + ((Object) packageName) + ", result=" + listQueryIntentServices);
        if ((!listQueryIntentServices.isEmpty()) && (serviceInfo = listQueryIntentServices.get(0).serviceInfo) != null) {
            String str2 = serviceInfo.packageName;
            String str3 = serviceInfo.name;
            try {
                ApplicationInfo applicationInfo = packageManager.getApplicationInfo(str2, PackageManager.ApplicationInfoFlags.of(0L));
                gi.k.l(applicationInfo, "packageManager.getApplic…Flags.of(0)\n            )");
                PathClassLoader pathClassLoader = new PathClassLoader(applicationInfo.sourceDir, b());
                Context contextCreatePackageContext = context.createPackageContext(str2, 0);
                gi.k.l(contextCreatePackageContext, "applicationContext.createPackageContext(pkg, 0)");
                PluginContextWrapper pluginContextWrapper = new PluginContextWrapper(contextCreatePackageContext, context, pathClassLoader);
                honeyPlugin = (HoneyPlugin) HoneyPlugin.class.cast(Class.forName(str3, true, pathClassLoader).newInstance());
                if (honeyPlugin != null) {
                    gi.k.l(str2, "pkg");
                    linkedHashMap.put(str2, honeyPlugin);
                    Context context5 = this.f6116e;
                    HoneyFactory honeyFactory2 = this.f6119j;
                    if (honeyFactory2 == null) {
                        gi.k.Z("honeyFactory");
                        throw null;
                    }
                    HoneyDataSource honeyDataSource2 = this.f6120k;
                    if (honeyDataSource2 == null) {
                        gi.k.Z("honeyDataSource");
                        throw null;
                    }
                    HoneySystemSource honeySystemSource2 = this.f6121l;
                    if (honeySystemSource2 == null) {
                        gi.k.Z("honeySystemSource");
                        throw null;
                    }
                    HoneySystemController honeySystemController2 = this.f6122m;
                    if (honeySystemController2 == null) {
                        gi.k.Z("honeySystemController");
                        throw null;
                    }
                    HoneySharedData honeySharedData2 = this.honeySharedData;
                    if (honeySharedData2 == null) {
                        gi.k.Z("honeySharedData");
                        throw null;
                    }
                    honeyPlugin.onCreate(context5, pluginContextWrapper, honeyFactory2, honeyDataSource2, honeySystemSource2, honeySystemController2, honeySharedData2);
                    Context context6 = (Context) this.f6125p.get();
                    if (context6 != null) {
                        honeyPlugin.setUiContext(context6);
                    }
                } else {
                    honeyPlugin = null;
                }
            } catch (Throwable th2) {
                th2.printStackTrace();
            }
            if (honeyPlugin != null) {
                return honeyPlugin;
            }
        }
        LogTagBuildersKt.errorInfo(this, "Plugin loading failed.");
        return null;
    }

    public final r1 b() {
        if (this.f6124o == null) {
            ClassLoader classLoader = s1.class.getClassLoader();
            this.f6124o = classLoader != null ? new r1(classLoader, tm.a.s0(BuildConfig.LIBRARY_PACKAGE_NAME, com.honeyspace.common.BuildConfig.LIBRARY_PACKAGE_NAME, "com.honeyspace.ui.common.data.", "com.honeyspace.ui.common.di.", "com.honeyspace.ui.common.entity.", "com.honeyspace.ui.common.quickoption.", "com.honeyspace.ui.common.drag.", "com.honeyspace.ui.common.iconview", "androidx.core.util", "androidx.lifecycle", "dagger.hilt", "javax.inject", "kotlin.", "kotlinx.")) : null;
        }
        return this.f6124o;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f6117h;
    }
}
