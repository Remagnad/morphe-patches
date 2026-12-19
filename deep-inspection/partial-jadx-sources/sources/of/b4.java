package of;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class b4 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f18960e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f18961h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b4(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f18961h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b4 b4Var = new b4(this.f18961h, continuation);
        b4Var.f18960e = ((Number) obj).intValue();
        return b4Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        b4 b4Var = (b4) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        b4Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f18961h.k().C0(this.f18960e, "reorder by delete page");
        return mm.n.f17980a;
    }
}
