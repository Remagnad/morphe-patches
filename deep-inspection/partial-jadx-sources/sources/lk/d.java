package lk;

import com.honeyspace.ui.common.Outcome;
import java.util.concurrent.CopyOnWriteArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public t f17195e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f17196h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f17197i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ t f17198j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(t tVar, Continuation continuation) {
        super(2, continuation);
        this.f17198j = tVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        d dVar = new d(this.f17198j, continuation);
        dVar.f17197i = obj;
        return dVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:21:0x008a A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        FlowCollector flowCollector2;
        t tVar;
        Outcome outcomeSuccess;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17196h;
        t tVar2 = this.f17198j;
        if (i6 != 0) {
            if (i6 == 1) {
                FlowCollector flowCollector3 = (FlowCollector) this.f17197i;
                uh.a.l0(obj);
                flowCollector = flowCollector3;
            } else if (i6 == 2) {
                tVar = this.f17195e;
                flowCollector2 = (FlowCollector) this.f17197i;
                uh.a.l0(obj);
                tVar.f17272r = (CopyOnWriteArrayList) obj;
                nm.k.w0(tVar2.f17272r, tVar2.f17275u);
                outcomeSuccess = Outcome.Companion.success(nm.m.W0(tVar2.f17272r));
                this.f17197i = null;
                this.f17195e = null;
                this.f17196h = 3;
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
        flowCollector = (FlowCollector) this.f17197i;
        Outcome outcomeStart$default = Outcome.Companion.start$default(Outcome.Companion, 0, false, 3, null);
        this.f17197i = flowCollector;
        this.f17196h = 1;
        if (flowCollector.emit(outcomeStart$default, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        this.f17197i = flowCollector;
        this.f17195e = tVar2;
        this.f17196h = 2;
        tVar2.getClass();
        Object objWithContext = BuildersKt.withContext(tVar2.f17270p, new n(tVar2, null), this);
        if (objWithContext == coroutine_suspended) {
            return coroutine_suspended;
        }
        flowCollector2 = flowCollector;
        obj = objWithContext;
        tVar = tVar2;
        tVar.f17272r = (CopyOnWriteArrayList) obj;
        nm.k.w0(tVar2.f17272r, tVar2.f17275u);
        outcomeSuccess = Outcome.Companion.success(nm.m.W0(tVar2.f17272r));
        this.f17197i = null;
        this.f17195e = null;
        this.f17196h = 3;
        if (flowCollector2.emit(outcomeSuccess, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
