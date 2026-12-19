package com.honeyspace.transition;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.transition.ShellTransitionManager$runTheRest$2$1", f = "ShellTransitionManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class ShellTransitionManager$runTheRest$2$1 extends SuspendLambda implements um.e {
    final /* synthetic */ Runnable $this_apply;
    int label;
    final /* synthetic */ ShellTransitionManager this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ShellTransitionManager$runTheRest$2$1(ShellTransitionManager shellTransitionManager, Runnable runnable, Continuation<? super ShellTransitionManager$runTheRest$2$1> continuation) {
        super(2, continuation);
        this.this$0 = shellTransitionManager;
        this.$this_apply = runnable;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new ShellTransitionManager$runTheRest$2$1(this.this$0, this.$this_apply, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        LogTagBuildersKt.info(this.this$0, "runTheRest, run");
        this.$this_apply.run();
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((ShellTransitionManager$runTheRest$2$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
