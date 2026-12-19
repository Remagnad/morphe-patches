package sk;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.Outcome;
import com.samsung.app.honeyspace.edge.fromrecent.viewmodel.FromRecentViewModel;
import gi.k;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f22607e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FromRecentViewModel f22608h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(FromRecentViewModel fromRecentViewModel, Continuation continuation) {
        super(2, continuation);
        this.f22608h = fromRecentViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        a aVar = new a(this.f22608h, continuation);
        aVar.f22607e = obj;
        return aVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        a aVar = (a) create((Outcome) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        aVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object value;
        Object value2;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Outcome outcome = (Outcome) this.f22607e;
        if (!(outcome instanceof Outcome.Start)) {
            boolean z2 = outcome instanceof Outcome.Progress;
            FromRecentViewModel fromRecentViewModel = this.f22608h;
            if (z2) {
                Object data = ((Outcome.Progress) outcome).getData();
                k.k(data, "null cannot be cast to non-null type kotlin.collections.List<com.samsung.app.honeyspace.edge.fromrecent.entity.FromRecentItem>");
                List list = (List) data;
                MutableStateFlow mutableStateFlow = fromRecentViewModel.f8026l;
                do {
                    value2 = mutableStateFlow.getValue();
                } while (!mutableStateFlow.compareAndSet(value2, list));
            } else if (outcome instanceof Outcome.Success) {
                Object data2 = ((Outcome.Success) outcome).getData();
                k.k(data2, "null cannot be cast to non-null type kotlin.collections.List<com.samsung.app.honeyspace.edge.fromrecent.entity.FromRecentItem>");
                List list2 = (List) data2;
                MutableStateFlow mutableStateFlow2 = fromRecentViewModel.f8026l;
                do {
                    value = mutableStateFlow2.getValue();
                } while (!mutableStateFlow2.compareAndSet(value, list2));
            } else if (outcome instanceof Outcome.Failure) {
                LogTagBuildersKt.errorInfo(fromRecentViewModel, "load fail.. " + ((Outcome.Failure) outcome).getE());
            } else {
                boolean z3 = outcome instanceof Outcome.PartialComplete;
            }
        }
        return n.f17980a;
    }
}
