package eb;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class d0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ o0 f9326e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d0(o0 o0Var, Continuation continuation) {
        super(2, continuation);
        this.f9326e = o0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d0(this.f9326e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        d0 d0Var = (d0) create((mm.n) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        d0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        u1 u1Var = this.f9326e.p().f9613h;
        if (u1Var != null) {
            u1Var.t(true);
        }
        return mm.n.f17980a;
    }
}
