package com.honeyspace.transition.utils;

import android.animation.ValueAnimator;
import android.view.RemoteAnimationTarget;
import android.view.SurfaceControl;
import com.android.systemui.shared.launcher.TransactionCompat;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.transition.ContentsAnimation;
import com.honeyspace.transition.remote.RemoteAnimationTargets;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class HomeLaunchTransitionFromRecents {
    public static final HomeLaunchTransitionFromRecents INSTANCE = new HomeLaunchTransitionFromRecents();

    private HomeLaunchTransitionFromRecents() {
    }

    public static /* synthetic */ ValueAnimator createLeashAnimator$default(HomeLaunchTransitionFromRecents homeLaunchTransitionFromRecents, RemoteAnimationTargets remoteAnimationTargets, HoneyScreenManager honeyScreenManager, boolean z2, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            z2 = true;
        }
        return homeLaunchTransitionFromRecents.createLeashAnimator(remoteAnimationTargets, honeyScreenManager, z2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createLeashAnimator$lambda$1$lambda$0(boolean z2, HoneyScreen honeyScreen, RemoteAnimationTarget remoteAnimationTarget, ValueAnimator valueAnimator) {
        k.m(remoteAnimationTarget, "$it");
        if (z2 && honeyScreen != null) {
            HoneyScreen.DefaultImpls.playContentAnimator$default(honeyScreen, ContentsAnimation.Type.AppClose, valueAnimator.getAnimatedFraction(), false, false, 8, null);
        }
        int activityType = remoteAnimationTarget.windowConfiguration.getActivityType();
        if (activityType == 2) {
            TransactionCompat transactionCompat = new TransactionCompat();
            SurfaceControl surfaceControl = remoteAnimationTarget.leash;
            Object animatedValue = valueAnimator.getAnimatedValue();
            k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
            transactionCompat.setAlpha(surfaceControl, ((Float) animatedValue).floatValue()).apply();
            return;
        }
        if (activityType != 3) {
            new TransactionCompat().setAlpha(remoteAnimationTarget.leash, 0.0f).apply();
            return;
        }
        TransactionCompat transactionCompat2 = new TransactionCompat();
        SurfaceControl surfaceControl2 = remoteAnimationTarget.leash;
        Object animatedValue2 = valueAnimator.getAnimatedValue();
        k.k(animatedValue2, "null cannot be cast to non-null type kotlin.Float");
        transactionCompat2.setAlpha(surfaceControl2, 1 - ((Float) animatedValue2).floatValue()).apply();
    }

    public final ValueAnimator createLeashAnimator(RemoteAnimationTargets remoteAnimationTargets, HoneyScreenManager honeyScreenManager, final boolean z2) {
        k.m(remoteAnimationTargets, "targets");
        k.m(honeyScreenManager, "screenMgr");
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(250L);
        final HoneyScreen screen = honeyScreenManager.getScreen(HoneyScreen.Name.RECENTS);
        RemoteAnimationTarget[] unfilteredApps = remoteAnimationTargets.getUnfilteredApps();
        if (unfilteredApps != null) {
            for (final RemoteAnimationTarget remoteAnimationTarget : unfilteredApps) {
                valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.honeyspace.transition.utils.a
                    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                        HomeLaunchTransitionFromRecents.createLeashAnimator$lambda$1$lambda$0(z2, screen, remoteAnimationTarget, valueAnimator);
                    }
                });
            }
        }
        return valueAnimatorOfFloat;
    }
}
