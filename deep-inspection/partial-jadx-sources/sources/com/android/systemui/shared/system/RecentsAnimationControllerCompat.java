package com.android.systemui.shared.system;

import android.os.RemoteException;
import android.util.Log;
import android.view.IRecentsAnimationController;
import android.view.SurfaceControl;
import android.window.PictureInPictureSurfaceTransaction;
import android.window.TaskSnapshot;
import com.android.systemui.shared.recents.model.ThumbnailData;

/* JADX INFO: loaded from: classes.dex */
public class RecentsAnimationControllerCompat {
    private static final String TAG = "RecentsAnimationControllerCompat";
    private IRecentsAnimationController mAnimationController;

    public RecentsAnimationControllerCompat() {
    }

    public RecentsAnimationControllerCompat(IRecentsAnimationController iRecentsAnimationController) {
        this.mAnimationController = iRecentsAnimationController;
    }

    public void animateNavigationBarToApp(long j10) {
        try {
            this.mAnimationController.animateNavigationBarToApp(j10);
        } catch (RemoteException e3) {
            Log.e(TAG, "Failed to animate the navigation bar to app", e3);
        }
    }

    public void cleanupScreenshot() {
        try {
            this.mAnimationController.cleanupScreenshot();
        } catch (RemoteException e3) {
            Log.e(TAG, "Failed to clean up screenshot of recents animation", e3);
        }
    }

    public void detachNavigationBarFromApp(boolean z2) {
        try {
            this.mAnimationController.detachNavigationBarFromApp(z2);
        } catch (RemoteException e3) {
            Log.e(TAG, "Failed to detach the navigation bar from app", e3);
        }
    }

    public void finish(boolean z2, boolean z3) {
        try {
            this.mAnimationController.finish(z2, z3);
        } catch (RemoteException e3) {
            Log.e(TAG, "Failed to finish recents animation", e3);
        }
    }

    public boolean removeTask(int i6) {
        try {
            return this.mAnimationController.removeTask(i6);
        } catch (RemoteException e3) {
            Log.e(TAG, "Failed to remove remote animation target", e3);
            return false;
        }
    }

    public ThumbnailData screenshotTask(int i6) {
        try {
            TaskSnapshot taskSnapshotScreenshotTask = this.mAnimationController.screenshotTask(i6);
            if (taskSnapshotScreenshotTask != null) {
                return new ThumbnailData(taskSnapshotScreenshotTask);
            }
        } catch (RemoteException e3) {
            Log.e(TAG, "Failed to screenshot task", e3);
        }
        return new ThumbnailData();
    }

    public void setAnimationTargetsBehindSystemBars(boolean z2) {
        try {
            this.mAnimationController.setAnimationTargetsBehindSystemBars(z2);
        } catch (RemoteException e3) {
            Log.e(TAG, "Failed to set whether animation targets are behind system bars", e3);
        }
    }

    public void setDeferCancelUntilNextTransition(boolean z2, boolean z3) {
        try {
            this.mAnimationController.setDeferCancelUntilNextTransition(z2, z3);
        } catch (RemoteException e3) {
            Log.e(TAG, "Failed to set deferred cancel with screenshot", e3);
        }
    }

    public void setFinishTaskTransaction(int i6, PictureInPictureSurfaceTransaction pictureInPictureSurfaceTransaction, SurfaceControl surfaceControl) {
        try {
            this.mAnimationController.setFinishTaskTransaction(i6, pictureInPictureSurfaceTransaction, surfaceControl);
        } catch (RemoteException e3) {
            Log.d(TAG, "Failed to set finish task bounds", e3);
        }
    }

    public void setInputConsumerEnabled(boolean z2) {
        try {
            this.mAnimationController.setInputConsumerEnabled(z2);
        } catch (RemoteException e3) {
            Log.e(TAG, "Failed to set input consumer enabled state", e3);
        }
    }

    public void setWillFinishToHome(boolean z2) {
        try {
            this.mAnimationController.setWillFinishToHome(z2);
        } catch (RemoteException e3) {
            Log.e(TAG, "Failed to set overview reached state", e3);
        }
    }
}
