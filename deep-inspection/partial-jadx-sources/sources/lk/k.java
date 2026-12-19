package lk;

import com.honeyspace.ui.common.Outcome;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Outcome.Companion f17227e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f17228h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f17229i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ t f17230j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(t tVar, Continuation continuation) {
        super(2, continuation);
        this.f17230j = tVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        k kVar = new k(this.f17230j, continuation);
        kVar.f17229i = obj;
        return kVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0078 A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        Outcome.Companion companion;
        FlowCollector flowCollector2;
        Outcome outcomeSuccess;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17228h;
        if (i6 != 0) {
            if (i6 == 1) {
                FlowCollector flowCollector3 = (FlowCollector) this.f17229i;
                uh.a.l0(obj);
                flowCollector = flowCollector3;
            } else if (i6 == 2) {
                companion = this.f17227e;
                flowCollector2 = (FlowCollector) this.f17229i;
                uh.a.l0(obj);
                outcomeSuccess = companion.success(obj);
                this.f17229i = null;
                this.f17227e = null;
                this.f17228h = 3;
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
        flowCollector = (FlowCollector) this.f17229i;
        Outcome outcomeStart$default = Outcome.Companion.start$default(Outcome.Companion, 0, false, 3, null);
        this.f17229i = flowCollector;
        this.f17228h = 1;
        if (flowCollector.emit(outcomeStart$default, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        companion = Outcome.Companion;
        this.f17229i = flowCollector;
        this.f17227e = companion;
        this.f17228h = 2;
        t tVar = this.f17230j;
        tVar.getClass();
        Object objWithContext = BuildersKt.withContext(tVar.f17270p, new r(tVar, null), this);
        if (objWithContext == coroutine_suspended) {
            return coroutine_suspended;
        }
        flowCollector2 = flowCollector;
        obj = objWithContext;
        outcomeSuccess = companion.success(obj);
        this.f17229i = null;
        this.f17227e = null;
        this.f17228h = 3;
        if (flowCollector2.emit(outcomeSuccess, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
