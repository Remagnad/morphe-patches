package f9;

import android.util.Log;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.FlowKt__CollectionKt;
import kotlinx.coroutines.flow.FlowKt__MergeKt;

/* JADX INFO: loaded from: classes.dex */
public final class m1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public FlowCollector f10646e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f10647h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f10648i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f10649j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ p1 f10650k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m1(p1 p1Var, Continuation continuation) {
        super(2, continuation);
        this.f10650k = p1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        m1 m1Var = new m1(this.f10650k, continuation);
        m1Var.f10649j = obj;
        return m1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((m1) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        long jA;
        Flow flow;
        long j10;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f10648i;
        p1 p1Var = this.f10650k;
        if (i6 != 0) {
            if (i6 == 1) {
                jA = this.f10647h;
                flowCollector = this.f10646e;
                flow = (Flow) this.f10649j;
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                j10 = this.f10647h;
                uh.a.l0(obj);
            }
            Log.i(p1Var.getTAG(), "getActiveSearchableList: takes ".concat(en.a.f(en.e.a(j10))));
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        flowCollector = (FlowCollector) this.f10649j;
        jA = en.d.a();
        Log.i(p1Var.getTAG(), "getActiveSearchableList: start");
        Flow flowFlatMapMerge$default = FlowKt__MergeKt.flatMapMerge$default(FlowKt.asFlow(p1Var.getCandidateSearchableList().values()), 0, new l1(p1Var, null), 1, null);
        this.f10649j = flowFlatMapMerge$default;
        this.f10646e = flowCollector;
        this.f10647h = jA;
        this.f10648i = 1;
        Object list$default = FlowKt__CollectionKt.toList$default(flowFlatMapMerge$default, null, this, 1, null);
        if (list$default == coroutine_suspended) {
            return coroutine_suspended;
        }
        flow = flowFlatMapMerge$default;
        obj = list$default;
        this.f10649j = flow;
        this.f10646e = null;
        this.f10647h = jA;
        this.f10648i = 2;
        if (flowCollector.emit(obj, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        j10 = jA;
        Log.i(p1Var.getTAG(), "getActiveSearchableList: takes ".concat(en.a.f(en.e.a(j10))));
        return mm.n.f17980a;
    }
}
