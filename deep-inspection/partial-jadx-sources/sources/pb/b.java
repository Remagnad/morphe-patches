package pb;

import com.honeyspace.ui.honeypots.history.viewmodel.HistoryViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f19942e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HistoryViewModel f19943h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(HistoryViewModel historyViewModel, Continuation continuation) {
        super(2, continuation);
        this.f19943h = historyViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b bVar = new b(this.f19943h, continuation);
        bVar.f19942e = ((Number) obj).intValue();
        return bVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        b bVar = (b) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        n nVar = n.f17980a;
        bVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        if (this.f19942e == 1) {
            HistoryViewModel historyViewModel = this.f19943h;
            if (historyViewModel.A) {
                historyViewModel.A = false;
                historyViewModel.d("TaskBarFirstLoad", 0L);
            } else {
                HistoryViewModel.e(historyViewModel, 200L, null, 2);
            }
        }
        return n.f17980a;
    }
}
