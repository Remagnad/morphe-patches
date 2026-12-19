package com.android.systemui.shared.launcher;

import android.app.ActivityOptions;
import android.content.Context;
import android.os.Handler;
import android.os.IBinder;
import android.view.RemoteAnimationAdapter;
import android.window.RemoteTransition;
import com.android.systemui.shared.system.RemoteAnimationRunnerCompat;

/* JADX INFO: loaded from: classes.dex */
public abstract class ActivityOptionsCompat {
    public static ActivityOptions makeBasic() {
        return ActivityOptions.makeBasic();
    }

    public static ActivityOptions makeCustomAnimation(Context context, int i6, int i10, final Runnable runnable, final Handler handler) {
        return ActivityOptions.makeCustomTaskAnimation(context, i6, i10, handler, new ActivityOptions.OnAnimationStartedListener() { // from class: com.android.systemui.shared.launcher.ActivityOptionsCompat.1
            public void onAnimationStarted(long j10) {
                Runnable runnable2 = runnable;
                if (runnable2 != null) {
                    handler.post(runnable2);
                }
            }
        }, null);
    }

    public static ActivityOptions makeFreeformOptions() {
        ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
        activityOptionsMakeBasic.setLaunchWindowingMode(5);
        return activityOptionsMakeBasic;
    }

    public static ActivityOptions makeFullScreenOptions() {
        ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
        activityOptionsMakeBasic.setForceLaunchWindowingMode(1);
        return activityOptionsMakeBasic;
    }

    public static ActivityOptions makeRemoteAnimation(RemoteAnimationAdapter remoteAnimationAdapter, RemoteTransition remoteTransition) {
        return ActivityOptions.makeRemoteAnimation(remoteAnimationAdapter, remoteTransition);
    }

    public static ActivityOptions makeSplitScreenOptions(boolean z2) {
        return ActivityOptions.makeBasic();
    }

    public static void setDisableStartingWindow(ActivityOptions activityOptions, boolean z2) {
        activityOptions.setDisableStartingWindow(z2);
    }

    public static ActivityOptions setFreezeRecentTasksList(ActivityOptions activityOptions) {
        activityOptions.setFreezeRecentTasksReordering();
        return activityOptions;
    }

    public static void setLaunchCookie(ActivityOptions activityOptions, IBinder iBinder) {
        activityOptions.setLaunchCookie(iBinder);
    }

    public static ActivityOptions setLauncherSourceInfo(ActivityOptions activityOptions, long j10) {
        activityOptions.setSourceInfo(1, j10);
        return activityOptions;
    }

    public static ActivityOptions setRecentSourceInfo(ActivityOptions activityOptions, long j10) {
        activityOptions.setSourceInfo(4, j10);
        return activityOptions;
    }

    public static void setSplashScreenStyle(ActivityOptions activityOptions, int i6) {
        activityOptions.setSplashScreenStyle(i6);
    }

    public static ActivityOptions setTransientLaunch(ActivityOptions activityOptions) {
        return activityOptions.setTransientLaunch();
    }

    public static ActivityOptions makeRemoteAnimation(RemoteAnimationAdapterCompat remoteAnimationAdapterCompat, RemoteTransition remoteTransition) {
        return ActivityOptions.makeRemoteAnimation(remoteAnimationAdapterCompat.getWrapped(), remoteTransition);
    }

    public static ActivityOptions makeRemoteAnimation(RemoteAnimationAdapterCompat remoteAnimationAdapterCompat, RemoteAnimationRunnerCompat remoteAnimationRunnerCompat, Context context) {
        return ActivityOptions.makeRemoteAnimation(remoteAnimationAdapterCompat.getWrapped(), new RemoteTransition(remoteAnimationRunnerCompat.toRemoteTransition(), ContextUtils.getIApplicationThread(context), (String) null));
    }
}
