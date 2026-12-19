package pb;

import com.honeyspace.ui.honeypots.history.viewmodel.HistoryViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ HistoryViewModel f19946e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(HistoryViewModel historyViewModel, Continuation continuation) {
        super(2, continuation);
        this.f19946e = historyViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d(this.f19946e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        d dVar = (d) create((Integer) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        dVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HistoryViewModel.e(this.f19946e, 0L, null, 3);
        return n.f17980a;
    }
}
