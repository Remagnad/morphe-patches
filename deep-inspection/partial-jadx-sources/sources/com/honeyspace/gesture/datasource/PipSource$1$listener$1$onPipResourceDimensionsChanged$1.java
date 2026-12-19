package com.honeyspace.gesture.datasource;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.gesture.datasource.PipSource$1$listener$1$onPipResourceDimensionsChanged$1", f = "PipSource.kt", i = {}, l = {53, 54}, m = "invokeSuspend", n = {}, s = {})
public final class PipSource$1$listener$1$onPipResourceDimensionsChanged$1 extends SuspendLambda implements e {
    final /* synthetic */ int $cornerRadius;
    final /* synthetic */ int $shadowRadius;
    int label;
    final /* synthetic */ PipSource this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public PipSource$1$listener$1$onPipResourceDimensionsChanged$1(PipSource pipSource, int i6, int i10, Continuation<? super PipSource$1$listener$1$onPipResourceDimensionsChanged$1> continuation) {
        super(2, continuation);
        this.this$0 = pipSource;
        this.$cornerRadius = i6;
        this.$shadowRadius = i10;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new PipSource$1$listener$1$onPipResourceDimensionsChanged$1(this.this$0, this.$cornerRadius, this.$shadowRadius, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }
        uh.a.l0(obj);
        MutableStateFlow mutableStateFlow = this.this$0._cornerRadius;
        Integer numBoxInt = Boxing.boxInt(this.$cornerRadius);
        this.label = 1;
        if (mutableStateFlow.emit(numBoxInt, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        MutableStateFlow mutableStateFlow2 = this.this$0._shadowRadius;
        Integer numBoxInt2 = Boxing.boxInt(this.$shadowRadius);
        this.label = 2;
        if (mutableStateFlow2.emit(numBoxInt2, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
        return ((PipSource$1$listener$1$onPipResourceDimensionsChanged$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
