package com.android.systemui.shared.system;

import android.app.AppGlobals;
import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.IPackageManager;
import android.content.pm.ResolveInfo;
import android.os.RemoteException;
import android.os.UserHandle;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class PackageManagerWrapper {
    public static final String ACTION_PREFERRED_ACTIVITY_CHANGED = "android.intent.action.ACTION_PREFERRED_ACTIVITY_CHANGED";
    private static final PackageManagerWrapper sInstance = new PackageManagerWrapper();
    private static final IPackageManager mIPackageManager = AppGlobals.getPackageManager();

    private PackageManagerWrapper() {
    }

    public static PackageManagerWrapper getInstance() {
        return sInstance;
    }

    public ActivityInfo getActivityInfo(ComponentName componentName, int i6) {
        try {
            return mIPackageManager.getActivityInfo(componentName, 128L, i6);
        } catch (RemoteException e3) {
            e3.printStackTrace();
            return null;
        }
    }

    public ComponentName getHomeActivities(List<ResolveInfo> list) {
        try {
            return mIPackageManager.getHomeActivities(list);
        } catch (RemoteException e3) {
            e3.printStackTrace();
            return null;
        }
    }

    public boolean isLockTaskLaunchModeNever(ComponentName componentName, int i6) {
        ActivityInfo activityInfo;
        return (componentName == null || (activityInfo = getActivityInfo(componentName, i6)) == null || activityInfo.lockTaskLaunchMode != 1) ? false : true;
    }

    public ResolveInfo resolveActivity(Intent intent, int i6) {
        try {
            return mIPackageManager.resolveIntent(intent, intent.resolveTypeIfNeeded(AppGlobals.getInitialApplication().getContentResolver()), i6, UserHandle.getCallingUserId());
        } catch (RemoteException e3) {
            e3.printStackTrace();
            return null;
        }
    }
}
