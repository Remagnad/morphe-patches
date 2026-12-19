package com.honeyspace.ui.common;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.LauncherActivityInfo;
import android.content.pm.LauncherApps;
import android.content.pm.PackageInstaller;
import android.content.pm.PackageManager;
import android.graphics.Bitmap;
import android.os.Build;
import android.os.Process;
import android.os.UserHandle;
import android.text.TextUtils;
import android.util.SparseArray;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.ComponentConstants;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.entity.PackageKey;
import com.honeyspace.transition.data.AppTransitionParams;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.jvm.internal.j;
import kotlin.jvm.internal.k;
import mm.n;
import u4.o0;

/* JADX INFO: loaded from: classes2.dex */
@Singleton
public final class InstallSessionHelper implements LogTag {
    private final Context context;

    @Inject
    public HoneySystemSource honeySystemSource;
    private final PackageInstaller installer;
    private final SparseArray<PackageInstaller.SessionInfo> sessionInfoMap;
    private final HashMap<String, Boolean> sessionVerifiedMap;
    private final String tag;

    public interface InstallSessionHelperEntryPoint {
        InstallSessionHelper getInstallSessionHelper();
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.InstallSessionHelper$getInstallerPackage$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements um.c {
        final /* synthetic */ String $packageName;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(String str) {
            super(1);
            this.$packageName = str;
        }

        @Override // um.c
        public final Boolean invoke(PackageInstaller.SessionInfo sessionInfo) {
            gi.k.m(sessionInfo, "info");
            return Boolean.valueOf(gi.k.d(this.$packageName, sessionInfo.appPackageName));
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.InstallSessionHelper$getInstallerUid$1, reason: invalid class name and case insensitive filesystem */
    public static final class C02461 extends k implements um.c {
        final /* synthetic */ String $packageName;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02461(String str) {
            super(1);
            this.$packageName = str;
        }

        @Override // um.c
        public final Boolean invoke(PackageInstaller.SessionInfo sessionInfo) {
            gi.k.m(sessionInfo, "info");
            return Boolean.valueOf(gi.k.d(this.$packageName, sessionInfo.appPackageName));
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.InstallSessionHelper$updateSessionCache$1, reason: invalid class name and case insensitive filesystem */
    public /* synthetic */ class C02471 extends j implements um.e {
        public C02471(Object obj) {
            super(2, obj, InstallSessionHelper.class, "addSessionInfoToCache", "addSessionInfoToCache(Lcom/honeyspace/sdk/source/entity/PackageKey;Landroid/content/pm/PackageInstaller$SessionInfo;)V");
        }

        @Override // um.e
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            invoke((PackageKey) obj, (PackageInstaller.SessionInfo) obj2);
            return n.f17980a;
        }

        public final void invoke(PackageKey packageKey, PackageInstaller.SessionInfo sessionInfo) {
            gi.k.m(packageKey, "p0");
            gi.k.m(sessionInfo, "p1");
            ((InstallSessionHelper) this.receiver).addSessionInfoToCache(packageKey, sessionInfo);
        }
    }

    @Inject
    public InstallSessionHelper(@ApplicationContext Context context) {
        gi.k.m(context, "context");
        this.context = context;
        this.tag = "InstallSessionHelper";
        this.sessionInfoMap = new SparseArray<>();
        this.sessionVerifiedMap = new HashMap<>();
        PackageInstaller packageInstaller = context.getPackageManager().getPackageInstaller();
        gi.k.l(packageInstaller, "context.packageManager.packageInstaller");
        this.installer = packageInstaller;
    }

    private final PackageInstaller.SessionInfo getActiveSessionInfo(UserHandle userHandle, String str) {
        Object next;
        Iterator<T> it = getAllVerifiedSessions().iterator();
        while (it.hasNext()) {
            next = it.next();
            PackageInstaller.SessionInfo sessionInfo = (PackageInstaller.SessionInfo) next;
            if (gi.k.d(sessionInfo.appPackageName, str) && gi.k.d(userHandle, sessionInfo.getUser())) {
                return (PackageInstaller.SessionInfo) next;
            }
        }
        next = null;
        return (PackageInstaller.SessionInfo) next;
    }

    private final List<PackageInstaller.SessionInfo> getAllVerifiedSessions() {
        ArrayList arrayList = new ArrayList(((LauncherApps) this.context.getSystemService(LauncherApps.class)).getAllPackageInstallerSessions());
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            if (verify((PackageInstaller.SessionInfo) it.next()) == null) {
                it.remove();
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean getInstallerPackage$lambda$5(um.c cVar, Object obj) {
        gi.k.m(cVar, "$tmp0");
        return ((Boolean) cVar.invoke(obj)).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean getInstallerUid$lambda$6(um.c cVar, Object obj) {
        gi.k.m(cVar, "$tmp0");
        return ((Boolean) cVar.invoke(obj)).booleanValue();
    }

    private final String getSmartSwitchPackageName() {
        return ComponentConstants.INSTANCE.getComponent(ComponentConstants.SMART_SWITCH);
    }

    private final boolean isActivityExist(Context context, String str) {
        List<LauncherActivityInfo> activityList = ((LauncherApps) context.getSystemService(LauncherApps.class)).getActivityList(str, Process.myUserHandle());
        if (activityList != null && !activityList.isEmpty()) {
            return true;
        }
        LogTagBuildersKt.info(this, "no activity found : " + str);
        return false;
    }

    private final boolean isPackageExist(Context context, String str) {
        try {
            context.getPackageManager().getPackageInfo(str, 0);
            return true;
        } catch (PackageManager.NameNotFoundException unused) {
            LogTagBuildersKt.info(this, str + " is not installed");
            return false;
        } catch (RuntimeException unused2) {
            LogTagBuildersKt.info(this, str + " is not installed");
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void updateSessionCache$lambda$0(um.e eVar, Object obj, Object obj2) {
        gi.k.m(eVar, "$tmp0");
        eVar.invoke(obj, obj2);
    }

    private final PackageInstaller.SessionInfo verify(PackageInstaller.SessionInfo sessionInfo) {
        Integer installerUid;
        String smartSwitchPackageName = sessionInfo.installerPackageName;
        if (Build.VERSION.SDK_INT >= 34 && (installerUid = getInstallerUid(sessionInfo.appPackageName)) != null) {
            String nameForUid = this.context.getPackageManager().getNameForUid(installerUid.intValue());
            LogTagBuildersKt.info(this, "install session made by " + nameForUid);
            if (smartSwitchPackageName == null && gi.k.d(nameForUid, getSmartSwitchPackageName())) {
                smartSwitchPackageName = getSmartSwitchPackageName();
            }
        }
        if (smartSwitchPackageName == null || TextUtils.isEmpty(sessionInfo.appPackageName)) {
            LogTagBuildersKt.info(this, "verify - " + sessionInfo.installerPackageName + ", " + sessionInfo.appPackageName);
            return null;
        }
        synchronized (this.sessionVerifiedMap) {
            if (!this.sessionVerifiedMap.containsKey(smartSwitchPackageName)) {
                UserHandle user = sessionInfo.getUser();
                gi.k.l(user, "sessionInfo.user");
                boolean z2 = true;
                if (getApplicationInfo(smartSwitchPackageName, user, 1) == null) {
                    z2 = false;
                }
                this.sessionVerifiedMap.put(smartSwitchPackageName, Boolean.valueOf(z2));
            }
        }
        if (gi.k.d(this.sessionVerifiedMap.get(smartSwitchPackageName), Boolean.TRUE)) {
            return sessionInfo;
        }
        return null;
    }

    public final void addSessionInfoToCache(PackageKey packageKey, PackageInstaller.SessionInfo sessionInfo) {
        gi.k.m(packageKey, "key");
        gi.k.m(sessionInfo, "info");
        String str = sessionInfo.appPackageName;
        if (str == null) {
            return;
        }
        if (this.sessionInfoMap.indexOfKey(sessionInfo.sessionId) >= 0) {
            LogTagBuildersKt.warn(this, "addSessionInfoToCache() SessionInfoMap contain ".concat(str));
            return;
        }
        if (isPackageExist(this.context, str) && isActivityExist(this.context, str)) {
            LogTagBuildersKt.warn(this, str.concat(" : Package and Activity Exist."));
            return;
        }
        CharSequence charSequence = sessionInfo.appLabel;
        Bitmap appIcon = sessionInfo.getAppIcon();
        if (appIcon == null) {
            LogTagBuildersKt.warn(this, "addSessionInfoToCache() icon is null - getDefaultIcon");
            appIcon = getHoneySystemSource().getIconSource().getDefaultIcon();
        }
        this.sessionInfoMap.put(sessionInfo.sessionId, sessionInfo);
        StringBuilder sbU = android.support.v4.media.e.u("addSessionInfoToCache() put in SessionInfoMap, packageName : ", str, ", SessionId : ", sessionInfo.sessionId, " add PAI info to Cache, title : ");
        sbU.append((Object) charSequence);
        sbU.append(", icon : ");
        sbU.append(appIcon);
        LogTagBuildersKt.warn(this, sbU.toString());
    }

    public final HashMap<PackageKey, PackageInstaller.SessionInfo> getActiveSessions() {
        HashMap<PackageKey, PackageInstaller.SessionInfo> map = new HashMap<>();
        for (PackageInstaller.SessionInfo sessionInfo : getAllVerifiedSessions()) {
            String str = sessionInfo.appPackageName;
            if (str == null) {
                return map;
            }
            UserHandle user = sessionInfo.getUser();
            gi.k.l(user, "info.user");
            map.put(new PackageKey(str, user), sessionInfo);
        }
        LogTagBuildersKt.info(this, "getActiveSessions : " + map);
        return map;
    }

    public final ApplicationInfo getApplicationInfo(String str, UserHandle userHandle, int i6) {
        gi.k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        gi.k.m(userHandle, "user");
        try {
            ApplicationInfo applicationInfo = ((LauncherApps) this.context.getSystemService(LauncherApps.class)).getApplicationInfo(str, i6, userHandle);
            gi.k.l(applicationInfo, "context.getSystemService…packageName, flags, user)");
            if ((applicationInfo.flags & AppTransitionParams.TransitionParams.FLAG_GESTURE) == 0 || !applicationInfo.enabled) {
                return null;
            }
            return applicationInfo;
        } catch (PackageManager.NameNotFoundException unused) {
            return null;
        }
    }

    public final HoneySystemSource getHoneySystemSource() {
        HoneySystemSource honeySystemSource = this.honeySystemSource;
        if (honeySystemSource != null) {
            return honeySystemSource;
        }
        gi.k.Z("honeySystemSource");
        throw null;
    }

    public final String getInstallerPackage(String str) {
        if (str == null) {
            LogTagBuildersKt.warn(this, "getInstallerPackage, packageName is null.");
            return null;
        }
        PackageInstaller.SessionInfo sessionInfoOrElse = this.installer.getAllSessions().stream().filter(new o0(22, new AnonymousClass1(str))).findFirst().orElse(null);
        if (sessionInfoOrElse != null) {
            return sessionInfoOrElse.installerPackageName;
        }
        return null;
    }

    public final Integer getInstallerUid(String str) {
        if (str == null) {
            LogTagBuildersKt.warn(this, "getInstallerUid, packageName is null.");
            return null;
        }
        PackageInstaller.SessionInfo sessionInfoOrElse = this.installer.getAllSessions().stream().filter(new o0(21, new C02461(str))).findFirst().orElse(null);
        if (sessionInfoOrElse != null) {
            return Integer.valueOf(sessionInfoOrElse.installerUid);
        }
        return null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final boolean isConnectedSession(String str, UserHandle userHandle) {
        gi.k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        gi.k.m(userHandle, "userHandle");
        return getActiveSessionInfo(userHandle, str) != null;
    }

    public final void setHoneySystemSource(HoneySystemSource honeySystemSource) {
        gi.k.m(honeySystemSource, "<set-?>");
        this.honeySystemSource = honeySystemSource;
    }

    public final void updateSessionCache() {
        getActiveSessions().forEach(new f(new C02471(this), 0));
    }
}
