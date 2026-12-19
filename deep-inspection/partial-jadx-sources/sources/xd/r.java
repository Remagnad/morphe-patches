package xd;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ r0 f25560e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(r0 r0Var, Continuation continuation) {
        super(2, continuation);
        this.f25560e = r0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new r(this.f25560e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        r rVar = (r) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        rVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        r0 r0Var = this.f25560e;
        r0Var.m();
        r0.s(r0Var, 0, false, 63);
        r0Var.r();
        return mm.n.f17980a;
    }
}
