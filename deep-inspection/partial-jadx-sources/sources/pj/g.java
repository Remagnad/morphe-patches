package pj;

import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.Outcome;
import com.samsung.app.honeyspace.edge.appsedge.ui.setting.viewmodel.AvailableListViewModel;
import gi.k;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f20404e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AvailableListViewModel f20405h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(AvailableListViewModel availableListViewModel, Continuation continuation) {
        super(2, continuation);
        this.f20405h = availableListViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        g gVar = new g(this.f20405h, continuation);
        gVar.f20404e = obj;
        return gVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g) create((Outcome) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0050  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean z2;
        MutableStateFlow mutableStateFlow;
        Object value;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Outcome outcome = (Outcome) this.f20404e;
        boolean z3 = outcome instanceof Outcome.Start;
        n nVar = n.f17980a;
        if (!z3) {
            boolean z9 = outcome instanceof Outcome.Success;
            AvailableListViewModel availableListViewModel = this.f20405h;
            if (z9) {
                com.honeyspace.ui.common.widget.a aVar = availableListViewModel.F;
                if (aVar != null) {
                    availableListViewModel.f7804y.setValue(Boolean.FALSE);
                    availableListViewModel.E.removeCallbacks(aVar);
                    availableListViewModel.F = null;
                }
                Object data = ((Outcome.Success) outcome).getData();
                k.k(data, "null cannot be cast to non-null type kotlin.collections.List<com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem>");
                List list = (List) data;
                CharSequence charSequence = (CharSequence) availableListViewModel.f7799s.getValue();
                if (charSequence == null) {
                    z2 = false;
                } else {
                    if (charSequence.length() > 0) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                }
                MutableLiveData mutableLiveData = availableListViewModel.A;
                if (!z2 || !list.isEmpty()) {
                    mutableLiveData.setValue(Boxing.boxBoolean(false));
                } else {
                    if (k.d(mutableLiveData.getValue(), Boxing.boxBoolean(true))) {
                        return nVar;
                    }
                    mutableLiveData.setValue(Boxing.boxBoolean(true));
                }
                LogTagBuildersKt.info(availableListViewModel, "Available list update");
                do {
                    mutableStateFlow = availableListViewModel.f7795o;
                    value = mutableStateFlow.getValue();
                } while (!mutableStateFlow.compareAndSet(value, list));
            } else if (outcome instanceof Outcome.Failure) {
                LogTagBuildersKt.errorInfo(availableListViewModel, "load fail.. " + ((Outcome.Failure) outcome).getE());
            } else if (!(outcome instanceof Outcome.Progress)) {
                boolean z10 = outcome instanceof Outcome.PartialComplete;
            }
        }
        return nVar;
    }
}
