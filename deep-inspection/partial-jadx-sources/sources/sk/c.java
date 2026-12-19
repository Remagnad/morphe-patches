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
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f22611e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FromRecentViewModel f22612h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(FromRecentViewModel fromRecentViewModel, Continuation continuation) {
        super(2, continuation);
        this.f22612h = fromRecentViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        c cVar = new c(this.f22612h, continuation);
        cVar.f22611e = obj;
        return cVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        c cVar = (c) create((Outcome) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        cVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object value;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Outcome outcome = (Outcome) this.f22611e;
        if (!(outcome instanceof Outcome.Start)) {
            boolean z2 = outcome instanceof Outcome.Success;
            FromRecentViewModel fromRecentViewModel = this.f22612h;
            if (z2) {
                Object data = ((Outcome.Success) outcome).getData();
                k.k(data, "null cannot be cast to non-null type kotlin.collections.List<com.samsung.app.honeyspace.edge.fromrecent.entity.FromRecentItem>");
                List list = (List) data;
                MutableStateFlow mutableStateFlow = fromRecentViewModel.f8030p;
                do {
                    value = mutableStateFlow.getValue();
                } while (!mutableStateFlow.compareAndSet(value, list));
            } else if (outcome instanceof Outcome.Failure) {
                LogTagBuildersKt.errorInfo(fromRecentViewModel, "load fail.. " + ((Outcome.Failure) outcome).getE());
            } else if (!(outcome instanceof Outcome.Progress)) {
                boolean z3 = outcome instanceof Outcome.PartialComplete;
            }
        }
        return n.f17980a;
    }
}
