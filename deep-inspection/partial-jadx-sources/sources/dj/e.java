package dj;

import com.honeyspace.ui.common.Outcome;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class e implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ FlowCollector f8968e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y f8969h;

    public e(FlowCollector flowCollector, y yVar) {
        this.f8968e = flowCollector;
        this.f8969h = yVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // kotlinx.coroutines.flow.FlowCollector
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final Object emit(List list, Continuation continuation) {
        d dVar;
        FlowCollector flowCollector;
        Outcome.Companion companion;
        if (continuation instanceof d) {
            dVar = (d) continuation;
            int i6 = dVar.f8967k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                dVar.f8967k = i6 - Integer.MIN_VALUE;
            } else {
                dVar = new d(this, continuation);
            }
        } else {
            dVar = new d(this, continuation);
        }
        Object obj = dVar.f8965i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = dVar.f8967k;
        if (i10 != 0) {
            if (i10 == 1) {
                companion = dVar.f8964h;
                flowCollector = dVar.f8963e;
                uh.a.l0(obj);
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        Outcome.Companion companion2 = Outcome.Companion;
        ArrayList arrayListX0 = nm.m.X0(list);
        FlowCollector flowCollector2 = this.f8968e;
        dVar.f8963e = flowCollector2;
        dVar.f8964h = companion2;
        dVar.f8967k = 1;
        y yVar = this.f8969h;
        yVar.getClass();
        Object objWithContext = BuildersKt.withContext(yVar.f9084t, new t(yVar, arrayListX0, null), dVar);
        if (objWithContext == coroutine_suspended) {
            return coroutine_suspended;
        }
        flowCollector = flowCollector2;
        obj = objWithContext;
        companion = companion2;
        Outcome outcomeSuccess = companion.success(obj);
        dVar.f8963e = null;
        dVar.f8964h = null;
        dVar.f8967k = 2;
        if (flowCollector.emit(outcomeSuccess, dVar) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
