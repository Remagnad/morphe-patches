package com.sec.android.app.launcher.plugins;

import android.content.ComponentName;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.pm.ServiceInfo;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.support.v4.media.e;
import android.util.ArraySet;
import android.util.Log;
import android.view.LayoutInflater;
import com.honeyspace.common.performance.BinderChecker;
import com.sec.android.app.launcher.plugins.Plugin;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class PluginInstanceManager<T extends Plugin> {
    private static final boolean DEBUG = true;
    public static final String PLUGIN_PERMISSION = "com.sec.android.app.launcher.permission.PLUGIN";
    private static final String TAG = "PluginInstanceManager";
    private static Method sCreateApplicatoinContext;
    private final boolean isDebuggable;
    private final String mAction;
    private final boolean mAllowMultiple;
    private final ArraySet<String> mAllowlistedPlugins;
    private final Context mContext;
    private final PluginListener<T> mListener;
    final PluginInstanceManager<T>.MainHandler mMainHandler;
    private final PluginManagerImpl mManager;
    private final ArraySet<String> mPermissionAllowlistedPlugins;
    final PluginInstanceManager<T>.PluginHandler mPluginHandler;
    private final PackageManager mPm;
    private final VersionInfo mVersion;

    public class MainHandler extends Handler {
        private static final int PLUGIN_CONNECTED = 1;
        private static final int PLUGIN_DISCONNECTED = 2;

        public MainHandler(Looper looper) {
            super(looper);
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // android.os.Handler
        public void handleMessage(Message message) {
            int i6 = message.what;
            if (i6 != 1) {
                if (i6 != 2) {
                    super.handleMessage(message);
                    return;
                }
                Log.d(PluginInstanceManager.TAG, "onPluginDisconnected");
                PluginInstanceManager.this.mListener.onPluginDisconnected((Plugin) message.obj);
                Object obj = message.obj;
                if (obj instanceof PluginFragment) {
                    return;
                }
                ((Plugin) obj).onDestroy();
                return;
            }
            try {
                Log.d(PluginInstanceManager.TAG, "onPluginConnected");
                PluginPrefs.setHasPlugins(PluginInstanceManager.this.mContext);
                PluginInfo pluginInfo = (PluginInfo) message.obj;
                PluginInstanceManager.this.mManager.handleWtfs();
                if (!(message.obj instanceof PluginFragment)) {
                    ((Plugin) pluginInfo.mPlugin).onCreate(PluginInstanceManager.this.mContext, pluginInfo.mPluginContext);
                }
                PluginInstanceManager.this.mListener.onPluginConnected((Plugin) pluginInfo.mPlugin, pluginInfo.mPluginContext);
            } catch (Error | Exception e3) {
                Log.e(PluginInstanceManager.TAG, "error while onPluginConnected - " + Log.getStackTraceString(e3));
            }
        }
    }

    public static class PluginContextWrapper extends ContextWrapper {
        private final ClassLoader mClassLoader;
        private LayoutInflater mInflater;

        public PluginContextWrapper(Context context, ClassLoader classLoader) {
            super(context);
            this.mClassLoader = classLoader;
            Log.d(PluginInstanceManager.TAG, "PluginContext : " + context);
        }

        @Override // android.content.ContextWrapper, android.content.Context
        public Context getApplicationContext() {
            return this;
        }

        @Override // android.content.ContextWrapper, android.content.Context
        public ClassLoader getClassLoader() {
            return this.mClassLoader;
        }

        @Override // android.content.ContextWrapper, android.content.Context
        public Object getSystemService(String str) {
            if (!"layout_inflater".equals(str)) {
                return getBaseContext().getSystemService(str);
            }
            if (this.mInflater == null) {
                this.mInflater = LayoutInflater.from(getBaseContext()).cloneInContext(this);
            }
            return this.mInflater;
        }
    }

    public class PluginHandler extends Handler {
        private static final int QUERY_ALL = 1;
        private static final int QUERY_PKG = 2;
        private static final int REMOVE_PKG = 3;
        private static final int UPDATE_PKG = 4;
        private final ArrayList<PluginInfo<T>> mPlugins;

        public PluginHandler(Looper looper) {
            super(looper);
            this.mPlugins = new ArrayList<>();
        }

        private VersionInfo checkVersion(Class<?> cls, T t10, VersionInfo versionInfo) {
            VersionInfo versionInfoAddClass = new VersionInfo().addClass(cls);
            if (versionInfoAddClass.hasVersionInfo()) {
                versionInfo.checkVersion(versionInfoAddClass);
                return versionInfoAddClass;
            }
            if (t10.getVersion() == versionInfo.getDefaultVersion()) {
                return null;
            }
            Log.e(PluginInstanceManager.TAG, "Invalid legacy version");
            return null;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void handleQueryPlugins(String str) {
            Intent intent = new Intent(PluginInstanceManager.this.mAction);
            if (str != null) {
                if (!PluginInstanceManager.this.mAllowlistedPlugins.contains(str)) {
                    return;
                } else {
                    intent.setPackage(str);
                }
            }
            List<ResolveInfo> listQueryIntentServices = PluginInstanceManager.this.mPm.queryIntentServices(intent, 0);
            Log.i(PluginInstanceManager.TAG, "Found " + listQueryIntentServices.size() + " plugins");
            if (listQueryIntentServices.size() <= 1 || PluginInstanceManager.this.mAllowMultiple) {
                Iterator<ResolveInfo> it = listQueryIntentServices.iterator();
                while (it.hasNext()) {
                    ServiceInfo serviceInfo = it.next().serviceInfo;
                    PluginInfo<T> pluginInfoHandleLoadPlugin = handleLoadPlugin(new ComponentName(serviceInfo.packageName, serviceInfo.name));
                    if (pluginInfoHandleLoadPlugin != null) {
                        this.mPlugins.add(pluginInfoHandleLoadPlugin);
                        PluginInstanceManager.this.mMainHandler.obtainMessage(1, pluginInfoHandleLoadPlugin).sendToTarget();
                    }
                }
                return;
            }
            Log.w(PluginInstanceManager.TAG, "Multiple plugins found for " + PluginInstanceManager.this.mAction);
            Iterator<ResolveInfo> it2 = listQueryIntentServices.iterator();
            while (it2.hasNext()) {
                ServiceInfo serviceInfo2 = it2.next().serviceInfo;
                Log.w(PluginInstanceManager.TAG, BinderChecker.LINE_PREFIX + new ComponentName(serviceInfo2.packageName, serviceInfo2.name));
            }
        }

        /* JADX WARN: Multi-variable type inference failed */
        public PluginInfo<T> handleLoadPlugin(ComponentName componentName) {
            if (!PluginInstanceManager.this.isDebuggable && !PluginInstanceManager.this.isPluginAllowlisted(componentName)) {
                Log.w(PluginInstanceManager.TAG, "Plugin cannot be loaded on production build: " + componentName);
                return null;
            }
            if (!PluginInstanceManager.this.mManager.getPluginEnabler().isEnabled(componentName)) {
                Log.d(PluginInstanceManager.TAG, "Plugin is not enabled, aborting load: " + componentName);
                return null;
            }
            String packageName = componentName.getPackageName();
            String className = componentName.getClassName();
            try {
                ApplicationInfo applicationInfo = PluginInstanceManager.this.mPm.getApplicationInfo(packageName, 0);
                if (PluginInstanceManager.this.mPm.checkPermission(PluginInstanceManager.PLUGIN_PERMISSION, packageName) != 0 && !PluginInstanceManager.this.isPluginPermissionAllowlisted(componentName)) {
                    Log.d(PluginInstanceManager.TAG, "Plugin doesn't have permission: " + packageName);
                    return null;
                }
                ClassLoader classLoader = PluginInstanceManager.this.mManager.getClassLoader(applicationInfo);
                PluginContextWrapper pluginContextWrapper = new PluginContextWrapper(PluginInstanceManager.this.createApplicationContext(applicationInfo, 0), classLoader);
                Class<?> cls = Class.forName(className, true, classLoader);
                Plugin plugin = (Plugin) cls.newInstance();
                try {
                    VersionInfo versionInfoCheckVersion = checkVersion(cls, plugin, PluginInstanceManager.this.mVersion);
                    Log.d(PluginInstanceManager.TAG, "createPlugin");
                    return new PluginInfo<>(packageName, className, plugin, pluginContextWrapper, versionInfoCheckVersion);
                } catch (VersionInfo.InvalidVersionException unused) {
                    plugin.onLoadFail(PluginInstanceManager.this.mContext);
                    return null;
                }
            } catch (Throwable th2) {
                Log.w(PluginInstanceManager.TAG, "Couldn't load plugin: " + packageName, th2);
                return null;
            }
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            int i6 = message.what;
            if (i6 == 1) {
                Log.d(PluginInstanceManager.TAG, "queryAll " + PluginInstanceManager.this.mAction);
                for (int size = this.mPlugins.size() - 1; size >= 0; size--) {
                    PluginInfo<T> pluginInfo = this.mPlugins.get(size);
                    PluginInstanceManager.this.mListener.onPluginDisconnected(pluginInfo.mPlugin);
                    T t10 = pluginInfo.mPlugin;
                    if (!(t10 instanceof PluginFragment)) {
                        t10.onDestroy();
                    }
                }
                this.mPlugins.clear();
                handleQueryPlugins(null);
                return;
            }
            if (i6 == 2) {
                String str = (String) message.obj;
                if (PluginInstanceManager.this.mAllowlistedPlugins.contains(str)) {
                    StringBuilder sbT = e.t("queryPkg ", str, " ");
                    sbT.append(PluginInstanceManager.this.mAction);
                    Log.d(PluginInstanceManager.TAG, sbT.toString());
                }
                if (PluginInstanceManager.this.mAllowMultiple || this.mPlugins.size() == 0) {
                    handleQueryPlugins(str);
                    return;
                }
                Log.d(PluginInstanceManager.TAG, "Too many of " + PluginInstanceManager.this.mAction);
                return;
            }
            if (i6 != 3 && i6 != 4) {
                super.handleMessage(message);
                return;
            }
            String str2 = (String) message.obj;
            for (int size2 = this.mPlugins.size() - 1; size2 >= 0; size2--) {
                PluginInfo<T> pluginInfo2 = this.mPlugins.get(size2);
                if (pluginInfo2.mPackage.equals(str2)) {
                    PluginInstanceManager.this.mMainHandler.obtainMessage(2, pluginInfo2.mPlugin).sendToTarget();
                    if (message.what == 3) {
                        PluginInstanceManager.this.mListener.onPackageRemoved(pluginInfo2.mPlugin);
                    }
                    this.mPlugins.remove(size2);
                }
            }
        }
    }

    public static class PluginInfo<T> {
        private String mClass;
        String mPackage;
        T mPlugin;
        private final Context mPluginContext;
        private final VersionInfo mVersion;

        public PluginInfo(String str, String str2, T t10, Context context, VersionInfo versionInfo) {
            this.mPlugin = t10;
            this.mClass = str2;
            this.mPackage = str;
            this.mPluginContext = context;
            this.mVersion = versionInfo;
        }
    }

    public PluginInstanceManager(Context context, String str, PluginListener<T> pluginListener, boolean z2, Looper looper, VersionInfo versionInfo, PluginManagerImpl pluginManagerImpl) {
        this(context, context.getPackageManager(), str, pluginListener, z2, looper, versionInfo, pluginManagerImpl, false, pluginManagerImpl.getAllowlistedPlugins(), pluginManagerImpl.getPermissionAllowlistedPlugins());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Context createApplicationContext(ApplicationInfo applicationInfo, int i6) {
        if (sCreateApplicatoinContext == null) {
            try {
                Method declaredMethod = Class.forName("android.content.ContextWrapper").getDeclaredMethod("createApplicationContext", ApplicationInfo.class, Integer.TYPE);
                sCreateApplicatoinContext = declaredMethod;
                declaredMethod.setAccessible(true);
            } catch (ClassNotFoundException | NoSuchMethodException e3) {
                e3.printStackTrace();
            }
        }
        Method method = sCreateApplicatoinContext;
        if (method == null) {
            return null;
        }
        try {
            return (Context) method.invoke(this.mContext, applicationInfo, Integer.valueOf(i6));
        } catch (IllegalAccessException | IllegalArgumentException | InvocationTargetException e10) {
            e10.printStackTrace();
            return null;
        }
    }

    private void disable(PluginInfo pluginInfo, int i6) {
        ComponentName componentName = new ComponentName(pluginInfo.mPackage, pluginInfo.mClass);
        if (isPluginAllowlisted(componentName)) {
            return;
        }
        Log.w(TAG, "Disabling plugin " + componentName.flattenToShortString());
        this.mManager.getPluginEnabler().setDisabled(componentName, i6);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isPluginAllowlisted(ComponentName componentName) {
        for (String str : this.mAllowlistedPlugins) {
            ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(str);
            if (componentNameUnflattenFromString == null) {
                if (str.equals(componentName.getPackageName())) {
                    return true;
                }
            } else if (componentNameUnflattenFromString.equals(componentName)) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isPluginPermissionAllowlisted(ComponentName componentName) {
        for (String str : this.mPermissionAllowlistedPlugins) {
            ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(str);
            if (componentNameUnflattenFromString == null) {
                if (str.equals(componentName.getPackageName())) {
                    return true;
                }
            } else if (componentNameUnflattenFromString.equals(componentName)) {
                return true;
            }
        }
        return false;
    }

    public boolean checkAndDisable(String str) {
        boolean z2 = false;
        for (PluginInfo pluginInfo : new ArrayList(((PluginHandler) this.mPluginHandler).mPlugins)) {
            if (str.startsWith(pluginInfo.mPackage)) {
                disable(pluginInfo, 3);
                z2 = true;
            }
        }
        return z2;
    }

    public <T> boolean dependsOn(Plugin plugin, Class<T> cls) {
        for (PluginInfo pluginInfo : new ArrayList(((PluginHandler) this.mPluginHandler).mPlugins)) {
            if (pluginInfo.mPlugin.getClass().getName().equals(plugin.getClass().getName())) {
                return pluginInfo.mVersion != null && pluginInfo.mVersion.hasClass(cls);
            }
        }
        return false;
    }

    public void destroy() {
        Log.d(TAG, "stopListening");
        Iterator it = new ArrayList(((PluginHandler) this.mPluginHandler).mPlugins).iterator();
        while (it.hasNext()) {
            this.mMainHandler.obtainMessage(2, ((PluginInfo) it.next()).mPlugin).sendToTarget();
        }
    }

    public boolean disableAll() {
        ArrayList arrayList = new ArrayList(((PluginHandler) this.mPluginHandler).mPlugins);
        for (int i6 = 0; i6 < arrayList.size(); i6++) {
            disable((PluginInfo) arrayList.get(i6), 4);
        }
        return arrayList.size() != 0;
    }

    public PluginInfo<T> getPlugin() {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            Log.e(TAG, "Must be called from UI thread");
            return null;
        }
        this.mPluginHandler.handleQueryPlugins(null);
        if (((PluginHandler) this.mPluginHandler).mPlugins.size() <= 0) {
            return null;
        }
        this.mMainHandler.removeMessages(1);
        PluginInfo<T> pluginInfo = (PluginInfo) ((PluginHandler) this.mPluginHandler).mPlugins.get(0);
        PluginPrefs.setHasPlugins(this.mContext);
        pluginInfo.mPlugin.onCreate(this.mContext, ((PluginInfo) pluginInfo).mPluginContext);
        return pluginInfo;
    }

    public void loadAll() {
        Log.d(TAG, "startListening");
        this.mPluginHandler.sendEmptyMessage(1);
    }

    public void onPackageChange(String str) {
        this.mPluginHandler.obtainMessage(4, str).sendToTarget();
        this.mPluginHandler.obtainMessage(2, str).sendToTarget();
    }

    public void onPackageRemoved(String str) {
        this.mPluginHandler.obtainMessage(3, str).sendToTarget();
    }

    public String toString() {
        return String.format("%s@%s (action=%s)", getClass().getSimpleName(), Integer.valueOf(hashCode()), this.mAction);
    }

    public PluginInstanceManager(Context context, PackageManager packageManager, String str, PluginListener<T> pluginListener, boolean z2, Looper looper, VersionInfo versionInfo, PluginManagerImpl pluginManagerImpl, boolean z3, String[] strArr, String[] strArr2) {
        ArraySet<String> arraySet = new ArraySet<>();
        this.mAllowlistedPlugins = arraySet;
        ArraySet<String> arraySet2 = new ArraySet<>();
        this.mPermissionAllowlistedPlugins = arraySet2;
        this.mMainHandler = new MainHandler(Looper.getMainLooper());
        this.mPluginHandler = new PluginHandler(looper);
        this.mManager = pluginManagerImpl;
        this.mContext = context;
        this.mPm = packageManager;
        this.mAction = str;
        this.mListener = pluginListener;
        this.mAllowMultiple = z2;
        this.mVersion = versionInfo;
        arraySet.addAll(Arrays.asList(strArr));
        this.isDebuggable = z3;
        arraySet2.addAll(Arrays.asList(strArr2));
    }
}
