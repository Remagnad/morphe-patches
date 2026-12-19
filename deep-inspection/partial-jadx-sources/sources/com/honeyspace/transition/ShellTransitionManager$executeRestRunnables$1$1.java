package com.honeyspace.transition;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.transition.utils.RunnableList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.transition.ShellTransitionManager$executeRestRunnables$1$1", f = "ShellTransitionManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class ShellTransitionManager$executeRestRunnables$1$1 extends SuspendLambda implements um.e {
    final /* synthetic */ RunnableList $it;
    int label;
    final /* synthetic */ ShellTransitionManager this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ShellTransitionManager$executeRestRunnables$1$1(RunnableList runnableList, ShellTransitionManager shellTransitionManager, Continuation<? super ShellTransitionManager$executeRestRunnables$1$1> continuation) {
        super(2, continuation);
        this.$it = runnableList;
        this.this$0 = shellTransitionManager;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new ShellTransitionManager$executeRestRunnables$1$1(this.$it, this.this$0, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        if (!this.$it.isEmpty()) {
            LogTagBuildersKt.info(this.this$0, "executeRestRunnables");
        }
        this.$it.executeAllAndDestroy();
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((ShellTransitionManager$executeRestRunnables$1$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
