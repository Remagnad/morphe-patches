package com.android.systemui.plugins;

import android.app.PendingIntent;
import android.content.Intent;
import android.os.UserHandle;
import android.view.View;
import com.android.systemui.animation.ActivityLaunchAnimator;
import com.android.systemui.plugins.annotations.ProvidesInterface;

/* JADX INFO: loaded from: classes.dex */
@ProvidesInterface(version = 2)
public interface ActivityStarter {
    public static final int VERSION = 2;

    public interface Callback {
        void onActivityStarted(int i6);
    }

    public interface OnDismissAction {
        boolean onDismiss();

        default boolean willRunAnimationOnKeyguard() {
            return false;
        }
    }

    void dismissKeyguardThenExecute(OnDismissAction onDismissAction, Runnable runnable, boolean z2);

    void dismissKeyguardThenExecute(OnDismissAction onDismissAction, Runnable runnable, boolean z2, String str);

    void executeRunnableDismissingKeyguard(Runnable runnable, Runnable runnable2, boolean z2, boolean z3, boolean z9);

    void executeRunnableDismissingKeyguard(Runnable runnable, Runnable runnable2, boolean z2, boolean z3, boolean z9, boolean z10, String str);

    void postQSRunnableDismissingKeyguard(Runnable runnable);

    void postQSRunnableDismissingKeyguard(Runnable runnable, boolean z2);

    void postStartActivityDismissingKeyguard(PendingIntent pendingIntent);

    void postStartActivityDismissingKeyguard(PendingIntent pendingIntent, ActivityLaunchAnimator.Controller controller);

    void postStartActivityDismissingKeyguard(PendingIntent pendingIntent, boolean z2);

    void postStartActivityDismissingKeyguard(Intent intent, int i6);

    void postStartActivityDismissingKeyguard(Intent intent, int i6, ActivityLaunchAnimator.Controller controller);

    void postStartActivityDismissingKeyguard(Intent intent, int i6, ActivityLaunchAnimator.Controller controller, String str);

    void startActivity(Intent intent, boolean z2);

    default void startActivity(Intent intent, boolean z2, ActivityLaunchAnimator.Controller controller) {
        startActivity(intent, z2, controller, false);
    }

    void startActivity(Intent intent, boolean z2, ActivityLaunchAnimator.Controller controller, boolean z3);

    void startActivity(Intent intent, boolean z2, ActivityLaunchAnimator.Controller controller, boolean z3, UserHandle userHandle);

    void startActivity(Intent intent, boolean z2, Callback callback);

    void startActivity(Intent intent, boolean z2, boolean z3);

    void startActivity(Intent intent, boolean z2, boolean z3, int i6);

    void startActivityDismissingKeyguard(Intent intent, boolean z2, boolean z3);

    void startActivityDismissingKeyguard(Intent intent, boolean z2, boolean z3, boolean z9, Callback callback, int i6, ActivityLaunchAnimator.Controller controller, UserHandle userHandle);

    void startActivityDismissingKeyguard(Intent intent, boolean z2, boolean z3, boolean z9, Callback callback, int i6, ActivityLaunchAnimator.Controller controller, UserHandle userHandle, int i10);

    void startCameraActivity(Intent intent, boolean z2, Callback callback);

    void startPendingIntentDismissingKeyguard(PendingIntent pendingIntent);

    void startPendingIntentDismissingKeyguard(PendingIntent pendingIntent, Runnable runnable);

    void startPendingIntentDismissingKeyguard(PendingIntent pendingIntent, Runnable runnable, View view);

    void startPendingIntentDismissingKeyguard(PendingIntent pendingIntent, Runnable runnable, ActivityLaunchAnimator.Controller controller);
}
