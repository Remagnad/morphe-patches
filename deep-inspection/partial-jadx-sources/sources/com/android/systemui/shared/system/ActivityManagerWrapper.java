package com.android.systemui.shared.system;

import android.app.Activity;
import android.app.ActivityClient;
import android.app.ActivityManager;
import android.app.ActivityOptions;
import android.app.ActivityTaskManager;
import android.app.AppGlobals;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.pm.UserInfo;
import android.content.res.Configuration;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.RemoteCallback;
import android.os.RemoteException;
import android.os.ServiceManager;
import android.os.SystemClock;
import android.os.UserHandle;
import android.provider.Settings;
import android.util.Log;
import android.view.IRecentsAnimationController;
import android.view.IRecentsAnimationRunner;
import android.view.RemoteAnimationTarget;
import android.window.TaskSnapshot;
import com.android.internal.app.IVoiceInteractionManagerService;
import com.android.systemui.shared.launcher.RemoteCallbackCompat;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.recents.model.ThumbnailData;
import java.util.List;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes.dex */
public class ActivityManagerWrapper {
    public static final String CLOSE_SYSTEM_WINDOWS_REASON_HOME_KEY = "homekey";
    public static final String CLOSE_SYSTEM_WINDOWS_REASON_RECENTS = "recentapps";
    private static final String INVOCATION_TIME_MS_KEY = "invocation_time_ms";
    private static final int NUM_RECENT_ACTIVITIES_REQUEST = 3;
    private static final String TAG = "ActivityManagerWrapper";
    private static final ActivityManagerWrapper sInstance = new ActivityManagerWrapper();
    private final ActivityTaskManager mAtm = ActivityTaskManager.getInstance();

    private ActivityManagerWrapper() {
    }

    private String getBadgedLabel(String str, int i6, PackageManager packageManager) {
        return i6 != UserHandle.myUserId() ? packageManager.getUserBadgedLabel(str, new UserHandle(i6)).toString() : str;
    }

    public static ActivityManagerWrapper getInstance() {
        return sInstance;
    }

    public static boolean isHomeTask(ActivityManager.RunningTaskInfo runningTaskInfo) {
        return runningTaskInfo.configuration.windowConfiguration.getActivityType() == 2;
    }

    public void cancelRecentsAnimation(boolean z2) {
        try {
            ActivityTaskManager.getService().cancelRecentsAnimation(z2);
        } catch (RemoteException e3) {
            Log.e(TAG, "Failed to cancel recents animation", e3);
        }
    }

    public boolean clearLongLiveTask(int i6) {
        try {
            return ActivityManager.getService().clearLongLiveTask(i6);
        } catch (RemoteException e3) {
            Log.w(TAG, e3.toString());
            return false;
        }
    }

    public void closeSystemWindows(String str) {
        try {
            ActivityManager.getService().closeSystemDialogs(str);
        } catch (RemoteException e3) {
            Log.w(TAG, "Failed to close system windows", e3);
        }
    }

    public boolean deviceSupportsMultiWindow(Context context) {
        return ActivityTaskManager.deviceSupportsMultiWindow(context);
    }

    public int getActivityTypeFromTaskInfo(ActivityManager.RunningTaskInfo runningTaskInfo) {
        return runningTaskInfo.getActivityType();
    }

    public boolean getAutoRemoveRecents(int i6) {
        try {
            return ActivityManager.getService().getAutoRemoveRecents(i6);
        } catch (RemoteException | NoSuchMethodError e3) {
            Log.w(TAG, e3.toString());
            return false;
        }
    }

    public String getBadgedActivityLabel(Context context, ActivityInfo activityInfo, int i6) {
        PackageManager packageManager = context.getPackageManager();
        return getBadgedLabel(activityInfo.loadLabel(packageManager).toString(), i6, packageManager);
    }

    public int getCurrentUserId() {
        try {
            UserInfo currentUser = ActivityManager.getService().getCurrentUser();
            if (currentUser != null) {
                return currentUser.id;
            }
            return 0;
        } catch (RemoteException e3) {
            throw e3.rethrowFromSystemServer();
        }
    }

    public int getDisplayIdFromTaskInfo(ActivityManager.RunningTaskInfo runningTaskInfo) {
        return runningTaskInfo.displayId;
    }

    public Configuration getGlobalConfiguration() {
        try {
            return ActivityManager.getService().getGlobalConfiguration();
        } catch (RemoteException | NoSuchMethodError e3) {
            Log.w(TAG, e3.toString());
            return new Configuration();
        }
    }

    public List<String> getLongLiveProcesses() {
        try {
            return ActivityManager.getService().getLongLiveProcesses();
        } catch (RemoteException e3) {
            Log.w(TAG, e3.toString());
            return null;
        }
    }

    public List<String> getLongLiveProcessesForUser(int i6) {
        try {
            return ActivityManager.getService().getLongLiveProcessesForUser(i6);
        } catch (RemoteException e3) {
            Log.w(TAG, e3.toString());
            return null;
        }
    }

    public List getLongLiveTaskIdsForUser(int i6) {
        try {
            return ActivityManager.getService().getLongLiveTaskIdsForUser(i6);
        } catch (RemoteException | NoSuchMethodError e3) {
            Log.w(TAG, e3.toString());
            return null;
        }
    }

    public int getMaxLongLiveApps() {
        try {
            return ActivityManager.getService().getMaxLongLiveApps();
        } catch (RemoteException e3) {
            Log.w(TAG, e3.toString());
            return 0;
        }
    }

    public List<ActivityManager.RecentTaskInfo> getRecentTasks(int i6, int i10) {
        return this.mAtm.getRecentTasks(i6, 2, i10);
    }

    public ActivityManager.RunningTaskInfo getRunningTask() {
        return getRunningTask(false);
    }

    public ActivityManager.RunningTaskInfo[] getRunningTasks(int i6, boolean z2, int i10) {
        List tasks = this.mAtm.getTasks(i6, z2, false, i10);
        return (ActivityManager.RunningTaskInfo[]) tasks.toArray(new ActivityManager.RunningTaskInfo[tasks.size()]);
    }

    public ThumbnailData getTaskThumbnail(int i6, boolean z2) {
        TaskSnapshot taskSnapshot;
        try {
            taskSnapshot = ActivityTaskManager.getService().getTaskSnapshot(i6, z2, true);
        } catch (RemoteException e3) {
            Log.w(TAG, "Failed to retrieve task snapshot", e3);
            taskSnapshot = null;
        }
        return taskSnapshot != null ? new ThumbnailData(taskSnapshot) : new ThumbnailData();
    }

    public int getUserIdFromTaskInfo(ActivityManager.RunningTaskInfo runningTaskInfo) {
        return runningTaskInfo.userId;
    }

    public void invalidateHomeTaskSnapshot(Activity activity) {
        try {
            ActivityClient.getInstance().invalidateHomeTaskSnapshot(activity == null ? null : activity.getActivityToken());
        } catch (Throwable th2) {
            Log.w(TAG, "Failed to invalidate home snapshot", th2);
        }
    }

    public boolean isLockTaskKioskModeActive() {
        try {
            return ActivityTaskManager.getService().getLockTaskModeState() == 1;
        } catch (RemoteException unused) {
            return false;
        }
    }

    public boolean isLockToAppActive() {
        try {
            return ActivityTaskManager.getService().getLockTaskModeState() != 0;
        } catch (RemoteException unused) {
            return false;
        }
    }

    public boolean isScreenPinningEnabled() {
        return Settings.System.getInt(AppGlobals.getInitialApplication().getContentResolver(), "lock_to_app_enabled", 0) != 0;
    }

    public boolean pipIsActive() {
        try {
            return ActivityTaskManager.getService().getRootTaskInfo(2, 0) != null;
        } catch (RemoteException unused) {
            return false;
        }
    }

    public void registerDedicatedCallback(RemoteCallbackCompat remoteCallbackCompat, int i6) {
        RemoteCallback remoteCallbackMakeRemoteCallback;
        if (remoteCallbackCompat != null) {
            try {
                remoteCallbackMakeRemoteCallback = remoteCallbackCompat.makeRemoteCallback();
            } catch (RemoteException | NoSuchMethodError e3) {
                Log.w(TAG, e3.toString());
                return;
            }
        } else {
            remoteCallbackMakeRemoteCallback = null;
        }
        ActivityManager.getService().registerDedicatedCallback(remoteCallbackMakeRemoteCallback, i6);
    }

    public void registerTaskStackListener(TaskStackChangeListener taskStackChangeListener) {
        TaskStackChangeListeners.getInstance().registerTaskStackListener(taskStackChangeListener);
    }

    public void removeAllRecentTasks() {
        try {
            ActivityTaskManager.getService().removeAllVisibleRecentTasks();
        } catch (RemoteException e3) {
            Log.w(TAG, "Failed to remove all tasks", e3);
        }
    }

    public void removeTask(int i6) {
        try {
            ActivityTaskManager.getService().removeTask(i6);
        } catch (RemoteException e3) {
            Log.w(TAG, "Failed to remove task=" + i6, e3);
        }
    }

    public boolean setLongLiveTask(int i6) {
        try {
            return ActivityManager.getService().setLongLiveTask(i6);
        } catch (RemoteException e3) {
            Log.w(TAG, e3.toString());
            return false;
        }
    }

    public boolean showVoiceSession(IBinder iBinder, Bundle bundle, int i6, String str) {
        IVoiceInteractionManagerService iVoiceInteractionManagerServiceAsInterface = IVoiceInteractionManagerService.Stub.asInterface(ServiceManager.getService("voiceinteraction"));
        if (iVoiceInteractionManagerServiceAsInterface == null) {
            return false;
        }
        bundle.putLong(INVOCATION_TIME_MS_KEY, SystemClock.elapsedRealtime());
        try {
            return iVoiceInteractionManagerServiceAsInterface.showSessionFromSession(iBinder, bundle, i6, str);
        } catch (RemoteException unused) {
            return false;
        }
    }

    public boolean startActivityFromRecents(Task.TaskKey taskKey, ActivityOptions activityOptions) {
        return startActivityFromRecents(taskKey.f4893id, activityOptions);
    }

    public void startRecentsActivity(Intent intent, long j10, RecentsAnimationListener recentsAnimationListener, final Consumer<Boolean> consumer, Handler handler) {
        final boolean zStartRecentsActivity = startRecentsActivity(intent, j10, recentsAnimationListener);
        if (consumer != null) {
            handler.post(new Runnable() { // from class: com.android.systemui.shared.system.ActivityManagerWrapper.1
                @Override // java.lang.Runnable
                public void run() {
                    consumer.accept(Boolean.valueOf(zStartRecentsActivity));
                }
            });
        }
    }

    public boolean supportsFreeformMultiWindow(Context context) {
        boolean z2 = Settings.Global.getInt(context.getContentResolver(), "enable_freeform_support", 0) != 0;
        if (ActivityTaskManager.supportsMultiWindow(context)) {
            return context.getPackageManager().hasSystemFeature("android.software.freeform_window_management") || z2;
        }
        return false;
    }

    public boolean supportsMultiWindow(Context context) {
        return ActivityTaskManager.supportsMultiWindow(context);
    }

    public void unregisterTaskStackListener(TaskStackChangeListener taskStackChangeListener) {
        TaskStackChangeListeners.getInstance().unregisterTaskStackListener(taskStackChangeListener);
    }

    public ActivityManager.RunningTaskInfo getRunningTask(boolean z2) {
        List tasks = this.mAtm.getTasks(1, z2);
        if (tasks.isEmpty()) {
            return null;
        }
        return (ActivityManager.RunningTaskInfo) tasks.get(0);
    }

    public boolean startActivityFromRecents(int i6, ActivityOptions activityOptions) {
        if (activityOptions == null) {
            activityOptions = ActivityOptions.makeBasic();
            activityOptions.setLaunchDisplayId(0);
        } else if (activityOptions.getLaunchDisplayId() == -1) {
            activityOptions.setLaunchDisplayId(0);
        }
        try {
            return ActivityManager.isStartResultSuccessful(ActivityTaskManager.getService().startActivityFromRecents(i6, activityOptions.toBundle()));
        } catch (Exception unused) {
            return false;
        }
    }

    public boolean startRecentsActivity(Intent intent, long j10, final RecentsAnimationListener recentsAnimationListener) {
        IRecentsAnimationRunner iRecentsAnimationRunner;
        if (recentsAnimationListener != null) {
            try {
                iRecentsAnimationRunner = new IRecentsAnimationRunner.Stub() { // from class: com.android.systemui.shared.system.ActivityManagerWrapper.2
                    public void onAnimationCanceled(int[] iArr, TaskSnapshot[] taskSnapshotArr) {
                        recentsAnimationListener.onAnimationCanceled(ThumbnailData.wrap(iArr, taskSnapshotArr));
                    }

                    public void onAnimationStart(IRecentsAnimationController iRecentsAnimationController, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, Rect rect, Rect rect2) {
                        recentsAnimationListener.onAnimationStart(new RecentsAnimationControllerCompat(iRecentsAnimationController), remoteAnimationTargetArr, remoteAnimationTargetArr2, rect, rect2);
                    }

                    public void onTasksAppeared(RemoteAnimationTarget[] remoteAnimationTargetArr) {
                        recentsAnimationListener.onTasksAppeared(remoteAnimationTargetArr);
                    }
                };
            } catch (Exception unused) {
                return false;
            }
        } else {
            iRecentsAnimationRunner = null;
        }
        ActivityTaskManager.getService().startRecentsActivity(intent, j10, iRecentsAnimationRunner);
        return true;
    }

    public ActivityManager.RunningTaskInfo[] getRunningTasks(boolean z2) {
        return getRunningTasks(z2, -1);
    }

    public List<ActivityManager.RunningTaskInfo> getRunningTasks(int i6) {
        return this.mAtm.getTasks(i6, true);
    }

    public ActivityManager.RunningTaskInfo[] getRunningTasks(boolean z2, int i6) {
        List tasks = this.mAtm.getTasks(3, z2, false, i6);
        return (ActivityManager.RunningTaskInfo[]) tasks.toArray(new ActivityManager.RunningTaskInfo[tasks.size()]);
    }
}
