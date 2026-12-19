package hc;

import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class a3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ k3 f13201e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a3(k3 k3Var, Continuation continuation) {
        super(2, continuation);
        this.f13201e = k3Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new a3(this.f13201e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        a3 a3Var = (a3) create((mm.n) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        a3Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        k3 k3Var = this.f13201e;
        k3Var.c((List) k3Var.d().B.getValue(), true);
        return mm.n.f17980a;
    }
}
