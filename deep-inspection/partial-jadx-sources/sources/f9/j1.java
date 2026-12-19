package f9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes.dex */
public final class j1 implements Flow {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f10583e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Flow f10584h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ p1 f10585i;

    public /* synthetic */ j1(Flow flow, p1 p1Var, int i6) {
        this.f10583e = i6;
        this.f10584h = flow;
        this.f10585i = p1Var;
    }

    @Override // kotlinx.coroutines.flow.Flow
    public final Object collect(FlowCollector flowCollector, Continuation continuation) {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f10583e;
        Flow flow = this.f10584h;
        p1 p1Var = this.f10585i;
        switch (i6) {
            case 0:
                Object objCollect = flow.collect(new i1(flowCollector, p1Var, 0), continuation);
                return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : nVar;
            default:
                Object objCollect2 = flow.collect(new i1(flowCollector, p1Var, 1), continuation);
                return objCollect2 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect2 : nVar;
        }
    }
}
