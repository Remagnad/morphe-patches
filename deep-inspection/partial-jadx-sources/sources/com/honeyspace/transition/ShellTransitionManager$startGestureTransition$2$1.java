package com.honeyspace.transition;

import android.view.IRecentsAnimationRunner;
import android.window.TaskSnapshot;
import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.transition.ShellTransitionManager$startGestureTransition$2$1", f = "ShellTransitionManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class ShellTransitionManager$startGestureTransition$2$1 extends SuspendLambda implements um.e {
    final /* synthetic */ IRecentsAnimationRunner $runner;
    int label;
    final /* synthetic */ ShellTransitionManager this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ShellTransitionManager$startGestureTransition$2$1(ShellTransitionManager shellTransitionManager, IRecentsAnimationRunner iRecentsAnimationRunner, Continuation<? super ShellTransitionManager$startGestureTransition$2$1> continuation) {
        super(2, continuation);
        this.this$0 = shellTransitionManager;
        this.$runner = iRecentsAnimationRunner;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new ShellTransitionManager$startGestureTransition$2$1(this.this$0, this.$runner, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        LogTagBuildersKt.info(this.this$0, "already animation is running, cancel animation");
        this.$runner.onAnimationCanceled((int[]) null, (TaskSnapshot[]) null);
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((ShellTransitionManager$startGestureTransition$2$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
