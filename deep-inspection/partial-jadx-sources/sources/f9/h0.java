package f9;

import android.os.Handler;
import android.util.Log;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes.dex */
public final class h0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f10554e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f10555h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ l0 f10556i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h0(l0 l0Var, Continuation continuation) {
        super(2, continuation);
        this.f10556i = l0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        h0 h0Var = new h0(this.f10556i, continuation);
        h0Var.f10555h = obj;
        return h0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h0) create((ProducerScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f10554e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ProducerScope producerScope = (ProducerScope) this.f10555h;
            l0 l0Var = this.f10556i;
            l0Var.f10634s = producerScope;
            Handler handler = l0Var.f10632q;
            androidx.activity.b bVar = l0Var.f10633r;
            handler.removeCallbacks(bVar);
            handler.postDelayed(bVar, l0Var.f10625j);
            if (l0Var.f10631p != 0) {
                l0Var.a();
                Log.d(l0Var.f10617b, "connectService - new binding and awaitClose - " + l0Var.f10631p);
                q.a aVar = q.a.H;
                this.f10554e = 1;
                if (ProduceKt.awaitClose(producerScope, aVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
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
