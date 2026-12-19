package aj;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.Outcome;
import f3.l0;
import g1.r;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f473e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f474h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ n f475i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f476j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(n nVar, int i6, Continuation continuation) {
        super(2, continuation);
        this.f475i = nVar;
        this.f476j = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        g gVar = new g(this.f475i, this.f476j, continuation);
        gVar.f474h = obj;
        return gVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:21:0x00a7 A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        Outcome outcomeLoading$default;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f473e;
        int i10 = this.f476j;
        n nVar = this.f475i;
        if (i6 != 0) {
            if (i6 == 1) {
                flowCollector = (FlowCollector) this.f474h;
                uh.a.l0(obj);
            } else if (i6 == 2) {
                flowCollector = (FlowCollector) this.f474h;
                uh.a.l0(obj);
                outcomeLoading$default = Outcome.Companion.loading$default(Outcome.Companion, null, 1, null);
                this.f474h = null;
                this.f473e = 3;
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
        FlowCollector flowCollector2 = (FlowCollector) this.f474h;
        LogTagBuildersKt.info(nVar, "getFolderItem : id=" + i10);
        Outcome outcomeStart$default = Outcome.Companion.start$default(Outcome.Companion, 0, false, 3, null);
        this.f474h = flowCollector2;
        this.f473e = 1;
        if (flowCollector2.emit(outcomeStart$default, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        flowCollector = flowCollector2;
        ui.h hVar = (ui.h) nVar.f504j;
        hVar.getClass();
        l0 l0VarY = l0.Y(1, "SELECT * FROM item WHERE type == 2 AND id == ?");
        l0VarY.x(1, i10);
        Flow flowDistinctUntilChanged = FlowKt.distinctUntilChanged(gi.k.s(hVar.f24117a, new String[]{ParserConstants.TAG_ITEM}, new ui.e(hVar, l0VarY, 4)), r.f11530p);
        f fVar = new f(flowCollector, nVar);
        this.f474h = flowCollector;
        this.f473e = 2;
        if (flowDistinctUntilChanged.collect(fVar, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        outcomeLoading$default = Outcome.Companion.loading$default(Outcome.Companion, null, 1, null);
        this.f474h = null;
        this.f473e = 3;
        if (flowCollector.emit(outcomeLoading$default, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
