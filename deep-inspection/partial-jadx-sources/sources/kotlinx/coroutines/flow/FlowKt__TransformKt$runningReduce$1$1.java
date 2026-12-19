package kotlinx.coroutines.flow;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.flow.internal.NullSurrogateKt;
import mm.n;
import uh.a;
import um.f;

/* JADX INFO: loaded from: classes2.dex */
public final class FlowKt__TransformKt$runningReduce$1$1<T> implements FlowCollector {
    final /* synthetic */ z $accumulator;
    final /* synthetic */ f $operation;
    final /* synthetic */ FlowCollector<T> $this_unsafeFlow;

    /* JADX WARN: Multi-variable type inference failed */
    public FlowKt__TransformKt$runningReduce$1$1(z zVar, f fVar, FlowCollector<? super T> flowCollector) {
        this.$accumulator = zVar;
        this.$operation = fVar;
        this.$this_unsafeFlow = flowCollector;
    }

    /* JADX WARN: Code duplicated, block: B:26:0x0078 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(T t10, Continuation<? super n> continuation) {
        FlowKt__TransformKt$runningReduce$1$1$emit$1 flowKt__TransformKt$runningReduce$1$1$emit$1;
        z zVar;
        FlowKt__TransformKt$runningReduce$1$1<T> flowKt__TransformKt$runningReduce$1$1;
        z zVar2;
        FlowCollector<T> flowCollector;
        Object obj;
        if (continuation instanceof FlowKt__TransformKt$runningReduce$1$1$emit$1) {
            flowKt__TransformKt$runningReduce$1$1$emit$1 = (FlowKt__TransformKt$runningReduce$1$1$emit$1) continuation;
            int i6 = flowKt__TransformKt$runningReduce$1$1$emit$1.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                flowKt__TransformKt$runningReduce$1$1$emit$1.label = i6 - Integer.MIN_VALUE;
            } else {
                flowKt__TransformKt$runningReduce$1$1$emit$1 = new FlowKt__TransformKt$runningReduce$1$1$emit$1(this, continuation);
            }
        } else {
            flowKt__TransformKt$runningReduce$1$1$emit$1 = new FlowKt__TransformKt$runningReduce$1$1$emit$1(this, continuation);
        }
        Object obj2 = flowKt__TransformKt$runningReduce$1$1$emit$1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = flowKt__TransformKt$runningReduce$1$1$emit$1.label;
        if (i10 != 0) {
            if (i10 == 1) {
                zVar2 = (z) flowKt__TransformKt$runningReduce$1$1$emit$1.L$1;
                flowKt__TransformKt$runningReduce$1$1 = (FlowKt__TransformKt$runningReduce$1$1) flowKt__TransformKt$runningReduce$1$1$emit$1.L$0;
                a.l0(obj2);
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj2);
            }
            return n.f17980a;
        }
        a.l0(obj2);
        zVar = this.$accumulator;
        Object obj3 = zVar.f16619e;
        if (obj3 != NullSurrogateKt.NULL) {
            f fVar = this.$operation;
            flowKt__TransformKt$runningReduce$1$1$emit$1.L$0 = this;
            flowKt__TransformKt$runningReduce$1$1$emit$1.L$1 = zVar;
            flowKt__TransformKt$runningReduce$1$1$emit$1.label = 1;
            Object objInvoke = fVar.invoke(obj3, t10, flowKt__TransformKt$runningReduce$1$1$emit$1);
            if (objInvoke == coroutine_suspended) {
                return coroutine_suspended;
            }
            flowKt__TransformKt$runningReduce$1$1 = this;
            zVar2 = zVar;
            obj2 = objInvoke;
        }
        zVar.f16619e = t10;
        flowCollector = this.$this_unsafeFlow;
        obj = this.$accumulator.f16619e;
        flowKt__TransformKt$runningReduce$1$1$emit$1.L$0 = null;
        flowKt__TransformKt$runningReduce$1$1$emit$1.L$1 = null;
        flowKt__TransformKt$runningReduce$1$1$emit$1.label = 2;
        if (flowCollector.emit((T) obj, flowKt__TransformKt$runningReduce$1$1$emit$1) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return n.f17980a;
        Object obj4 = obj2;
        zVar = zVar2;
        this = flowKt__TransformKt$runningReduce$1$1;
        t10 = (T) obj4;
        zVar.f16619e = t10;
        flowCollector = this.$this_unsafeFlow;
        obj = this.$accumulator.f16619e;
        flowKt__TransformKt$runningReduce$1$1$emit$1.L$0 = null;
        flowKt__TransformKt$runningReduce$1$1$emit$1.L$1 = null;
        flowKt__TransformKt$runningReduce$1$1$emit$1.label = 2;
        if (flowCollector.emit((T) obj, flowKt__TransformKt$runningReduce$1$1$emit$1) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return n.f17980a;
    }
}
