package com.honeyspace.transition.delegate;

import android.animation.AnimatorSet;
import android.content.ComponentName;
import android.graphics.RectF;
import android.view.RemoteAnimationTarget;
import android.window.PictureInPictureSurfaceTransaction;
import com.android.systemui.animation.RemoteAnimationDelegate;
import com.honeyspace.sdk.transition.ShellTransition;
import com.honeyspace.transition.anim.AnimationResult;
import com.honeyspace.transition.utils.RunnableList;
import gi.k;
import java.util.LinkedHashMap;
import java.util.Map;
import mm.f;

/* JADX INFO: loaded from: classes.dex */
public interface ShellAnimationDelegate extends RemoteAnimationDelegate<AnimationResult> {

    public static final class DefaultImpls {
        public static void destroy(ShellAnimationDelegate shellAnimationDelegate) {
        }

        public static void endAnimation(ShellAnimationDelegate shellAnimationDelegate) {
        }

        public static ComponentName getComponentName(ShellAnimationDelegate shellAnimationDelegate) {
            return null;
        }

        public static float getCornerRadius(ShellAnimationDelegate shellAnimationDelegate) {
            return 0.0f;
        }

        public static RectF getCurrentRect(ShellAnimationDelegate shellAnimationDelegate) {
            return new RectF();
        }

        public static AnimatorSet getCurrentShellAnimator(ShellAnimationDelegate shellAnimationDelegate, Map<String, ? extends Object> map) {
            k.m(map, "transitionInfo");
            return null;
        }

        public static /* synthetic */ AnimatorSet getCurrentShellAnimator$default(ShellAnimationDelegate shellAnimationDelegate, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, RectF rectF, RectF rectF2, float f10, boolean z2, boolean z3, int i6, Object obj) {
            if (obj == null) {
                return shellAnimationDelegate.getCurrentShellAnimator(remoteAnimationTargetArr, (i6 & 2) != 0 ? null : remoteAnimationTargetArr2, (i6 & 4) != 0 ? null : remoteAnimationTargetArr3, (i6 & 8) != 0 ? null : rectF, (i6 & 16) == 0 ? rectF2 : null, (i6 & 32) != 0 ? 0.0f : f10, (i6 & 64) != 0 ? true : z2, (i6 & 128) != 0 ? false : z3);
            }
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getCurrentShellAnimator");
        }

        public static int getLaunchId(ShellAnimationDelegate shellAnimationDelegate) {
            return -1;
        }

        public static PictureInPictureSurfaceTransaction getPipTransaction(ShellAnimationDelegate shellAnimationDelegate) {
            return null;
        }

        public static f getProgress(ShellAnimationDelegate shellAnimationDelegate) {
            return new f(Float.valueOf(0.0f), 0L);
        }

        public static void onAnimationCancelled(ShellAnimationDelegate shellAnimationDelegate) {
        }

        public static void onAnimationStart(ShellAnimationDelegate shellAnimationDelegate, int i6, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, AnimationResult animationResult) {
        }

        public static void playAppEnterCancelRunnable(ShellAnimationDelegate shellAnimationDelegate) {
        }

        public static void playTransferCallback(ShellAnimationDelegate shellAnimationDelegate) {
        }

        public static void setCancelAnimationDelegate(ShellAnimationDelegate shellAnimationDelegate, CancelAnimationDelegate cancelAnimationDelegate) {
            k.m(cancelAnimationDelegate, "delegate");
        }

        public static void setInfo(ShellAnimationDelegate shellAnimationDelegate, ShellTransition.Info info, LinkedHashMap<Integer, f> linkedHashMap, RunnableList runnableList) {
            k.m(info, "info");
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ void setInfo$default(ShellAnimationDelegate shellAnimationDelegate, ShellTransition.Info info, LinkedHashMap linkedHashMap, RunnableList runnableList, int i6, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: setInfo");
            }
            if ((i6 & 2) != 0) {
                linkedHashMap = null;
            }
            if ((i6 & 4) != 0) {
                runnableList = null;
            }
            shellAnimationDelegate.setInfo(info, linkedHashMap, runnableList);
        }

        public static AnimatorSet getCurrentShellAnimator(ShellAnimationDelegate shellAnimationDelegate, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, RectF rectF, RectF rectF2, float f10, boolean z2, boolean z3) {
            return null;
        }
    }

    void destroy();

    void endAnimation();

    ComponentName getComponentName();

    float getCornerRadius();

    RectF getCurrentRect();

    AnimatorSet getCurrentShellAnimator(Map<String, ? extends Object> map);

    AnimatorSet getCurrentShellAnimator(RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, RectF rectF, RectF rectF2, float f10, boolean z2, boolean z3);

    int getLaunchId();

    PictureInPictureSurfaceTransaction getPipTransaction();

    f getProgress();

    @Override // com.android.systemui.animation.RemoteAnimationDelegate
    void onAnimationCancelled();

    void onAnimationStart(int i6, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, AnimationResult animationResult);

    void playAppEnterCancelRunnable();

    void playTransferCallback();

    void setCancelAnimationDelegate(CancelAnimationDelegate cancelAnimationDelegate);

    void setInfo(ShellTransition.Info info, LinkedHashMap<Integer, f> linkedHashMap, RunnableList runnableList);
}
