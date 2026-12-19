package com.honeyspace.gesture.datasource;

import com.honeyspace.gesture.entity.ExtraDisplayInfo;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.gesture.datasource.ExtraDisplaySource$info$2", f = "ExtraDisplaySource.kt", i = {}, l = {116}, m = "invokeSuspend", n = {}, s = {})
public final class ExtraDisplaySource$info$2 extends SuspendLambda implements e {
    private /* synthetic */ Object L$0;
    int label;
    final /* synthetic */ ExtraDisplaySource this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ExtraDisplaySource$info$2(ExtraDisplaySource extraDisplaySource, Continuation<? super ExtraDisplaySource$info$2> continuation) {
        super(2, continuation);
        this.this$0 = extraDisplaySource;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        ExtraDisplaySource$info$2 extraDisplaySource$info$2 = new ExtraDisplaySource$info$2(this.this$0, continuation);
        extraDisplaySource$info$2.L$0 = obj;
        return extraDisplaySource$info$2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            FlowCollector flowCollector = (FlowCollector) this.L$0;
            ExtraDisplayInfo extraDisplayInfoLoadInfo = this.this$0.loadInfo();
            this.label = 1;
            if (flowCollector.emit(extraDisplayInfoLoadInfo, this) == coroutine_suspended) {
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
    public final Object invoke(FlowCollector<? super ExtraDisplayInfo> flowCollector, Continuation<? super n> continuation) {
        return ((ExtraDisplaySource$info$2) create(flowCollector, continuation)).invokeSuspend(n.f17980a);
    }
}
