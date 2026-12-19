package u9;

import androidx.fragment.app.y;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class m extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23760e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ c f23761h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ o f23762i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(c cVar, o oVar, Continuation continuation) {
        super(2, continuation);
        this.f23761h = cVar;
        this.f23762i = oVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new m(this.f23761h, this.f23762i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((m) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23760e;
        if (i6 == 0) {
            uh.a.l0(obj);
            c cVar = this.f23761h;
            StateFlow stateFlow = cVar.B;
            if (stateFlow == null) {
                return mm.n.f17980a;
            }
            k2.d dVar = new k2.d(3, this.f23762i, cVar);
            this.f23760e = 1;
            if (stateFlow.collect(dVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        throw new y();
    }
}
