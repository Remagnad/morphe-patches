package g1;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes.dex */
public final class w implements Flow {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11542e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Flow f11543h;

    public /* synthetic */ w(Flow flow, int i6) {
        this.f11542e = i6;
        this.f11543h = flow;
    }

    @Override // kotlinx.coroutines.flow.Flow
    public final Object collect(FlowCollector flowCollector, Continuation continuation) {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f11542e;
        Flow flow = this.f11543h;
        switch (i6) {
            case 0:
                Object objCollect = flow.collect(new v(flowCollector, 0), continuation);
                return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : nVar;
            case 1:
                Object objCollect2 = flow.collect(new v(flowCollector, 1), continuation);
                return objCollect2 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect2 : nVar;
            case 2:
                Object objCollect3 = flow.collect(new v(flowCollector, 2), continuation);
                return objCollect3 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect3 : nVar;
            case 3:
                Object objCollect4 = flow.collect(new v(flowCollector, 3), continuation);
                return objCollect4 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect4 : nVar;
            case 4:
                Object objCollect5 = flow.collect(new v(flowCollector, 4), continuation);
                return objCollect5 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect5 : nVar;
            case 5:
                Object objCollect6 = flow.collect(new v(flowCollector, 5), continuation);
                return objCollect6 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect6 : nVar;
            case 6:
                Object objCollect7 = flow.collect(new v(flowCollector, 6), continuation);
                return objCollect7 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect7 : nVar;
            case 7:
                Object objCollect8 = flow.collect(new v(flowCollector, 7), continuation);
                return objCollect8 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect8 : nVar;
            case 8:
                Object objCollect9 = flow.collect(new v(flowCollector, 8), continuation);
                return objCollect9 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect9 : nVar;
            case 9:
                Object objCollect10 = flow.collect(new v(flowCollector, 9), continuation);
                return objCollect10 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect10 : nVar;
            default:
                Object objCollect11 = flow.collect(new v(flowCollector, 10), continuation);
                return objCollect11 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect11 : nVar;
        }
    }
}
