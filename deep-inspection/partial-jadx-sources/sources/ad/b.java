package ad;

import com.honeyspace.ui.common.Outcome;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;
import um.f;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f392e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ FlowCollector f393h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Throwable f394i;

    public b(Continuation continuation) {
        super(3, continuation);
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        b bVar = new b((Continuation) obj3);
        bVar.f393h = (FlowCollector) obj;
        bVar.f394i = (Throwable) obj2;
        return bVar.invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f392e;
        if (i6 == 0) {
            uh.a.l0(obj);
            FlowCollector flowCollector = this.f393h;
            Outcome outcomeFailure = Outcome.Companion.failure(this.f394i);
            this.f393h = null;
            this.f392e = 1;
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
