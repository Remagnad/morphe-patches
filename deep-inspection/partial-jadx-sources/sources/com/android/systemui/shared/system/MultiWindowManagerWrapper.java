package com.android.systemui.shared.system;

import android.app.ActivityManager;
import android.util.Log;
import android.view.MotionEvent;
import com.samsung.android.multiwindow.MultiWindowManager;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class MultiWindowManagerWrapper {
    private static final String TAG = "MultiWindowManagerWrapper";
    private static final MultiWindowManagerWrapper sInstance = new MultiWindowManagerWrapper();
    private final MultiWindowManager mMWm = new MultiWindowManager();

    private MultiWindowManagerWrapper() {
    }

    public static MultiWindowManagerWrapper getInstance() {
        return sInstance;
    }

    public List<String> getMWDisableRequesters() {
        return this.mMWm.getMWDisableRequesters();
    }

    public List<ActivityManager.RunningTaskInfo> getVisibleTasks() {
        return this.mMWm.getVisibleTasks();
    }

    public boolean isValidCornerGesture(MotionEvent motionEvent) {
        try {
            return this.mMWm.isValidCornerGesture(motionEvent);
        } catch (NoSuchMethodError unused) {
            Log.d(TAG, "NoSuchMethodError : isValidCornerGesture");
            return false;
        }
    }

    public boolean minimizeAllTasksForLauncher() {
        return this.mMWm.minimizeAllTasks(0);
    }

    public boolean minimizeTaskById(int i6) {
        this.mMWm.minimizeTaskById(i6);
        return true;
    }
}
