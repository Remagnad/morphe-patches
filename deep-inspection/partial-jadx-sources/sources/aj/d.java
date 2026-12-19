package aj;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.Outcome;
import f3.l0;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f464e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f465h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ n f466i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f467j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(n nVar, int i6, Continuation continuation) {
        super(2, continuation);
        this.f466i = nVar;
        this.f467j = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        d dVar = new d(this.f466i, this.f467j, continuation);
        dVar.f465h = obj;
        return dVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:21:0x00a5 A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        Outcome outcomeLoading$default;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f464e;
        int i10 = this.f467j;
        n nVar = this.f466i;
        if (i6 != 0) {
            if (i6 == 1) {
                flowCollector = (FlowCollector) this.f465h;
                uh.a.l0(obj);
            } else if (i6 == 2) {
                flowCollector = (FlowCollector) this.f465h;
                uh.a.l0(obj);
                outcomeLoading$default = Outcome.Companion.loading$default(Outcome.Companion, null, 1, null);
                this.f465h = null;
                this.f464e = 3;
                if (flowCollector.emit(outcomeLoading$default, this) == coroutine_suspended) {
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
        FlowCollector flowCollector2 = (FlowCollector) this.f465h;
        LogTagBuildersKt.info(nVar, "getFolderChildItems : id=" + i10);
        Outcome outcomeStart$default = Outcome.Companion.start$default(Outcome.Companion, 0, false, 3, null);
        this.f465h = flowCollector2;
        this.f464e = 1;
        if (flowCollector2.emit(outcomeStart$default, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        flowCollector = flowCollector2;
        ui.h hVar = (ui.h) nVar.f504j;
        hVar.getClass();
        l0 l0VarY = l0.Y(1, "SELECT * FROM item WHERE container_id == ? ORDER BY position");
        l0VarY.x(1, i10);
        Flow flowDistinctUntilChanged = FlowKt.distinctUntilChanged(gi.k.s(hVar.f24117a, new String[]{ParserConstants.TAG_ITEM}, new ui.e(hVar, l0VarY, 6)));
        c cVar = new c(flowCollector, nVar);
        this.f465h = flowCollector;
        this.f464e = 2;
        if (flowDistinctUntilChanged.collect(cVar, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        outcomeLoading$default = Outcome.Companion.loading$default(Outcome.Companion, null, 1, null);
        this.f465h = null;
        this.f464e = 3;
        if (flowCollector.emit(outcomeLoading$default, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
