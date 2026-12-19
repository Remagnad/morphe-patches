package com.android.systemui.shared.system;

import android.app.ActivityManager;
import com.honeyspace.common.constants.ParserConstants;
import gi.k;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class ActivityManagerKt {
    public static final ActivityManagerKt INSTANCE = new ActivityManagerKt();

    private ActivityManagerKt() {
    }

    public final boolean isInForeground(ActivityManager activityManager, String str) {
        k.m(activityManager, "<this>");
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        List<ActivityManager.RunningTaskInfo> runningTasks = activityManager.getRunningTasks(1);
        k.l(runningTasks, "getRunningTasks(1)");
        return (runningTasks.isEmpty() ^ true) && k.d(str, runningTasks.get(0).topActivity.getPackageName());
    }
}
