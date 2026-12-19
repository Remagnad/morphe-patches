package com.honeyspace.gesture.presentation;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.gesture.presentation.EmptyMessagePanel$getDisappearingEmptyMessagePanelWithAnimation$1$2$2", f = "EmptyMessagePanel.kt", i = {}, l = {118}, m = "invokeSuspend", n = {}, s = {})
public final class EmptyMessagePanel$getDisappearingEmptyMessagePanelWithAnimation$1$2$2 extends SuspendLambda implements um.e {
    final /* synthetic */ float $disappearProgress;
    int label;
    final /* synthetic */ EmptyMessagePanel this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public EmptyMessagePanel$getDisappearingEmptyMessagePanelWithAnimation$1$2$2(EmptyMessagePanel emptyMessagePanel, float f10, Continuation<? super EmptyMessagePanel$getDisappearingEmptyMessagePanelWithAnimation$1$2$2> continuation) {
        super(2, continuation);
        this.this$0 = emptyMessagePanel;
        this.$disappearProgress = f10;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new EmptyMessagePanel$getDisappearingEmptyMessagePanelWithAnimation$1$2$2(this.this$0, this.$disappearProgress, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableStateFlow mutableStateFlow = this.this$0.emptyMessagePanelFadeProgress;
            Float fBoxFloat = Boxing.boxFloat(this.$disappearProgress);
            this.label = 1;
            if (mutableStateFlow.emit(fBoxFloat, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((EmptyMessagePanel$getDisappearingEmptyMessagePanelWithAnimation$1$2$2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
