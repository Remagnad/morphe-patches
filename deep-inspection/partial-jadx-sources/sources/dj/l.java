package dj;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.Outcome;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Outcome.Companion f8996e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f8997h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f8998i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ y f8999j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(y yVar, Continuation continuation) {
        super(2, continuation);
        this.f8999j = yVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        l lVar = new l(this.f8999j, continuation);
        lVar.f8998i = obj;
        return lVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((l) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0073 A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        Outcome.Companion companion;
        FlowCollector flowCollector2;
        Outcome outcomeSuccess;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f8997h;
        y yVar = this.f8999j;
        if (i6 != 0) {
            if (i6 == 1) {
                FlowCollector flowCollector3 = (FlowCollector) this.f8998i;
                uh.a.l0(obj);
                flowCollector = flowCollector3;
            } else if (i6 == 2) {
                companion = this.f8996e;
                flowCollector2 = (FlowCollector) this.f8998i;
                uh.a.l0(obj);
                outcomeSuccess = companion.success(obj);
                this.f8998i = null;
                this.f8996e = null;
                this.f8997h = 3;
                if (flowCollector2.emit(outcomeSuccess, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        flowCollector = (FlowCollector) this.f8998i;
        LogTagBuildersKt.info(yVar, "getRecentItems");
        Outcome outcomeStart$default = Outcome.Companion.start$default(Outcome.Companion, 0, false, 3, null);
        this.f8998i = flowCollector;
        this.f8997h = 1;
        if (flowCollector.emit(outcomeStart$default, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        companion = Outcome.Companion;
        this.f8998i = flowCollector;
        this.f8996e = companion;
        this.f8997h = 2;
        Object objA = y.a(yVar, this);
        if (objA == coroutine_suspended) {
            return coroutine_suspended;
        }
        flowCollector2 = flowCollector;
        obj = objA;
        outcomeSuccess = companion.success(obj);
        this.f8998i = null;
        this.f8996e = null;
        this.f8997h = 3;
        if (flowCollector2.emit(outcomeSuccess, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
