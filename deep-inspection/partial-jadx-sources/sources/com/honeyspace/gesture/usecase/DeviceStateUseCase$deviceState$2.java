package com.honeyspace.gesture.usecase;

import com.honeyspace.gesture.entity.DeviceState;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.gesture.usecase.DeviceStateUseCase$deviceState$2", f = "DeviceStateUseCase.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
public final class DeviceStateUseCase$deviceState$2 extends SuspendLambda implements e {
    int label;
    final /* synthetic */ DeviceStateUseCase this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DeviceStateUseCase$deviceState$2(DeviceStateUseCase deviceStateUseCase, Continuation<? super DeviceStateUseCase$deviceState$2> continuation) {
        super(2, continuation);
        this.this$0 = deviceStateUseCase;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        return new DeviceStateUseCase$deviceState$2(this.this$0, continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        a.l0(obj);
        this.this$0.navigationRepository.loadNaviMode();
        this.this$0.navigationRepository.loadNaviSize();
        this.this$0.displayRepository.loadInfo();
        this.this$0.displayRepository.loadExtraInfo();
        return n.f17980a;
    }

    @Override // um.e
    public final Object invoke(FlowCollector<? super DeviceState> flowCollector, Continuation<? super n> continuation) {
        return ((DeviceStateUseCase$deviceState$2) create(flowCollector, continuation)).invokeSuspend(n.f17980a);
    }
}
