package pb;

import com.honeyspace.ui.honeypots.history.viewmodel.HistoryViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ HistoryViewModel f19951e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ String f19952h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(HistoryViewModel historyViewModel, String str, Continuation continuation) {
        super(2, continuation);
        this.f19951e = historyViewModel;
        this.f19952h = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new i(this.f19951e, this.f19952h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        i iVar = (i) create((CoroutineScope) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        iVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HistoryViewModel historyViewModel = this.f19951e;
        historyViewModel.f6862t.setValue(Boxing.boxBoolean(false));
        historyViewModel.f6860r.setValue(new g(this.f19952h));
        return n.f17980a;
    }
}
