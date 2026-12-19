package aj;

import com.honeyspace.ui.common.Outcome;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class f implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ FlowCollector f471e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n f472h;

    public f(FlowCollector flowCollector, n nVar) {
        this.f471e = flowCollector;
        this.f472h = nVar;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        Object objEmit = this.f471e.emit(Outcome.Companion.success(this.f472h.f505k.getItem((ui.i) obj)), continuation);
        return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : mm.n.f17980a;
    }
}
