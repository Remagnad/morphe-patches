package pb;

import com.honeyspace.ui.honeypots.history.viewmodel.HistoryViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ HistoryViewModel f19947e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(HistoryViewModel historyViewModel, Continuation continuation) {
        super(2, continuation);
        this.f19947e = historyViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e(this.f19947e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e eVar = (e) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        n nVar = n.f17980a;
        eVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f19947e.f6860r.setValue(new g("Update"));
        return n.f17980a;
    }
}
