package g9;

import android.util.Log;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class h0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11767e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ k0 f11768h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ v f11769i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h0(k0 k0Var, v vVar, Continuation continuation) {
        super(2, continuation);
        this.f11768h = k0Var;
        this.f11769i = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h0(this.f11768h, this.f11769i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f11767e;
        k0 k0Var = this.f11768h;
        if (i6 == 0) {
            uh.a.l0(obj);
            k0Var.getClass();
            Flow flowTake = FlowKt.take(FlowKt.callbackFlow(new j0(k0Var, this.f11769i, null)), 1);
            this.f11767e = 1;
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
        Log.d(k0Var.f11809l, "queryImpl: " + w0Var);
        return w0Var;
    }
}
