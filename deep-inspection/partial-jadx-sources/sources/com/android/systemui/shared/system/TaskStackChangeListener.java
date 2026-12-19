package com.android.systemui.shared.system;

import android.app.ActivityManager;
import android.content.ComponentName;
import com.android.systemui.shared.recents.model.ThumbnailData;

/* JADX INFO: loaded from: classes.dex */
public interface TaskStackChangeListener {
    default void onActivityDismissingDockedStack() {
    }

    default void onActivityForcedResizable(String str, int i6, int i10) {
    }

    default void onActivityLaunchOnSecondaryDisplayFailed() {
    }

    default void onActivityLaunchOnSecondaryDisplayRerouted() {
    }

    default void onActivityPinned(String str, int i6, int i10, int i11) {
    }

    default void onActivityRequestedOrientationChanged(int i6, int i10) {
    }

    default void onActivityRestartAttempt(ActivityManager.RunningTaskInfo runningTaskInfo, boolean z2, boolean z3, boolean z9) {
    }

    default void onActivityRotation(int i6) {
    }

    default void onActivityUnpinned() {
    }

    default void onBackPressedOnTaskRoot(ActivityManager.RunningTaskInfo runningTaskInfo) {
    }

    default void onLockTaskModeChanged(int i6) {
    }

    default void onOccludeChangeNotice(ComponentName componentName, boolean z2) {
    }

    default void onRecentTaskListFrozenChanged(boolean z2) {
    }

    default void onRecentTaskListUpdated() {
    }

    default void onTaskCreated(int i6, ComponentName componentName) {
    }

    default void onTaskDescriptionChanged(ActivityManager.RunningTaskInfo runningTaskInfo) {
    }

    default void onTaskDisplayChanged(int i6, int i10) {
    }

    default void onTaskFocusChanged(int i6, boolean z2) {
    }

    default void onTaskMovedToFront(int i6) {
    }

    default void onTaskProfileLocked(ActivityManager.RunningTaskInfo runningTaskInfo, int i6) {
    }

    default void onTaskRemoved(int i6) {
    }

    default boolean onTaskSnapshotChanged(int i6, ThumbnailData thumbnailData) {
        return false;
    }

    default void onTaskStackChanged() {
    }

    default void onTaskStackChangedBackground() {
    }

    default void onTaskWindowingModeChanged(int i6) {
    }

    default void onActivityLaunchOnSecondaryDisplayFailed(ActivityManager.RunningTaskInfo runningTaskInfo) {
        onActivityLaunchOnSecondaryDisplayFailed();
    }

    default void onActivityLaunchOnSecondaryDisplayRerouted(ActivityManager.RunningTaskInfo runningTaskInfo) {
        onActivityLaunchOnSecondaryDisplayRerouted();
    }

    default void onTaskMovedToFront(ActivityManager.RunningTaskInfo runningTaskInfo) {
        onTaskMovedToFront(runningTaskInfo.taskId);
    }
}
