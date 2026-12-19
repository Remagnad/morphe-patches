package lk;

import com.honeyspace.ui.common.Outcome;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Outcome.Companion f17188e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f17189h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f17190i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ t f17191j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(t tVar, Continuation continuation) {
        super(2, continuation);
        this.f17191j = tVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b bVar = new b(this.f17191j, continuation);
        bVar.f17190i = obj;
        return bVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:21:0x007e A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        Outcome.Companion companion;
        FlowCollector flowCollector2;
        Outcome outcomeSuccess;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17189h;
        if (i6 != 0) {
            if (i6 == 1) {
                FlowCollector flowCollector3 = (FlowCollector) this.f17190i;
                uh.a.l0(obj);
                flowCollector = flowCollector3;
            } else if (i6 == 2) {
                companion = this.f17188e;
                flowCollector2 = (FlowCollector) this.f17190i;
                uh.a.l0(obj);
                outcomeSuccess = companion.success(nm.m.W0((Iterable) obj));
                this.f17190i = null;
                this.f17188e = null;
                this.f17189h = 3;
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
        flowCollector = (FlowCollector) this.f17190i;
        Outcome outcomeStart$default = Outcome.Companion.start$default(Outcome.Companion, 0, false, 3, null);
        this.f17190i = flowCollector;
        this.f17189h = 1;
        if (flowCollector.emit(outcomeStart$default, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        companion = Outcome.Companion;
        this.f17190i = flowCollector;
        this.f17188e = companion;
        this.f17189h = 2;
        t tVar = this.f17191j;
        tVar.getClass();
        Object objWithContext = BuildersKt.withContext(tVar.f17270p, new m(tVar, null), this);
        if (objWithContext == coroutine_suspended) {
            return coroutine_suspended;
        }
        flowCollector2 = flowCollector;
        obj = objWithContext;
        outcomeSuccess = companion.success(nm.m.W0((Iterable) obj));
        this.f17190i = null;
        this.f17188e = null;
        this.f17189h = 3;
        if (flowCollector2.emit(outcomeSuccess, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
