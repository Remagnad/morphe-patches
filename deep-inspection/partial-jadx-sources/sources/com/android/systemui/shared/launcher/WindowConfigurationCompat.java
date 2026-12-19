package com.android.systemui.shared.launcher;

import android.app.ActivityManager;
import android.content.res.Configuration;
import android.graphics.Rect;
import android.view.RemoteAnimationTarget;
import com.android.systemui.shared.system.RemoteAnimationTargetCompat;

/* JADX INFO: loaded from: classes.dex */
public class WindowConfigurationCompat {
    public static final int ACTIVITY_TYPE_ASSISTANT = 4;
    public static final int ACTIVITY_TYPE_HOME = 2;
    public static final int ACTIVITY_TYPE_RECENTS = 3;

    public static int getActivityType(ActivityManager.RunningTaskInfo runningTaskInfo) {
        return runningTaskInfo.configuration.windowConfiguration.getActivityType();
    }

    public static Rect getMaxBounds(RemoteAnimationTargetCompat remoteAnimationTargetCompat) {
        return new Rect();
    }

    public static int getRotation(Configuration configuration) {
        return configuration.windowConfiguration.getRotation();
    }

    public static int getActivityType(RemoteAnimationTarget remoteAnimationTarget) {
        return remoteAnimationTarget.windowConfiguration.getActivityType();
    }
}
