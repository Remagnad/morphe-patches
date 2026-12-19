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
@DebugMetadata(c = "com.honeyspace.gesture.presentation.EmptyMessagePanel$getDisappearingEmptyMessagePanelWithAnimation$1$2$1", f = "EmptyMessagePanel.kt", i = {}, l = {109}, m = "invokeSuspend", n = {}, s = {})
public final class EmptyMessagePanel$getDisappearingEmptyMessagePanelWithAnimation$1$2$1 extends SuspendLambda implements um.e {
    final /* synthetic */ float $animatedValue;
    final /* synthetic */ float $disappearProgress;
    final /* synthetic */ boolean $isGoToRecent;
    final /* synthetic */ float $startProgress;
    int label;
    final /* synthetic */ EmptyMessagePanel this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public EmptyMessagePanel$getDisappearingEmptyMessagePanelWithAnimation$1$2$1(EmptyMessagePanel emptyMessagePanel, boolean z2, float f10, float f11, float f12, Continuation<? super EmptyMessagePanel$getDisappearingEmptyMessagePanelWithAnimation$1$2$1> continuation) {
        super(2, continuation);
        this.this$0 = emptyMessagePanel;
        this.$isGoToRecent = z2;
        this.$startProgress = f10;
        this.$animatedValue = f11;
        this.$disappearProgress = f12;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new EmptyMessagePanel$getDisappearingEmptyMessagePanelWithAnimation$1$2$1(this.this$0, this.$isGoToRecent, this.$startProgress, this.$animatedValue, this.$disappearProgress, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        float f10;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableStateFlow mutableStateFlow = this.this$0.homeFadeProgress;
            if (this.$isGoToRecent) {
                float f11 = this.$startProgress;
                f10 = ((1.0f - f11) * this.$animatedValue) + f11;
            } else {
                f10 = this.$disappearProgress;
            }
            Float fBoxFloat = Boxing.boxFloat(f10);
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
        return ((EmptyMessagePanel$getDisappearingEmptyMessagePanelWithAnimation$1$2$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
