package of;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class n4 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ b5 f19207e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n4(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19207e = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n4(this.f19207e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        n4 n4Var = (n4) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        n4Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f19207e.k().z("recents close");
        return mm.n.f17980a;
    }
}
