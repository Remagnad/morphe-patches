package kotlinx.coroutines.flow;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.jvm.internal.x;
import mm.n;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
public final class FlowKt__LimitKt$take$2$1<T> implements FlowCollector {
    final /* synthetic */ x $consumed;
    final /* synthetic */ int $count;
    final /* synthetic */ FlowCollector<T> $this_unsafeFlow;

    /* JADX WARN: Multi-variable type inference failed */
    public FlowKt__LimitKt$take$2$1(x xVar, int i6, FlowCollector<? super T> flowCollector) {
        this.$consumed = xVar;
        this.$count = i6;
        this.$this_unsafeFlow = flowCollector;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(T t10, Continuation<? super n> continuation) {
        FlowKt__LimitKt$take$2$1$emit$1 flowKt__LimitKt$take$2$1$emit$1;
        if (continuation instanceof FlowKt__LimitKt$take$2$1$emit$1) {
            flowKt__LimitKt$take$2$1$emit$1 = (FlowKt__LimitKt$take$2$1$emit$1) continuation;
            int i6 = flowKt__LimitKt$take$2$1$emit$1.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                flowKt__LimitKt$take$2$1$emit$1.label = i6 - Integer.MIN_VALUE;
            } else {
                flowKt__LimitKt$take$2$1$emit$1 = new FlowKt__LimitKt$take$2$1$emit$1(this, continuation);
            }
        } else {
            flowKt__LimitKt$take$2$1$emit$1 = new FlowKt__LimitKt$take$2$1$emit$1(this, continuation);
        }
        Object obj = flowKt__LimitKt$take$2$1$emit$1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = flowKt__LimitKt$take$2$1$emit$1.label;
        n nVar = n.f17980a;
        if (i10 != 0) {
            if (i10 == 1) {
                a.l0(obj);
            }
            if (i10 == 2) {
                a.l0(obj);
            }
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        a.l0(obj);
        x xVar = this.$consumed;
        int i11 = xVar.f16617e + 1;
        xVar.f16617e = i11;
        if (i11 < this.$count) {
            FlowCollector<T> flowCollector = this.$this_unsafeFlow;
            flowKt__LimitKt$take$2$1$emit$1.label = 1;
            return flowCollector.emit(t10, flowKt__LimitKt$take$2$1$emit$1) == coroutine_suspended ? coroutine_suspended : nVar;
        }
        FlowCollector<T> flowCollector2 = this.$this_unsafeFlow;
        flowKt__LimitKt$take$2$1$emit$1.label = 2;
        return FlowKt__LimitKt.emitAbort$FlowKt__LimitKt(flowCollector2, t10, flowKt__LimitKt$take$2$1$emit$1) == coroutine_suspended ? coroutine_suspended : nVar;
    }
}
