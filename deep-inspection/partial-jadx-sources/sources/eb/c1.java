package eb;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class c1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f9304e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ h1 f9305h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c1(h1 h1Var, Continuation continuation) {
        super(2, continuation);
        this.f9305h = h1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        c1 c1Var = new c1(this.f9305h, continuation);
        c1Var.f9304e = ((Number) obj).intValue();
        return c1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        c1 c1Var = (c1) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        c1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f9304e;
        h1 h1Var = this.f9305h;
        if (h1Var.n().f13069i == i6 && !h1Var.n().f13074k0) {
            h1Var.m();
            j8.m0.h(h1Var.f9503n, false, new b1(h1Var, 2));
            h1Var.n().f13074k0 = true;
        }
        return mm.n.f17980a;
    }
}
