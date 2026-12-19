package com.honeyspace.transition;

import android.view.RemoteAnimationTarget;
import com.honeyspace.sdk.transition.RecentsAnimation;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.transition.ShellTransitionManager$startGestureTransition$runner$1$onTasksAppeared$1", f = "ShellTransitionManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class ShellTransitionManager$startGestureTransition$runner$1$onTasksAppeared$1 extends SuspendLambda implements um.e {
    final /* synthetic */ RemoteAnimationTarget[] $apps;
    final /* synthetic */ int $launcherOrientation;
    final /* synthetic */ RecentsAnimation $listener;
    int label;
    final /* synthetic */ ShellTransitionManager this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ShellTransitionManager$startGestureTransition$runner$1$onTasksAppeared$1(ShellTransitionManager shellTransitionManager, int i6, RemoteAnimationTarget[] remoteAnimationTargetArr, RecentsAnimation recentsAnimation, Continuation<? super ShellTransitionManager$startGestureTransition$runner$1$onTasksAppeared$1> continuation) {
        super(2, continuation);
        this.this$0 = shellTransitionManager;
        this.$launcherOrientation = i6;
        this.$apps = remoteAnimationTargetArr;
        this.$listener = recentsAnimation;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new ShellTransitionManager$startGestureTransition$runner$1$onTasksAppeared$1(this.this$0, this.$launcherOrientation, this.$apps, this.$listener, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        this.this$0.handleRecentActivityAppeared(this.$launcherOrientation, this.$apps);
        this.$listener.onTasksAppeared(this.$apps);
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((ShellTransitionManager$startGestureTransition$runner$1$onTasksAppeared$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
