package ab;

import com.honeyspace.ui.common.Outcome;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends SuspendLambda implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f309e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ FlowCollector f310h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Throwable f311i;

    public c(Continuation continuation) {
        super(3, continuation);
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        c cVar = new c((Continuation) obj3);
        cVar.f310h = (FlowCollector) obj;
        cVar.f311i = (Throwable) obj2;
        return cVar.invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f309e;
        if (i6 == 0) {
            uh.a.l0(obj);
            FlowCollector flowCollector = this.f310h;
            Outcome outcomeFailure = Outcome.Companion.failure(this.f311i);
            this.f310h = null;
            this.f309e = 1;
            if (flowCollector.emit(outcomeFailure, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return n.f17980a;
    }
}
