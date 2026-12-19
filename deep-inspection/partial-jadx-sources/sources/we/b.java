package we;

import android.app.SemActivityTaskManager;
import dc.o;
import dc.p;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25011e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f25012h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ c f25013i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(c cVar, Continuation continuation) {
        super(2, continuation);
        this.f25013i = cVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b bVar = new b(this.f25013i, continuation);
        bVar.f25012h = obj;
        return bVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b) create((ProducerScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f25011e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ProducerScope producerScope = (ProducerScope) this.f25012h;
            p pVar = new p(this.f25013i, producerScope, 1);
            SemActivityTaskManager.getInstance().registerTaskChangeCallback(pVar);
            o oVar = new o(2, pVar);
            this.f25011e = 1;
            if (ProduceKt.awaitClose(producerScope, oVar, this) == coroutine_suspended) {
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
