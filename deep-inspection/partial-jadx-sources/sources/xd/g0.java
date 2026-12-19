package xd;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class g0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f25500e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ r0 f25501h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g0(r0 r0Var, Continuation continuation) {
        super(2, continuation);
        this.f25501h = r0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        g0 g0Var = new g0(this.f25501h, continuation);
        g0Var.f25500e = obj;
        return g0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        g0 g0Var = (g0) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        g0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f25500e;
        if (num != null) {
            int iIntValue = num.intValue();
            r0 r0Var = this.f25501h;
            if (iIntValue != r0Var.O) {
                r0Var.o();
                r0Var.O = iIntValue;
            }
        }
        return mm.n.f17980a;
    }
}
