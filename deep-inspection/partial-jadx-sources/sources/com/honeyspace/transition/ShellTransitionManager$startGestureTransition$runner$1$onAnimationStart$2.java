package com.honeyspace.transition;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.transition.ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$2", f = "ShellTransitionManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$2 extends SuspendLambda implements um.e {
    final /* synthetic */ Runnable $startRunnable;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$2(Runnable runnable, Continuation<? super ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$2> continuation) {
        super(2, continuation);
        this.$startRunnable = runnable;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$2(this.$startRunnable, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        this.$startRunnable.run();
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((ShellTransitionManager$startGestureTransition$runner$1$onAnimationStart$2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
