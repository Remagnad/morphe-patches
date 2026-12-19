package of;

import com.honeyspace.common.log.LogTag;
import com.honeyspace.ui.honeypots.workspace.presentation.DeletePageLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class i implements Flow {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19094e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Flow f19095h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ LogTag f19096i;

    public /* synthetic */ i(Flow flow, LogTag logTag, int i6) {
        this.f19094e = i6;
        this.f19095h = flow;
        this.f19096i = logTag;
    }

    @Override // kotlinx.coroutines.flow.Flow
    public final Object collect(FlowCollector flowCollector, Continuation continuation) {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f19094e;
        Flow flow = this.f19095h;
        LogTag logTag = this.f19096i;
        switch (i6) {
            case 0:
                Object objCollect = flow.collect(new k2.d(9, flowCollector, (DeletePageLayout) logTag), continuation);
                return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : nVar;
            default:
                Object objCollect2 = flow.collect(new dj.i(flowCollector, (dj.y) logTag), continuation);
                return objCollect2 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect2 : nVar;
        }
    }
}
