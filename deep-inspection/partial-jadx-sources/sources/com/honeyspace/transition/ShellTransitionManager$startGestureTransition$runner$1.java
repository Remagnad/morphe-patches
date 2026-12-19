package com.honeyspace.transition;

import android.graphics.Rect;
import android.os.Handler;
import android.os.Looper;
import android.view.IRecentsAnimationController;
import android.view.IRecentsAnimationRunner;
import android.view.RemoteAnimationTarget;
import android.window.TaskSnapshot;
import com.android.systemui.shared.system.RecentsAnimationControllerCompat;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.transition.RecentsAnimation;
import com.honeyspace.transition.remote.RecentsAnimationController;
import gi.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class ShellTransitionManager$startGestureTransition$runner$1 extends IRecentsAnimationRunner.Stub {
    final /* synthetic */ boolean $byKey;
    final /* synthetic */ boolean $homeIsOnTop;
    final /* synthetic */ boolean $isRecentsStart;
    final /* synthetic */ int $launcherOrientation;
    final /* synthetic */ RecentsAnimation $listener;
    final /* synthetic */ ShellTransitionManager this$0;

    public ShellTransitionManager$startGestureTransition$runner$1(ShellTransitionManager shellTransitionManager, boolean z2, boolean z3, boolean z9, RecentsAnimation recentsAnimation, int i6) {
        this.this$0 = shellTransitionManager;
        this.$byKey = z2;
        this.$homeIsOnTop = z3;
        this.$isRecentsStart = z9;
        this.$listener = recentsAnimation;
        this.$launcherOrientation = i6;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onAnimationStart$lambda$0(ShellTransitionManager shellTransitionManager, boolean z2, boolean z3, boolean z9, IRecentsAnimationController iRecentsAnimationController, RecentsAnimation recentsAnimation, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, Rect rect, Rect rect2) {
        k.m(shellTransitionManager, "this$0");
        k.m(recentsAnimation, "$listener");
        k.m(remoteAnimationTargetArr, "$apps");
        k.m(remoteAnimationTargetArr2, "$wallpapers");
        k.m(rect, "$homeContentInsets");
        k.m(rect2, "$minimizedHomeBounds");
        if (ShellTransitionManager.ENABLE_SHELL_TRANSITIONS) {
            shellTransitionManager.recentsAnimationController = new RecentsAnimationController(z2, z3, z9, shellTransitionManager.getScreenMgr(), new RecentsAnimationControllerCompat(iRecentsAnimationController), shellTransitionManager.scope, shellTransitionManager.transitionDispatcher);
        }
        BuildersKt__Builders_commonKt.launch$default(shellTransitionManager.scope, shellTransitionManager.transitionDispatcher, null, new ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$startRunnable$1$1(shellTransitionManager, recentsAnimation, remoteAnimationTargetArr, remoteAnimationTargetArr2, rect, rect2, null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onAnimationStart$lambda$1(Runnable runnable) {
        k.m(runnable, "$startRunnable");
        runnable.run();
    }

    public void onAnimationCanceled(int[] iArr, TaskSnapshot[] taskSnapshotArr) {
        LogTagBuildersKt.info(this.this$0, "startGestureTransition, onAnimationCanceled");
        BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, this.this$0.mainImmediateDispatcher, null, new ShellTransitionManager$startGestureTransition$runner$1$onAnimationCanceled$1(this.this$0, this.$listener, null), 2, null);
    }

    public void onAnimationStart(final IRecentsAnimationController iRecentsAnimationController, final RemoteAnimationTarget[] remoteAnimationTargetArr, final RemoteAnimationTarget[] remoteAnimationTargetArr2, final Rect rect, final Rect rect2) {
        mm.f progress;
        mm.f progress2;
        k.m(remoteAnimationTargetArr, "apps");
        k.m(remoteAnimationTargetArr2, "wallpapers");
        k.m(rect, "homeContentInsets");
        k.m(rect2, "minimizedHomeBounds");
        ShellTransitionManager shellTransitionManager = this.this$0;
        LogTagBuildersKt.info(shellTransitionManager, "startGestureTransition, onAnimationStart, scope:" + shellTransitionManager.scope);
        final ShellTransitionManager shellTransitionManager2 = this.this$0;
        final boolean z2 = this.$byKey;
        final boolean z3 = this.$homeIsOnTop;
        final boolean z9 = this.$isRecentsStart;
        final RecentsAnimation recentsAnimation = this.$listener;
        Runnable runnable = new Runnable() { // from class: com.honeyspace.transition.i
            @Override // java.lang.Runnable
            public final void run() {
                ShellTransitionManager$startGestureTransition$runner$1.onAnimationStart$lambda$0(shellTransitionManager2, z2, z3, z9, iRecentsAnimationController, recentsAnimation, remoteAnimationTargetArr, remoteAnimationTargetArr2, rect, rect2);
            }
        };
        ShellTransitionManager.OpeningTransitionInfo openTransitionInfo = shellTransitionManager2.getOpenTransitionInfo();
        float fFloatValue = (openTransitionInfo == null || (progress2 = openTransitionInfo.getProgress()) == null) ? 0.0f : ((Number) progress2.f17966e).floatValue();
        if (fFloatValue <= 0.0f || fFloatValue >= 0.3f) {
            BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, this.this$0.mainImmediateDispatcher, null, new ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$2(runnable, null), 2, null);
        } else {
            ShellTransitionManager.OpeningTransitionInfo openTransitionInfo2 = this.this$0.getOpenTransitionInfo();
            new Handler(Looper.getMainLooper()).postDelayed(new c(5, runnable), (long) ((0.3f - fFloatValue) * ((openTransitionInfo2 == null || (progress = openTransitionInfo2.getProgress()) == null) ? 0L : ((Number) progress.f17967h).longValue())));
        }
    }

    public void onTasksAppeared(RemoteAnimationTarget[] remoteAnimationTargetArr) {
        k.m(remoteAnimationTargetArr, "apps");
        LogTagBuildersKt.info(this.this$0, "startGestureTransition, onTasksAppeared");
        BuildersKt__Builders_commonKt.launch$default(this.this$0.scope, this.this$0.mainImmediateDispatcher, null, new ShellTransitionManager$startGestureTransition$runner$1$onTasksAppeared$1(this.this$0, this.$launcherOrientation, remoteAnimationTargetArr, this.$listener, null), 2, null);
    }
}
