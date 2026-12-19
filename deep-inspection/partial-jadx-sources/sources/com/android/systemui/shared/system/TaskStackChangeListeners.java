package com.android.systemui.shared.system;

import android.app.ActivityManager;
import android.app.ActivityTaskManager;
import android.app.TaskStackListener;
import android.content.ComponentName;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.Trace;
import android.util.Log;
import android.window.TaskSnapshot;
import com.android.internal.os.SomeArgs;
import com.android.systemui.shared.recents.model.ThumbnailData;
import com.samsung.android.view.SemWindowManager;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class TaskStackChangeListeners {
    private static final TaskStackChangeListeners INSTANCE = new TaskStackChangeListeners();
    private static final String TAG = "TaskStackChangeListeners";
    private final Impl mImpl;

    public class Impl extends TaskStackListener implements Handler.Callback {
        private static final int ON_ACTIVITY_DISMISSING_DOCKED_STACK = 7;
        private static final int ON_ACTIVITY_FORCED_RESIZABLE = 6;
        private static final int ON_ACTIVITY_LAUNCH_ON_SECONDARY_DISPLAY_FAILED = 11;
        private static final int ON_ACTIVITY_LAUNCH_ON_SECONDARY_DISPLAY_REROUTED = 16;
        private static final int ON_ACTIVITY_PINNED = 3;
        private static final int ON_ACTIVITY_REQUESTED_ORIENTATION_CHANGE = 15;
        private static final int ON_ACTIVITY_RESTART_ATTEMPT = 4;
        private static final int ON_ACTIVITY_ROTATION = 22;
        private static final int ON_ACTIVITY_UNPINNED = 10;
        private static final int ON_BACK_PRESSED_ON_TASK_ROOT = 17;
        private static final int ON_LOCK_TASK_MODE_CHANGED = 23;
        private static final int ON_OCCLUDE_CHANGE_NOTICE = 102;
        private static final int ON_TASK_CREATED = 12;
        private static final int ON_TASK_DESCRIPTION_CHANGED = 21;
        private static final int ON_TASK_DISPLAY_CHANGED = 18;
        private static final int ON_TASK_FOCUS_CHANGED = 100;
        private static final int ON_TASK_LIST_FROZEN_UNFROZEN = 20;
        private static final int ON_TASK_LIST_UPDATED = 19;
        private static final int ON_TASK_MOVED_TO_FRONT = 14;
        private static final int ON_TASK_PROFILE_LOCKED = 8;
        private static final int ON_TASK_REMOVED = 13;
        private static final int ON_TASK_SNAPSHOT_CHANGED = 2;
        private static final int ON_TASK_STACK_CHANGED = 1;
        private static final int ON_TASK_WINDOWING_MODE_CHANGED = 101;
        private final Handler mHandler;
        private boolean mRegistered;
        private final List<TaskStackChangeListener> mTaskStackListeners;
        private final List<TaskStackChangeListener> mTmpListeners;

        public /* synthetic */ Impl(TaskStackChangeListeners taskStackChangeListeners, Handler handler, int i6) {
            this(handler);
        }

        public void addListener(TaskStackChangeListener taskStackChangeListener) {
            synchronized (this.mTaskStackListeners) {
                this.mTaskStackListeners.add(taskStackChangeListener);
            }
            if (this.mRegistered) {
                return;
            }
            try {
                ActivityTaskManager.getService().registerTaskStackListener(this);
                this.mRegistered = true;
            } catch (Exception e3) {
                Log.w(TaskStackChangeListeners.TAG, "Failed to call registerTaskStackListener", e3);
            }
        }

        @Override // android.os.Handler.Callback
        public boolean handleMessage(Message message) {
            synchronized (this.mTaskStackListeners) {
                int i6 = message.what;
                if (i6 != 1) {
                    boolean zOnTaskSnapshotChanged = false;
                    if (i6 == 2) {
                        Trace.beginSection("onTaskSnapshotChanged");
                        TaskSnapshot taskSnapshot = (TaskSnapshot) message.obj;
                        ThumbnailData thumbnailData = new ThumbnailData(taskSnapshot);
                        for (int size = this.mTaskStackListeners.size() - 1; size >= 0; size--) {
                            zOnTaskSnapshotChanged |= this.mTaskStackListeners.get(size).onTaskSnapshotChanged(message.arg1, thumbnailData);
                        }
                        if (!zOnTaskSnapshotChanged) {
                            thumbnailData.recycleBitmap();
                            if (taskSnapshot.getHardwareBuffer() != null) {
                                taskSnapshot.getHardwareBuffer().close();
                            }
                        }
                        Trace.endSection();
                    } else if (i6 == 3) {
                        PinnedActivityInfo pinnedActivityInfo = (PinnedActivityInfo) message.obj;
                        for (int size2 = this.mTaskStackListeners.size() - 1; size2 >= 0; size2--) {
                            this.mTaskStackListeners.get(size2).onActivityPinned(pinnedActivityInfo.mPackageName, pinnedActivityInfo.mUserId, pinnedActivityInfo.mTaskId, pinnedActivityInfo.mStackId);
                        }
                    } else if (i6 == 4) {
                        SomeArgs someArgs = (SomeArgs) message.obj;
                        ActivityManager.RunningTaskInfo runningTaskInfo = (ActivityManager.RunningTaskInfo) someArgs.arg1;
                        boolean z2 = someArgs.argi1 != 0;
                        boolean z3 = someArgs.argi2 != 0;
                        zOnTaskSnapshotChanged = someArgs.argi3 != 0;
                        for (int size3 = this.mTaskStackListeners.size() - 1; size3 >= 0; size3--) {
                            this.mTaskStackListeners.get(size3).onActivityRestartAttempt(runningTaskInfo, z2, z3, zOnTaskSnapshotChanged);
                        }
                    } else if (i6 == 6) {
                        for (int size4 = this.mTaskStackListeners.size() - 1; size4 >= 0; size4--) {
                            this.mTaskStackListeners.get(size4).onActivityForcedResizable((String) message.obj, message.arg1, message.arg2);
                        }
                    } else if (i6 == 7) {
                        for (int size5 = this.mTaskStackListeners.size() - 1; size5 >= 0; size5--) {
                            this.mTaskStackListeners.get(size5).onActivityDismissingDockedStack();
                        }
                    } else if (i6 != 8) {
                        switch (i6) {
                            case 10:
                                for (int size6 = this.mTaskStackListeners.size() - 1; size6 >= 0; size6--) {
                                    this.mTaskStackListeners.get(size6).onActivityUnpinned();
                                }
                                break;
                            case 11:
                                ActivityManager.RunningTaskInfo runningTaskInfo2 = (ActivityManager.RunningTaskInfo) message.obj;
                                for (int size7 = this.mTaskStackListeners.size() - 1; size7 >= 0; size7--) {
                                    this.mTaskStackListeners.get(size7).onActivityLaunchOnSecondaryDisplayFailed(runningTaskInfo2);
                                }
                                break;
                            case 12:
                                for (int size8 = this.mTaskStackListeners.size() - 1; size8 >= 0; size8--) {
                                    this.mTaskStackListeners.get(size8).onTaskCreated(message.arg1, (ComponentName) message.obj);
                                }
                                break;
                            case 13:
                                for (int size9 = this.mTaskStackListeners.size() - 1; size9 >= 0; size9--) {
                                    this.mTaskStackListeners.get(size9).onTaskRemoved(message.arg1);
                                }
                                break;
                            case 14:
                                ActivityManager.RunningTaskInfo runningTaskInfo3 = (ActivityManager.RunningTaskInfo) message.obj;
                                for (int size10 = this.mTaskStackListeners.size() - 1; size10 >= 0; size10--) {
                                    this.mTaskStackListeners.get(size10).onTaskMovedToFront(runningTaskInfo3);
                                }
                                break;
                            case 15:
                                for (int size11 = this.mTaskStackListeners.size() - 1; size11 >= 0; size11--) {
                                    this.mTaskStackListeners.get(size11).onActivityRequestedOrientationChanged(message.arg1, message.arg2);
                                }
                                break;
                            case 16:
                                ActivityManager.RunningTaskInfo runningTaskInfo4 = (ActivityManager.RunningTaskInfo) message.obj;
                                for (int size12 = this.mTaskStackListeners.size() - 1; size12 >= 0; size12--) {
                                    this.mTaskStackListeners.get(size12).onActivityLaunchOnSecondaryDisplayRerouted(runningTaskInfo4);
                                }
                                break;
                            case 17:
                                for (int size13 = this.mTaskStackListeners.size() - 1; size13 >= 0; size13--) {
                                    this.mTaskStackListeners.get(size13).onBackPressedOnTaskRoot((ActivityManager.RunningTaskInfo) message.obj);
                                }
                                break;
                            case 18:
                                for (int size14 = this.mTaskStackListeners.size() - 1; size14 >= 0; size14--) {
                                    this.mTaskStackListeners.get(size14).onTaskDisplayChanged(message.arg1, message.arg2);
                                }
                                break;
                            case 19:
                                for (int size15 = this.mTaskStackListeners.size() - 1; size15 >= 0; size15--) {
                                    this.mTaskStackListeners.get(size15).onRecentTaskListUpdated();
                                }
                                break;
                            case 20:
                                for (int size16 = this.mTaskStackListeners.size() - 1; size16 >= 0; size16--) {
                                    this.mTaskStackListeners.get(size16).onRecentTaskListFrozenChanged(message.arg1 != 0);
                                }
                                break;
                            case 21:
                                ActivityManager.RunningTaskInfo runningTaskInfo5 = (ActivityManager.RunningTaskInfo) message.obj;
                                for (int size17 = this.mTaskStackListeners.size() - 1; size17 >= 0; size17--) {
                                    this.mTaskStackListeners.get(size17).onTaskDescriptionChanged(runningTaskInfo5);
                                }
                                break;
                            case 22:
                                for (int size18 = this.mTaskStackListeners.size() - 1; size18 >= 0; size18--) {
                                    this.mTaskStackListeners.get(size18).onActivityRotation(message.arg1);
                                }
                                break;
                            case 23:
                                for (int size19 = this.mTaskStackListeners.size() - 1; size19 >= 0; size19--) {
                                    this.mTaskStackListeners.get(size19).onLockTaskModeChanged(message.arg1);
                                }
                                break;
                            default:
                                switch (i6) {
                                    case 100:
                                        for (int size20 = this.mTaskStackListeners.size() - 1; size20 >= 0; size20--) {
                                            this.mTaskStackListeners.get(size20).onTaskFocusChanged(message.arg1, message.arg2 != 0);
                                        }
                                        break;
                                    case 101:
                                        for (int size21 = this.mTaskStackListeners.size() - 1; size21 >= 0; size21--) {
                                            this.mTaskStackListeners.get(size21).onTaskWindowingModeChanged(message.arg1);
                                        }
                                        break;
                                    case 102:
                                        for (int size22 = this.mTaskStackListeners.size() - 1; size22 >= 0; size22--) {
                                            this.mTaskStackListeners.get(size22).onOccludeChangeNotice((ComponentName) SemWindowManager.castOrNull(message.obj, ComponentName.class), message.arg1 != 0);
                                        }
                                        break;
                                }
                                break;
                        }
                    } else {
                        ActivityManager.RunningTaskInfo runningTaskInfo6 = (ActivityManager.RunningTaskInfo) message.obj;
                        int i10 = message.arg1;
                        for (int size23 = this.mTaskStackListeners.size() - 1; size23 >= 0; size23--) {
                            this.mTaskStackListeners.get(size23).onTaskProfileLocked(runningTaskInfo6, i10);
                        }
                    }
                } else {
                    Trace.beginSection("onTaskStackChanged");
                    for (int size24 = this.mTaskStackListeners.size() - 1; size24 >= 0; size24--) {
                        this.mTaskStackListeners.get(size24).onTaskStackChanged();
                    }
                    Trace.endSection();
                }
            }
            Object obj = message.obj;
            if (obj instanceof SomeArgs) {
                ((SomeArgs) obj).recycle();
            }
            return true;
        }

        public void onActivityDismissingDockedTask() {
            this.mHandler.sendEmptyMessage(7);
        }

        public void onActivityForcedResizable(String str, int i6, int i10) {
            this.mHandler.obtainMessage(6, i6, i10, str).sendToTarget();
        }

        public void onActivityLaunchOnSecondaryDisplayFailed(ActivityManager.RunningTaskInfo runningTaskInfo, int i6) {
            this.mHandler.obtainMessage(11, i6, 0, runningTaskInfo).sendToTarget();
        }

        public void onActivityLaunchOnSecondaryDisplayRerouted(ActivityManager.RunningTaskInfo runningTaskInfo, int i6) {
            this.mHandler.obtainMessage(16, i6, 0, runningTaskInfo).sendToTarget();
        }

        public void onActivityPinned(String str, int i6, int i10, int i11) {
            this.mHandler.removeMessages(3);
            this.mHandler.obtainMessage(3, new PinnedActivityInfo(str, i6, i10, i11)).sendToTarget();
        }

        public void onActivityRequestedOrientationChanged(int i6, int i10) {
            this.mHandler.obtainMessage(15, i6, i10).sendToTarget();
        }

        public void onActivityRestartAttempt(ActivityManager.RunningTaskInfo runningTaskInfo, boolean z2, boolean z3, boolean z9) {
            SomeArgs someArgsObtain = SomeArgs.obtain();
            someArgsObtain.arg1 = runningTaskInfo;
            someArgsObtain.argi1 = z2 ? 1 : 0;
            someArgsObtain.argi2 = z3 ? 1 : 0;
            someArgsObtain.argi3 = z9 ? 1 : 0;
            this.mHandler.removeMessages(4);
            this.mHandler.obtainMessage(4, someArgsObtain).sendToTarget();
        }

        public void onActivityRotation(int i6) {
            this.mHandler.obtainMessage(22, i6, 0).sendToTarget();
        }

        public void onActivityUnpinned() {
            this.mHandler.removeMessages(10);
            this.mHandler.sendEmptyMessage(10);
        }

        public void onBackPressedOnTaskRoot(ActivityManager.RunningTaskInfo runningTaskInfo) {
            this.mHandler.obtainMessage(17, runningTaskInfo).sendToTarget();
        }

        public void onLockTaskModeChanged(int i6) {
            this.mHandler.obtainMessage(23, i6, 0).sendToTarget();
        }

        public void onOccludeChangeNotice(ComponentName componentName, boolean z2) {
            this.mHandler.obtainMessage(102, z2 ? 1 : 0, 0, componentName).sendToTarget();
        }

        public void onRecentTaskListFrozenChanged(boolean z2) {
            this.mHandler.obtainMessage(20, z2 ? 1 : 0, 0).sendToTarget();
        }

        public void onRecentTaskListUpdated() {
            this.mHandler.obtainMessage(19).sendToTarget();
        }

        public void onTaskCreated(int i6, ComponentName componentName) {
            this.mHandler.obtainMessage(12, i6, 0, componentName).sendToTarget();
        }

        public void onTaskDescriptionChanged(ActivityManager.RunningTaskInfo runningTaskInfo) {
            this.mHandler.obtainMessage(21, runningTaskInfo).sendToTarget();
        }

        public void onTaskDisplayChanged(int i6, int i10) {
            this.mHandler.obtainMessage(18, i6, i10).sendToTarget();
        }

        public void onTaskFocusChanged(int i6, boolean z2) {
            this.mHandler.obtainMessage(100, i6, z2 ? 1 : 0).sendToTarget();
        }

        public void onTaskMovedToFront(ActivityManager.RunningTaskInfo runningTaskInfo) {
            this.mHandler.obtainMessage(14, runningTaskInfo).sendToTarget();
        }

        public void onTaskProfileLocked(ActivityManager.RunningTaskInfo runningTaskInfo, int i6) {
            this.mHandler.obtainMessage(8, i6, 0, runningTaskInfo).sendToTarget();
        }

        public void onTaskRemoved(int i6) {
            this.mHandler.obtainMessage(13, i6, 0).sendToTarget();
        }

        public void onTaskSnapshotChanged(int i6, TaskSnapshot taskSnapshot) {
            this.mHandler.obtainMessage(2, i6, 0, taskSnapshot).sendToTarget();
        }

        public void onTaskStackChanged() {
            synchronized (this.mTaskStackListeners) {
                this.mTmpListeners.addAll(this.mTaskStackListeners);
            }
            for (int size = this.mTmpListeners.size() - 1; size >= 0; size--) {
                this.mTmpListeners.get(size).onTaskStackChangedBackground();
            }
            this.mTmpListeners.clear();
            this.mHandler.removeMessages(1);
            this.mHandler.sendEmptyMessage(1);
        }

        public void onTaskWindowingModeChanged(int i6) {
            this.mHandler.obtainMessage(101, i6, 0).sendToTarget();
        }

        public void removeListener(TaskStackChangeListener taskStackChangeListener) {
            boolean zIsEmpty;
            synchronized (this.mTaskStackListeners) {
                this.mTaskStackListeners.remove(taskStackChangeListener);
                zIsEmpty = this.mTaskStackListeners.isEmpty();
            }
            if (zIsEmpty && this.mRegistered) {
                try {
                    ActivityTaskManager.getService().unregisterTaskStackListener(this);
                    this.mRegistered = false;
                } catch (Exception e3) {
                    Log.w(TaskStackChangeListeners.TAG, "Failed to call unregisterTaskStackListener", e3);
                }
            }
        }

        public /* synthetic */ Impl(TaskStackChangeListeners taskStackChangeListeners, Looper looper, int i6) {
            this(looper);
        }

        private Impl(Looper looper) {
            this.mTaskStackListeners = new ArrayList();
            this.mTmpListeners = new ArrayList();
            this.mHandler = new Handler(looper, this);
        }

        private Impl(Handler handler) {
            this.mTaskStackListeners = new ArrayList();
            this.mTmpListeners = new ArrayList();
            this.mHandler = handler;
        }
    }

    public static class PinnedActivityInfo {
        final String mPackageName;
        final int mStackId;
        final int mTaskId;
        final int mUserId;

        public PinnedActivityInfo(String str, int i6, int i10, int i11) {
            this.mPackageName = str;
            this.mUserId = i6;
            this.mTaskId = i10;
            this.mStackId = i11;
        }
    }

    public static class TestSyncHandler extends Handler {
        private Handler.Callback mCb;

        public TestSyncHandler() {
            super(Looper.getMainLooper());
        }

        @Override // android.os.Handler
        public boolean sendMessageAtTime(Message message, long j10) {
            return this.mCb.handleMessage(message);
        }

        public void setCallback(Handler.Callback callback) {
            this.mCb = callback;
        }
    }

    private TaskStackChangeListeners() {
        this.mImpl = new Impl(this, Looper.getMainLooper(), 0);
    }

    public static TaskStackChangeListeners getInstance() {
        return INSTANCE;
    }

    public static TaskStackChangeListeners getTestInstance() {
        TestSyncHandler testSyncHandler = new TestSyncHandler();
        TaskStackChangeListeners taskStackChangeListeners = new TaskStackChangeListeners(testSyncHandler);
        testSyncHandler.setCallback(taskStackChangeListeners.mImpl);
        return taskStackChangeListeners;
    }

    public TaskStackListener getListenerImpl() {
        return this.mImpl;
    }

    public void registerTaskStackListener(TaskStackChangeListener taskStackChangeListener) {
        synchronized (this.mImpl) {
            this.mImpl.addListener(taskStackChangeListener);
        }
    }

    public void unregisterTaskStackListener(TaskStackChangeListener taskStackChangeListener) {
        synchronized (this.mImpl) {
            this.mImpl.removeListener(taskStackChangeListener);
        }
    }

    private TaskStackChangeListeners(Handler handler) {
        this.mImpl = new Impl(this, handler, 0);
    }
}
