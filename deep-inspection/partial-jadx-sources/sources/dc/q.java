package dc;

import android.app.SemActivityTaskManager;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f8739e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f8740h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ r f8741i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(r rVar, Continuation continuation) {
        super(2, continuation);
        this.f8741i = rVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        q qVar = new q(this.f8741i, continuation);
        qVar.f8740h = obj;
        return qVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((q) create((ProducerScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f8739e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ProducerScope producerScope = (ProducerScope) this.f8740h;
            p pVar = new p(this.f8741i, producerScope, 0);
            SemActivityTaskManager.getInstance().registerTaskChangeCallback(pVar);
            o oVar = new o(0, pVar);
            this.f8739e = 1;
            if (ProduceKt.awaitClose(producerScope, oVar, this) == coroutine_suspended) {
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
