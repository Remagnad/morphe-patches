package lj;

import com.honeyspace.ui.common.Outcome;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Outcome.Companion f17130e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f17131h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f17132i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ m f17133j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f17134k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(m mVar, int i6, Continuation continuation) {
        super(2, continuation);
        this.f17133j = mVar;
        this.f17134k = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        c cVar = new c(this.f17133j, this.f17134k, continuation);
        cVar.f17132i = obj;
        return cVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:21:0x007a A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        Outcome.Companion companion;
        FlowCollector flowCollector2;
        Outcome outcomeSuccess;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17131h;
        if (i6 != 0) {
            if (i6 == 1) {
                FlowCollector flowCollector3 = (FlowCollector) this.f17132i;
                uh.a.l0(obj);
                flowCollector = flowCollector3;
            } else if (i6 == 2) {
                companion = this.f17130e;
                flowCollector2 = (FlowCollector) this.f17132i;
                uh.a.l0(obj);
                outcomeSuccess = companion.success(obj);
                this.f17132i = null;
                this.f17130e = null;
                this.f17131h = 3;
                if (flowCollector2.emit(outcomeSuccess, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }
        uh.a.l0(obj);
        flowCollector = (FlowCollector) this.f17132i;
        Outcome outcomeStart$default = Outcome.Companion.start$default(Outcome.Companion, 0, false, 3, null);
        this.f17132i = flowCollector;
        this.f17131h = 1;
        if (flowCollector.emit(outcomeStart$default, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        companion = Outcome.Companion;
        this.f17132i = flowCollector;
        this.f17130e = companion;
        this.f17131h = 2;
        m mVar = this.f17133j;
        mVar.getClass();
        Object objWithContext = BuildersKt.withContext(mVar.f17184m, new b(mVar, this.f17134k, null), this);
        if (objWithContext == coroutine_suspended) {
            return coroutine_suspended;
        }
        flowCollector2 = flowCollector;
        obj = objWithContext;
        outcomeSuccess = companion.success(obj);
        this.f17132i = null;
        this.f17130e = null;
        this.f17131h = 3;
        if (flowCollector2.emit(outcomeSuccess, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return n.f17980a;
    }
}
