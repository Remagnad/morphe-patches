package com.sec.android.app.launcher.plugins;

import android.app.Notification;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.ApplicationInfo;
import android.content.pm.LauncherApps;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.graphics.drawable.Icon;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.os.UserHandle;
import android.support.v4.media.e;
import android.text.TextUtils;
import android.util.ArrayMap;
import android.util.ArraySet;
import android.util.Log;
import com.honeyspace.common.constants.ParserConstants;
import com.sec.android.app.launcher.plugins.annotations.ProvidesInterface;
import dalvik.system.PathClassLoader;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.util.Arrays;
import java.util.Iterator;
import java.util.Map;
import p8.k0;

/* JADX INFO: loaded from: classes2.dex */
public class PluginManagerImpl extends BroadcastReceiver implements PluginManager {
    static final String DISABLE_PLUGIN = "com.sec.android.app.launcher.action.DISABLE_PLUGIN";
    private static final String TAG = "PluginManagerImpl";
    private static PluginManager sInstance;
    private final boolean isDebuggable;
    private final ArraySet<String> mAllowlistedPlugins;
    private final Map<String, ClassLoader> mClassLoaders;
    private final Context mContext;
    private final PluginInstanceManagerFactory mFactory;
    private boolean mHasOneShot;
    private boolean mListening;
    private Looper mLooper;
    private final ArraySet<String> mOneShotPackages;
    private ClassLoaderFilter mParentClassLoader;
    private final ArraySet<String> mPermissionAllowlistedPlugins;
    private PluginAppsCallback mPluginAppsCallback;
    private final PluginEnabler mPluginEnabler;
    private final PluginInitializer mPluginInitializer;
    private final ArrayMap<String, PluginInstanceManager> mPluginMap;
    private final PluginPrefs mPluginPrefs;

    public static class ClassLoaderFilter extends ClassLoader {
        private final ClassLoader mBase;
        private final String mPackage;

        public ClassLoaderFilter(ClassLoader classLoader, String str) {
            super(ClassLoader.getSystemClassLoader());
            this.mBase = classLoader;
            this.mPackage = str;
        }

        @Override // java.lang.ClassLoader
        public Class<?> loadClass(String str, boolean z2) throws ClassNotFoundException {
            if (!str.startsWith(this.mPackage)) {
                super.loadClass(str, z2);
            }
            return this.mBase.loadClass(str);
        }
    }

    public static class CrashWhilePluginActiveException extends RuntimeException {
        public CrashWhilePluginActiveException(Throwable th2) {
            super(th2);
        }
    }

    public class PluginAppsCallback extends LauncherApps.Callback {
        private PluginAppsCallback() {
        }

        @Override // android.content.pm.LauncherApps.Callback
        public void onPackageAdded(String str, UserHandle userHandle) {
            if (str == null) {
                return;
            }
            Log.v(PluginManagerImpl.TAG, "onPackageAdded " + str + ", user : " + userHandle);
            if (PluginManagerImpl.this.isValidUser(userHandle)) {
                if (PluginManagerImpl.this.mOneShotPackages.contains(str)) {
                    PluginManagerImpl.this.sendNotification(str);
                }
                if (PluginManagerImpl.this.clearClassLoader(str)) {
                    Log.v(PluginManagerImpl.TAG, "Reloading ".concat(str));
                }
                Iterator it = PluginManagerImpl.this.mPluginMap.values().iterator();
                while (it.hasNext()) {
                    ((PluginInstanceManager) it.next()).onPackageChange(str);
                }
            }
        }

        @Override // android.content.pm.LauncherApps.Callback
        public void onPackageChanged(String str, UserHandle userHandle) {
            int disableReason;
            if (str == null) {
                return;
            }
            Log.v(PluginManagerImpl.TAG, "onPackageChanged " + str + ", user : " + userHandle);
            if (PluginManagerImpl.this.isValidUser(userHandle)) {
                if (PluginManagerImpl.this.mOneShotPackages.contains(str)) {
                    PluginManagerImpl.this.sendNotification(str);
                }
                if (PluginManagerImpl.this.clearClassLoader(str)) {
                    Log.v(PluginManagerImpl.TAG, "Reloading ".concat(str));
                }
                ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(str);
                if (componentNameUnflattenFromString != null && ((disableReason = PluginManagerImpl.this.getPluginEnabler().getDisableReason(componentNameUnflattenFromString)) == 3 || disableReason == 4 || disableReason == 2)) {
                    Log.i(PluginManagerImpl.TAG, "Re-enabling previously disabled plugin that has been updated: " + componentNameUnflattenFromString.flattenToShortString());
                    PluginManagerImpl.this.getPluginEnabler().setEnabled(componentNameUnflattenFromString);
                }
                Iterator it = PluginManagerImpl.this.mPluginMap.values().iterator();
                while (it.hasNext()) {
                    ((PluginInstanceManager) it.next()).onPackageChange(str);
                }
            }
        }

        @Override // android.content.pm.LauncherApps.Callback
        public void onPackageRemoved(String str, UserHandle userHandle) {
            if (str == null) {
                return;
            }
            Log.v(PluginManagerImpl.TAG, "onPackageRemoved " + str + ", user : " + userHandle);
            if (PluginManagerImpl.this.isValidUser(userHandle)) {
                if (PluginManagerImpl.this.mOneShotPackages.contains(str)) {
                    PluginManagerImpl.this.sendNotification(str);
                }
                if (PluginManagerImpl.this.clearClassLoader(str)) {
                    Log.v(PluginManagerImpl.TAG, "Reloading ".concat(str));
                }
                Iterator it = PluginManagerImpl.this.mPluginMap.values().iterator();
                while (it.hasNext()) {
                    ((PluginInstanceManager) it.next()).onPackageRemoved(str);
                }
            }
        }

        @Override // android.content.pm.LauncherApps.Callback
        public void onPackagesAvailable(String[] strArr, UserHandle userHandle, boolean z2) {
        }

        @Override // android.content.pm.LauncherApps.Callback
        public void onPackagesUnavailable(String[] strArr, UserHandle userHandle, boolean z2) {
        }
    }

    public class PluginExceptionHandler implements Thread.UncaughtExceptionHandler {
        private final Thread.UncaughtExceptionHandler mHandler;

        private boolean checkStack(Throwable th2) {
            if (th2 == null) {
                return false;
            }
            boolean zCheckAndDisable = false;
            for (StackTraceElement stackTraceElement : th2.getStackTrace()) {
                Iterator it = PluginManagerImpl.this.mPluginMap.values().iterator();
                while (it.hasNext()) {
                    zCheckAndDisable |= ((PluginInstanceManager) it.next()).checkAndDisable(stackTraceElement.getClassName());
                }
            }
            return checkStack(th2.getCause()) | zCheckAndDisable;
        }

        @Override // java.lang.Thread.UncaughtExceptionHandler
        public void uncaughtException(Thread thread, Throwable th2) {
            if (SystemPropertiesWrapper.getBoolean("plugin.debugging", false)) {
                this.mHandler.uncaughtException(thread, th2);
                return;
            }
            boolean zCheckStack = checkStack(th2);
            if (!zCheckStack) {
                Iterator it = PluginManagerImpl.this.mPluginMap.values().iterator();
                while (it.hasNext()) {
                    zCheckStack |= ((PluginInstanceManager) it.next()).disableAll();
                }
            }
            if (zCheckStack) {
                th2 = new CrashWhilePluginActiveException(th2);
            }
            Thread.UncaughtExceptionHandler uncaughtExceptionHandler = this.mHandler;
            if (uncaughtExceptionHandler != null) {
                uncaughtExceptionHandler.uncaughtException(thread, th2);
            }
        }

        private PluginExceptionHandler(Thread.UncaughtExceptionHandler uncaughtExceptionHandler) {
            this.mHandler = uncaughtExceptionHandler;
        }
    }

    public static class PluginInstanceManagerFactory {
        public <T extends Plugin> PluginInstanceManager createPluginInstanceManager(Context context, String str, PluginListener<T> pluginListener, boolean z2, Looper looper, Class<?> cls, PluginManagerImpl pluginManagerImpl) {
            return new PluginInstanceManager(context, str, pluginListener, z2, looper, new VersionInfo().addClass(cls), pluginManagerImpl);
        }
    }

    public PluginManagerImpl(Context context, PluginInitializer pluginInitializer) {
        this(context, new PluginInstanceManagerFactory(), false, Thread.getDefaultUncaughtExceptionHandler(), pluginInitializer);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean clearClassLoader(String str) {
        return this.mClassLoaders.remove(str) != null;
    }

    private boolean isPluginAllowlisted(ComponentName componentName) {
        for (String str : this.mAllowlistedPlugins) {
            ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(str);
            if (componentNameUnflattenFromString != null) {
                if (componentNameUnflattenFromString.equals(componentName)) {
                    return true;
                }
            } else if (str.equals(componentName.getPackageName())) {
                return true;
            }
        }
        return false;
    }

    private boolean isPluginPackageAllowlisted(String str) {
        for (String str2 : this.mAllowlistedPlugins) {
            ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(str2);
            if (componentNameUnflattenFromString != null) {
                if (componentNameUnflattenFromString.getPackageName().equals(str)) {
                    return true;
                }
            } else if (str2.equals(str)) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isValidUser(UserHandle userHandle) {
        return Process.myUserHandle().equals(userHandle);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void lambda$dump$0(PrintWriter printWriter, String str, PluginInstanceManager pluginInstanceManager) {
        printWriter.println(String.format("    %s -> %s", str, pluginInstanceManager));
    }

    private void registerPluginAppsCallback() {
        Log.i(TAG, "registerPluginAppsCallback");
        LauncherApps launcherApps = (LauncherApps) this.mContext.getApplicationContext().getSystemService("launcherapps");
        if (launcherApps != null) {
            launcherApps.registerCallback(this.mPluginAppsCallback);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sendNotification(String str) {
        String string;
        int identifier = this.mContext.getResources().getIdentifier("tuner", "drawable", this.mContext.getPackageName());
        int identifier2 = Resources.getSystem().getIdentifier("system_notification_accent_color", ParserConstants.ATTR_COLOR, "android");
        try {
            PackageManager packageManager = this.mContext.getPackageManager();
            string = packageManager.getApplicationInfo(str, 0).loadLabel(packageManager).toString();
        } catch (PackageManager.NameNotFoundException unused) {
            string = str;
        }
        Notification.Builder contentText = new Notification.Builder(this.mContext, "ALR").setSmallIcon(identifier).setWhen(0L).setShowWhen(false).setPriority(2).setVisibility(1).setColor(this.mContext.getColor(identifier2)).setContentTitle("Plugin \"" + string + "\" has updated").setContentText("Restart SysUI for changes to take effect.");
        contentText.addAction(new Notification.Action.Builder((Icon) null, "Restart SysUI", PendingIntent.getBroadcast(this.mContext, 0, new Intent("com.android.systemui.action.RESTART").setData(Uri.parse("package://" + str)), 0)).build());
        ((NotificationManager) this.mContext.getSystemService(NotificationManager.class)).notify(str, 6, contentText.build());
    }

    private void startListening() {
        if (this.mListening) {
            return;
        }
        this.mListening = true;
        this.mContext.registerReceiver(this, new IntentFilter("android.intent.action.USER_UNLOCKED"));
        registerPluginAppsCallback();
    }

    private void stopListening() {
        if (!this.mListening || this.mHasOneShot) {
            return;
        }
        this.mListening = false;
        this.mContext.unregisterReceiver(this);
        unregisterPluginAppsCallback();
    }

    private void unregisterPluginAppsCallback() {
        Log.i(TAG, "unregisterPluginAppsCallback");
        LauncherApps launcherApps = (LauncherApps) this.mContext.getApplicationContext().getSystemService("launcherapps");
        if (launcherApps != null) {
            launcherApps.unregisterCallback(this.mPluginAppsCallback);
        }
    }

    @Override // com.sec.android.app.launcher.plugins.PluginManager
    public <T extends Plugin> void addPluginListener(PluginListener<T> pluginListener, Class<?> cls) {
        addPluginListener((PluginListener) pluginListener, cls, false);
    }

    @Override // com.sec.android.app.launcher.plugins.PluginManager
    public <T> boolean dependsOn(Plugin plugin, Class<T> cls) {
        for (int i6 = 0; i6 < this.mPluginMap.size(); i6++) {
            if (this.mPluginMap.valueAt(i6).dependsOn(plugin, cls)) {
                return true;
            }
        }
        return false;
    }

    public void dump(FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        printWriter.println(String.format("  plugin map (%d):", Integer.valueOf(this.mPluginMap.size())));
        this.mPluginMap.forEach(new k0(1, printWriter));
    }

    @Override // com.sec.android.app.launcher.plugins.PluginManager
    public String[] getAllowlistedPlugins() {
        return (String[]) this.mAllowlistedPlugins.toArray(new String[0]);
    }

    public ClassLoader getClassLoader(ApplicationInfo applicationInfo) {
        if (this.isDebuggable || isPluginPackageAllowlisted(applicationInfo.packageName)) {
            if (this.mClassLoaders.containsKey(applicationInfo.packageName)) {
                return this.mClassLoaders.get(applicationInfo.packageName);
            }
            PathClassLoader pathClassLoader = new PathClassLoader(applicationInfo.sourceDir, getParentClassLoader());
            this.mClassLoaders.put(applicationInfo.packageName, pathClassLoader);
            return pathClassLoader;
        }
        Log.w(TAG, "Cannot get class loader for non-allowlisted plugin. Src:" + applicationInfo.sourceDir + ", pkg: " + applicationInfo.packageName);
        return null;
    }

    @Override // com.sec.android.app.launcher.plugins.PluginManager
    public <T extends Plugin> T getOneShotPlugin(Class<T> cls) {
        ProvidesInterface providesInterface = (ProvidesInterface) cls.getDeclaredAnnotation(ProvidesInterface.class);
        if (providesInterface == null) {
            Log.e(TAG, cls + " doesn't provide an interface");
            return null;
        }
        if (!TextUtils.isEmpty(providesInterface.action())) {
            return (T) getOneShotPlugin(providesInterface.action(), cls);
        }
        Log.e(TAG, cls + " doesn't provide an action");
        return null;
    }

    public ClassLoader getParentClassLoader() {
        if (this.mParentClassLoader == null) {
            this.mParentClassLoader = new ClassLoaderFilter(getClass().getClassLoader(), "com.sec.android.app.launcher.plugins");
        }
        return this.mParentClassLoader;
    }

    public String[] getPermissionAllowlistedPlugins() {
        return (String[]) this.mPermissionAllowlistedPlugins.toArray(new String[0]);
    }

    public PluginEnabler getPluginEnabler() {
        return this.mPluginEnabler;
    }

    public void handleWtfs() {
        this.mPluginInitializer.handleWtfs();
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        int disableReason;
        String string;
        Log.d(TAG, "onReceive : " + intent);
        if ("android.intent.action.USER_UNLOCKED".equals(intent.getAction())) {
            Iterator<PluginInstanceManager> it = this.mPluginMap.values().iterator();
            while (it.hasNext()) {
                it.next().loadAll();
            }
            return;
        }
        if (DISABLE_PLUGIN.equals(intent.getAction())) {
            ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(intent.getData().toString().substring(10));
            if (isPluginAllowlisted(componentNameUnflattenFromString)) {
                return;
            }
            getPluginEnabler().setDisabled(componentNameUnflattenFromString, 2);
            ((NotificationManager) this.mContext.getSystemService(NotificationManager.class)).cancel(componentNameUnflattenFromString.getClassName(), 6);
            return;
        }
        String encodedSchemeSpecificPart = intent.getData().getEncodedSchemeSpecificPart();
        ComponentName componentNameUnflattenFromString2 = ComponentName.unflattenFromString(encodedSchemeSpecificPart);
        if (this.mOneShotPackages.contains(encodedSchemeSpecificPart)) {
            int identifier = this.mContext.getResources().getIdentifier("tuner", "drawable", this.mContext.getPackageName());
            int identifier2 = Resources.getSystem().getIdentifier("system_notification_accent_color", ParserConstants.ATTR_COLOR, "android");
            try {
                PackageManager packageManager = this.mContext.getPackageManager();
                string = packageManager.getApplicationInfo(encodedSchemeSpecificPart, 0).loadLabel(packageManager).toString();
            } catch (PackageManager.NameNotFoundException unused) {
                string = encodedSchemeSpecificPart;
            }
            Notification.Builder contentText = new Notification.Builder(this.mContext, "ALR").setSmallIcon(identifier).setWhen(0L).setShowWhen(false).setPriority(2).setVisibility(1).setColor(this.mContext.getColor(identifier2)).setContentTitle("Plugin \"" + string + "\" has updated").setContentText("Restart SysUI for changes to take effect.");
            contentText.addAction(new Notification.Action.Builder((Icon) null, "Restart SysUI", PendingIntent.getBroadcast(this.mContext, 0, new Intent("com.android.systemui.action.RESTART").setData(Uri.parse("package://" + encodedSchemeSpecificPart)), 0)).build());
            ((NotificationManager) this.mContext.getSystemService(NotificationManager.class)).notify(encodedSchemeSpecificPart, 6, contentText.build());
        }
        if (clearClassLoader(encodedSchemeSpecificPart)) {
            Log.v(TAG, "Reloading " + encodedSchemeSpecificPart);
        }
        if ("android.intent.action.PACKAGE_REPLACED".equals(intent.getAction()) && componentNameUnflattenFromString2 != null && ((disableReason = getPluginEnabler().getDisableReason(componentNameUnflattenFromString2)) == 3 || disableReason == 4 || disableReason == 2)) {
            Log.i(TAG, "Re-enabling previously disabled plugin that has been updated: " + componentNameUnflattenFromString2.flattenToShortString());
            getPluginEnabler().setEnabled(componentNameUnflattenFromString2);
        }
        if ("android.intent.action.PACKAGE_REMOVED".equals(intent.getAction())) {
            Iterator<PluginInstanceManager> it2 = this.mPluginMap.values().iterator();
            while (it2.hasNext()) {
                it2.next().onPackageRemoved(encodedSchemeSpecificPart);
            }
        } else {
            Iterator<PluginInstanceManager> it3 = this.mPluginMap.values().iterator();
            while (it3.hasNext()) {
                it3.next().onPackageChange(encodedSchemeSpecificPart);
            }
        }
    }

    @Override // com.sec.android.app.launcher.plugins.PluginManager
    public void removePluginListener(Class<?> cls) {
        String action = PluginManager.Helper.getAction(cls);
        if (this.mPluginMap.containsKey(action)) {
            this.mPluginMap.remove(action).destroy();
            if (this.mPluginMap.size() == 0) {
                stopListening();
            }
            Log.i(TAG, "removePluginListener");
        }
    }

    @Override // com.sec.android.app.launcher.plugins.PluginManager
    public <T extends Plugin> void addPluginListener(PluginListener<T> pluginListener, Class<?> cls, boolean z2) {
        addPluginListener(PluginManager.Helper.getAction(cls), pluginListener, cls, z2);
    }

    public <T extends Plugin> void addPluginListener(String str, PluginListener<T> pluginListener, Class<?> cls) {
        addPluginListener(str, pluginListener, cls, false);
    }

    public PluginManagerImpl(Context context, PluginInstanceManagerFactory pluginInstanceManagerFactory, boolean z2, Thread.UncaughtExceptionHandler uncaughtExceptionHandler, final PluginInitializer pluginInitializer) {
        this.mPluginMap = new ArrayMap<>();
        this.mClassLoaders = new ArrayMap();
        this.mOneShotPackages = new ArraySet<>();
        ArraySet<String> arraySet = new ArraySet<>();
        this.mAllowlistedPlugins = arraySet;
        ArraySet<String> arraySet2 = new ArraySet<>();
        this.mPermissionAllowlistedPlugins = arraySet2;
        this.mPluginAppsCallback = new PluginAppsCallback();
        this.mContext = context;
        this.mFactory = pluginInstanceManagerFactory;
        this.mLooper = pluginInitializer.getBgLooper();
        this.isDebuggable = z2;
        arraySet.addAll(Arrays.asList(pluginInitializer.getAllowlistedPlugins(context)));
        this.mPluginPrefs = new PluginPrefs(context);
        this.mPluginEnabler = pluginInitializer.getPluginEnabler(context);
        this.mPluginInitializer = pluginInitializer;
        arraySet2.addAll(Arrays.asList(pluginInitializer.getPermissionAllowlistedPlugins(context)));
        Thread.setDefaultUncaughtExceptionHandler(new PluginExceptionHandler(uncaughtExceptionHandler));
        new Handler(this.mLooper).post(new Runnable() { // from class: com.sec.android.app.launcher.plugins.PluginManagerImpl.1
            @Override // java.lang.Runnable
            public void run() {
                pluginInitializer.onPluginManagerInit();
            }
        });
        Log.d(TAG, "PluginManagerImpl");
    }

    @Override // com.sec.android.app.launcher.plugins.PluginManager
    public <T extends Plugin> void addPluginListener(String str, PluginListener<T> pluginListener, Class cls, boolean z2) {
        e.y("addPluginListener : ", str, TAG);
        this.mPluginPrefs.addAction(str);
        PluginInstanceManager pluginInstanceManagerCreatePluginInstanceManager = this.mFactory.createPluginInstanceManager(this.mContext, str, pluginListener, z2, this.mLooper, cls, this);
        pluginInstanceManagerCreatePluginInstanceManager.loadAll();
        this.mPluginMap.put(str, pluginInstanceManagerCreatePluginInstanceManager);
        startListening();
    }

    @Override // com.sec.android.app.launcher.plugins.PluginManager
    public <T extends Plugin> T getOneShotPlugin(String str, Class<?> cls) {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            Log.e(TAG, "Must be called from UI thread");
            return null;
        }
        PluginInstanceManager pluginInstanceManagerCreatePluginInstanceManager = this.mFactory.createPluginInstanceManager(this.mContext, str, null, false, this.mLooper, cls, this);
        this.mPluginPrefs.addAction(str);
        PluginInstanceManager.PluginInfo<T> plugin = pluginInstanceManagerCreatePluginInstanceManager.getPlugin();
        if (plugin == null) {
            return null;
        }
        this.mOneShotPackages.add(plugin.mPackage);
        this.mHasOneShot = true;
        startListening();
        return plugin.mPlugin;
    }
}
