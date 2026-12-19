package g9;

import android.util.Log;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class n2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11902e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ q2 f11903h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n2(q2 q2Var, Continuation continuation) {
        super(2, continuation);
        this.f11903h = q2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n2(this.f11903h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n2) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f11902e;
        q2 q2Var = this.f11903h;
        if (i6 == 0) {
            uh.a.l0(obj);
            q2Var.getClass();
            Flow flowTake = FlowKt.take(FlowKt.callbackFlow(new p2(q2Var, null)), 1);
            this.f11902e = 1;
            obj = FlowKt.firstOrNull(flowTake, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        c9.w0 w0Var = (c9.w0) obj;
        Log.d(q2Var.f11950l, "queryImpl: " + w0Var);
        return w0Var;
    }
}
