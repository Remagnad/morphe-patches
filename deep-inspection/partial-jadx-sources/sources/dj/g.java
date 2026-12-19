package dj;

import com.honeyspace.ui.common.Outcome;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends SuspendLambda implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f8973e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ FlowCollector f8974h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Throwable f8975i;

    public g(Continuation continuation) {
        super(3, continuation);
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        g gVar = new g((Continuation) obj3);
        gVar.f8974h = (FlowCollector) obj;
        gVar.f8975i = (Throwable) obj2;
        return gVar.invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f8973e;
        if (i6 == 0) {
            uh.a.l0(obj);
            FlowCollector flowCollector = this.f8974h;
            Outcome outcomeFailure = Outcome.Companion.failure(this.f8975i);
            this.f8974h = null;
            this.f8973e = 1;
            if (flowCollector.emit(outcomeFailure, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
