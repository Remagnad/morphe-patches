package com.honeyspace.common.utils;

import android.app.KeyguardManager;
import android.app.PendingIntent;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.Configuration;
import android.os.UserHandle;
import com.honeyspace.common.constants.ParserConstants;
import com.samsung.android.app.SemDualAppManager;
import gi.k;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class SemWrapper {
    public static final SemWrapper INSTANCE = new SemWrapper();

    private SemWrapper() {
    }

    public final boolean isDualAppId(int i6) {
        return SemDualAppManager.isDualAppId(i6);
    }

    public final boolean isInstalledAllowlistedPackage(String str) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        return SemDualAppManager.isInstalledWhitelistedPackage(str);
    }

    public final boolean isMainDisplay(Configuration configuration) {
        k.m(configuration, "configuration");
        return configuration.semDisplayDeviceType == 0;
    }

    public final boolean semIsKeyguardShowingAndNotOccluded(KeyguardManager keyguardManager) {
        k.m(keyguardManager, "keyguardManager");
        return keyguardManager.semIsKeyguardShowingAndNotOccluded();
    }

    public final UserHandle semOf(int i6) {
        UserHandle userHandleSemOf = UserHandle.semOf(i6);
        k.l(userHandleSemOf, "semOf(userId)");
        return userHandleSemOf;
    }

    public final List<ResolveInfo> semQueryIntentActivitiesAsUser(PackageManager packageManager, Intent intent, int i6, int i10) {
        k.m(packageManager, "packageManager");
        k.m(intent, "intent");
        List<ResolveInfo> listSemQueryIntentActivitiesAsUser = packageManager.semQueryIntentActivitiesAsUser(intent, i6, i10);
        k.l(listSemQueryIntentActivitiesAsUser, "packageManager.semQueryI…er(intent, flags, userId)");
        return listSemQueryIntentActivitiesAsUser;
    }

    public final void semSetLaunchOverTargetTask(Intent intent, int i6, boolean z2) {
        k.m(intent, "intent");
        intent.semSetLaunchOverTargetTask(i6, z2);
    }

    public final void semSetPendingIntentAfterUnlock(KeyguardManager keyguardManager, PendingIntent pendingIntent, Intent intent) {
        k.m(keyguardManager, "keyguardManager");
        k.m(pendingIntent, "pendingIntent");
        k.m(intent, "fillInIntent");
        keyguardManager.semSetPendingIntentAfterUnlock(pendingIntent, intent);
    }
}
