package com.honeyspace.transition.delegate;

import android.graphics.RectF;
import android.view.RemoteAnimationTarget;
import android.view.View;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public interface CancelAnimationDelegate {

    public static final class DefaultImpls {
        public static void startCancelAnimation(CancelAnimationDelegate cancelAnimationDelegate, View view, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RectF rectF, float f10, Runnable runnable) {
            k.m(view, "rootView");
        }

        public static /* synthetic */ void startCancelAnimation$default(CancelAnimationDelegate cancelAnimationDelegate, View view, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RectF rectF, float f10, Runnable runnable, int i6, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: startCancelAnimation");
            }
            cancelAnimationDelegate.startCancelAnimation(view, (i6 & 2) != 0 ? null : remoteAnimationTargetArr, (i6 & 4) != 0 ? null : remoteAnimationTargetArr2, (i6 & 8) != 0 ? null : rectF, (i6 & 16) != 0 ? 0.0f : f10, (i6 & 32) == 0 ? runnable : null);
        }
    }

    void startCancelAnimation(View view, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RectF rectF, float f10, Runnable runnable);
}
