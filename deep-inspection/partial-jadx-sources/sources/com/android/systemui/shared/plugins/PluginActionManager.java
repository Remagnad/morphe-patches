package com.android.systemui.shared.plugins;

import android.app.ActivityManager;
import android.app.Notification;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.pm.ServiceInfo;
import android.content.res.Resources;
import android.graphics.drawable.Icon;
import android.net.Uri;
import android.support.v4.media.e;
import android.util.ArraySet;
import android.util.Log;
import android.view.LayoutInflater;
import com.android.systemui.plugins.Plugin;
import com.android.systemui.plugins.PluginListener;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.performance.BinderChecker;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public class PluginActionManager<T extends Plugin> {
    private static final boolean DEBUG = true;
    public static final String PLUGIN_PERMISSION = "com.android.systemui.permission.PLUGIN";
    private static final String TAG = "PluginActionManager";
    private final String mAction;
    private final boolean mAllowMultiple;
    private final boolean mAllowMultipleUsers;
    private final Executor mBgExecutor;
    private final Context mContext;
    private final int mDisplayId;
    private final boolean mIsDebuggable;
    private final PluginListener<T> mListener;
    private final Executor mMainExecutor;
    private final NotificationManager mNotificationManager;
    private final Class<T> mPluginClass;
    private final PluginEnabler mPluginEnabler;
    private final PluginInstance.Factory mPluginInstanceFactory;
    private final ArrayList<PluginInstance<T>> mPluginInstances;
    private final PackageManager mPm;
    private final ArraySet<String> mPrivilegedPlugins;

    public static class Factory {
        private final Executor mBgExecutor;
        private final Context mContext;
        private final Executor mMainExecutor;
        private final NotificationManager mNotificationManager;
        private final PackageManager mPackageManager;
        private final PluginEnabler mPluginEnabler;
        private final PluginInstance.Factory mPluginInstanceFactory;
        private final List<String> mPrivilegedPlugins;

        public Factory(Context context, PackageManager packageManager, Executor executor, Executor executor2, NotificationManager notificationManager, PluginEnabler pluginEnabler, List<String> list, PluginInstance.Factory factory) {
            this.mContext = context;
            this.mPackageManager = packageManager;
            this.mMainExecutor = executor;
            this.mBgExecutor = executor2;
            this.mNotificationManager = notificationManager;
            this.mPluginEnabler = pluginEnabler;
            this.mPrivilegedPlugins = list;
            this.mPluginInstanceFactory = factory;
        }

        public <T extends Plugin> PluginActionManager<T> create(String str, PluginListener<T> pluginListener, Class<T> cls, boolean z2, boolean z3) {
            return new PluginActionManager<>(this.mContext, this.mPackageManager, str, pluginListener, cls, z2, this.mMainExecutor, this.mBgExecutor, z3, this.mNotificationManager, this.mPluginEnabler, this.mPrivilegedPlugins, this.mPluginInstanceFactory, false, 0, 0);
        }

        public <T extends Plugin> PluginActionManager<T> create(String str, PluginListener<T> pluginListener, Class<T> cls, boolean z2, boolean z3, boolean z9, int i6) {
            return new PluginActionManager<>(this.mContext, this.mPackageManager, str, pluginListener, cls, z2, this.mMainExecutor, this.mBgExecutor, z3, this.mNotificationManager, this.mPluginEnabler, this.mPrivilegedPlugins, this.mPluginInstanceFactory, z9, i6, 0);
        }
    }

    public static class PluginContextWrapper extends ContextWrapper {
        private final ClassLoader mClassLoader;
        private LayoutInflater mInflater;

        public PluginContextWrapper(Context context, ClassLoader classLoader) {
            super(context);
            this.mClassLoader = classLoader;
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

    public /* synthetic */ PluginActionManager(Context context, PackageManager packageManager, String str, PluginListener pluginListener, Class cls, boolean z2, Executor executor, Executor executor2, boolean z3, NotificationManager notificationManager, PluginEnabler pluginEnabler, List list, PluginInstance.Factory factory, boolean z9, int i6, int i10) {
        this(context, packageManager, str, pluginListener, cls, z2, executor, executor2, z3, notificationManager, pluginEnabler, list, factory, z9, i6);
    }

    private boolean disable(PluginInstance<T> pluginInstance, int i6) {
        ComponentName componentName = pluginInstance.getComponentName();
        if (isPluginPrivileged(componentName)) {
            return false;
        }
        Log.w(TAG, "Disabling plugin " + componentName.flattenToShortString());
        this.mPluginEnabler.setDisabled(componentName, i6);
        return true;
    }

    private void handleQueryPlugins(String str) {
        Intent intent = new Intent(this.mAction);
        if (str != null) {
            intent.setPackage(str);
        }
        List<ResolveInfo> listQueryIntentServices = this.mPm.queryIntentServices(intent, 0);
        Log.d(TAG, "Found " + listQueryIntentServices.size() + " plugins");
        Iterator<ResolveInfo> it = listQueryIntentServices.iterator();
        while (it.hasNext()) {
            ServiceInfo serviceInfo = it.next().serviceInfo;
            Log.d(TAG, BinderChecker.LINE_PREFIX + new ComponentName(serviceInfo.packageName, serviceInfo.name));
        }
        if (listQueryIntentServices.size() > 1 && !this.mAllowMultiple) {
            Log.w(TAG, "Multiple plugins found for " + this.mAction);
            return;
        }
        Iterator<ResolveInfo> it2 = listQueryIntentServices.iterator();
        while (it2.hasNext()) {
            ServiceInfo serviceInfo2 = it2.next().serviceInfo;
            PluginInstance<T> pluginInstanceLoadPluginComponent = loadPluginComponent(new ComponentName(serviceInfo2.packageName, serviceInfo2.name));
            if (pluginInstanceLoadPluginComponent != null) {
                this.mPluginInstances.add(pluginInstanceLoadPluginComponent);
                this.mMainExecutor.execute(new a(this, pluginInstanceLoadPluginComponent, 3));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$reloadPackage$3(String str) {
        lambda$onPackageRemoved$2(str);
        queryPkg(str);
    }

    private PluginInstance<T> loadPluginComponent(ComponentName componentName) {
        if (!this.mIsDebuggable && !isPluginPrivileged(componentName)) {
            Log.w(TAG, "Plugin cannot be loaded on production build: " + componentName);
            return null;
        }
        if (!this.mPluginEnabler.isEnabled(componentName)) {
            Log.d(TAG, "Plugin is not enabled, aborting load: " + componentName);
            return null;
        }
        String packageName = componentName.getPackageName();
        try {
            if (this.mPm.checkPermission(PLUGIN_PERMISSION, packageName) != 0) {
                Log.d(TAG, "Plugin doesn't have permission: " + packageName);
                return null;
            }
            ApplicationInfo applicationInfoAsUser = this.mAllowMultipleUsers ? this.mPm.getApplicationInfoAsUser(packageName, 0, ActivityManager.getCurrentUser()) : this.mPm.getApplicationInfo(packageName, 0);
            Log.d(TAG, "createPlugin: " + componentName);
            try {
                return this.mPluginInstanceFactory.create(this.mContext, applicationInfoAsUser, componentName, this.mPluginClass, this.mListener, this.mDisplayId);
            } catch (VersionInfo.InvalidVersionException e3) {
                reportInvalidVersion(componentName, componentName.getClassName(), e3);
                return null;
            }
        } catch (Throwable th2) {
            Log.w(TAG, "Couldn't load plugin: " + componentName, th2);
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: onPluginConnected, reason: merged with bridge method [inline-methods] */
    public void lambda$handleQueryPlugins$6(PluginInstance<T> pluginInstance) {
        Log.d(TAG, "onPluginConnected");
        long jCurrentTimeMillis = System.currentTimeMillis();
        PluginPrefs.setHasPlugins(this.mContext);
        pluginInstance.onCreate();
        Log.d(TAG, "onPluginConnected component=" + pluginInstance.getComponentName() + " elapsed=" + (System.currentTimeMillis() - jCurrentTimeMillis) + "ms");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: onPluginDisconnected, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public void lambda$removePkg$5(PluginInstance<T> pluginInstance) {
        Log.d(TAG, "onPluginDisconnected");
        pluginInstance.onDestroy();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: queryAll, reason: merged with bridge method [inline-methods] */
    public void lambda$loadAll$0() {
        Log.d(TAG, "queryAll " + this.mAction);
        int i6 = 1;
        for (int size = this.mPluginInstances.size() - 1; size >= 0; size--) {
            this.mMainExecutor.execute(new a(this, this.mPluginInstances.get(size), i6));
        }
        this.mPluginInstances.clear();
        handleQueryPlugins(null);
    }

    private void queryPkg(String str) {
        StringBuilder sbT = e.t("queryPkg ", str, " ");
        sbT.append(this.mAction);
        Log.d(TAG, sbT.toString());
        if (this.mAllowMultiple || this.mPluginInstances.size() == 0) {
            handleQueryPlugins(str);
            return;
        }
        Log.d(TAG, "Too many of " + this.mAction);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: removePkg, reason: merged with bridge method [inline-methods] */
    public void lambda$onPackageRemoved$2(String str) {
        for (int size = this.mPluginInstances.size() - 1; size >= 0; size--) {
            PluginInstance<T> pluginInstance = this.mPluginInstances.get(size);
            if (pluginInstance.getPackage().equals(str)) {
                this.mMainExecutor.execute(new a(this, pluginInstance, 2));
                this.mPluginInstances.remove(size);
            }
        }
    }

    private void reportInvalidVersion(ComponentName componentName, String str, VersionInfo.InvalidVersionException invalidVersionException) {
        Notification.Builder color = new Notification.Builder(this.mContext, "ALR").setStyle(new Notification.BigTextStyle()).setSmallIcon(Resources.getSystem().getIdentifier("stat_sys_warning", "drawable", "android")).setWhen(0L).setShowWhen(false).setVisibility(1).setColor(this.mContext.getColor(Resources.getSystem().getIdentifier("system_notification_accent_color", ParserConstants.ATTR_COLOR, "android")));
        try {
            str = this.mPm.getServiceInfo(componentName, 0).loadLabel(this.mPm).toString();
        } catch (PackageManager.NameNotFoundException unused) {
        }
        if (invalidVersionException.isTooNew()) {
            Notification.Builder contentTitle = color.setContentTitle("Plugin \"" + str + "\" is too new");
            StringBuilder sb2 = new StringBuilder("Check to see if an OTA is available.\n");
            sb2.append(invalidVersionException.getMessage());
            contentTitle.setContentText(sb2.toString());
        } else {
            Notification.Builder contentTitle2 = color.setContentTitle("Plugin \"" + str + "\" is too old");
            StringBuilder sb3 = new StringBuilder("Contact plugin developer to get an updated version.\n");
            sb3.append(invalidVersionException.getMessage());
            contentTitle2.setContentText(sb3.toString());
        }
        color.addAction(new Notification.Action.Builder((Icon) null, "Disable plugin", PendingIntent.getBroadcast(this.mContext, 0, new Intent("com.android.systemui.action.DISABLE_PLUGIN").setData(Uri.parse("package://" + componentName.flattenToString())), 67108864)).build());
        this.mNotificationManager.notify(6, color.build());
        Log.w(TAG, "Error loading plugin; " + invalidVersionException.getMessage());
    }

    public boolean checkAndDisable(String str) {
        boolean zDisable = false;
        for (PluginInstance<T> pluginInstance : new ArrayList(this.mPluginInstances)) {
            if (str.startsWith(pluginInstance.getPackage())) {
                zDisable |= disable(pluginInstance, 3);
            }
        }
        return zDisable;
    }

    public <C> boolean dependsOn(Plugin plugin, Class<C> cls) {
        for (PluginInstance pluginInstance : new ArrayList(this.mPluginInstances)) {
            if (pluginInstance.containsPluginClass(plugin.getClass())) {
                return pluginInstance.getVersionInfo() != null && pluginInstance.getVersionInfo().hasClass(cls);
            }
        }
        return false;
    }

    public void destroy() {
        Log.d(TAG, "stopListening");
        Iterator it = new ArrayList(this.mPluginInstances).iterator();
        while (it.hasNext()) {
            this.mMainExecutor.execute(new a(this, (PluginInstance) it.next(), 0));
        }
    }

    public boolean disableAll() {
        ArrayList arrayList = new ArrayList(this.mPluginInstances);
        boolean zDisable = false;
        for (int i6 = 0; i6 < arrayList.size(); i6++) {
            zDisable |= disable((PluginInstance) arrayList.get(i6), 4);
        }
        return zDisable;
    }

    public boolean isAllowMultipleUsers() {
        return this.mAllowMultipleUsers;
    }

    public boolean isPluginPrivileged(ComponentName componentName) {
        for (String str : this.mPrivilegedPlugins) {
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

    public void loadAll() {
        Log.d(TAG, "startListening");
        this.mBgExecutor.execute(new androidx.activity.b(8, this));
    }

    public void onPackageRemoved(String str) {
        this.mBgExecutor.execute(new b(this, str, 1));
    }

    public void reloadPackage(String str) {
        this.mBgExecutor.execute(new b(this, str, 0));
    }

    public String toString() {
        return String.format("%s@%s (action=%s)", getClass().getSimpleName(), Integer.valueOf(hashCode()), this.mAction);
    }

    private PluginActionManager(Context context, PackageManager packageManager, String str, PluginListener<T> pluginListener, Class<T> cls, boolean z2, Executor executor, Executor executor2, boolean z3, NotificationManager notificationManager, PluginEnabler pluginEnabler, List<String> list, PluginInstance.Factory factory, boolean z9, int i6) {
        ArraySet<String> arraySet = new ArraySet<>();
        this.mPrivilegedPlugins = arraySet;
        this.mPluginInstances = new ArrayList<>();
        this.mPluginClass = cls;
        this.mMainExecutor = executor;
        this.mBgExecutor = executor2;
        this.mContext = context;
        this.mPm = packageManager;
        this.mAction = str;
        this.mListener = pluginListener;
        this.mAllowMultiple = z2;
        this.mNotificationManager = notificationManager;
        this.mPluginEnabler = pluginEnabler;
        this.mPluginInstanceFactory = factory;
        arraySet.addAll(list);
        this.mIsDebuggable = z3;
        this.mAllowMultipleUsers = z9;
        this.mDisplayId = i6;
    }
}
