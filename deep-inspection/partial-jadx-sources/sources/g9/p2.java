package g9;

import android.util.Log;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class p2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11935e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f11936h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ q2 f11937i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p2(q2 q2Var, Continuation continuation) {
        super(2, continuation);
        this.f11937i = q2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        p2 p2Var = new p2(this.f11937i, continuation);
        p2Var.f11936h = obj;
        return p2Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((p2) create((ProducerScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:31:0x0096 A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        ProducerScope producerScope;
        f9.y1 y1Var;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f11935e;
        q2 q2Var = this.f11937i;
        if (i6 != 0) {
            if (i6 != 1) {
                if (i6 != 2) {
                    if (i6 == 3) {
                        producerScope = (ProducerScope) this.f11936h;
                        uh.a.l0(obj);
                        y1Var = f9.y1.f10792n;
                        this.f11936h = null;
                        this.f11935e = 4;
                        if (ProduceKt.awaitClose(producerScope, y1Var, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    } else if (i6 != 4) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                }
                uh.a.l0(obj);
            } else {
                producerScope = (ProducerScope) this.f11936h;
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        ProducerScope producerScope2 = (ProducerScope) this.f11936h;
        Flow flowTake = FlowKt.take(q2Var.f11949k.b(), 1);
        this.f11936h = producerScope2;
        this.f11935e = 1;
        Object objFirstOrNull = FlowKt.firstOrNull(flowTake, this);
        if (objFirstOrNull == coroutine_suspended) {
            return coroutine_suspended;
        }
        producerScope = producerScope2;
        obj = objFirstOrNull;
        Boolean bool = (Boolean) obj;
        if (bool != null ? bool.booleanValue() : false) {
            f9.l0 l0Var = q2Var.f11949k;
            String str = q2Var.f11733h;
            o2 o2Var = new o2(producerScope, q2Var);
            this.f11936h = producerScope;
            this.f11935e = 3;
            if (l0Var.c(str, o2Var, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            y1Var = f9.y1.f10792n;
            this.f11936h = null;
            this.f11935e = 4;
            if (ProduceKt.awaitClose(producerScope, y1Var, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            Log.i(q2Var.f11950l, "netflix not connected");
            producerScope.mo204trySendJP2dKIU(null);
            f9.y1 y1Var2 = f9.y1.f10791m;
            this.f11936h = null;
            this.f11935e = 2;
            if (ProduceKt.awaitClose(producerScope, y1Var2, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return mm.n.f17980a;
    }
}
