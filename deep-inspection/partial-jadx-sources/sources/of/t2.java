package of;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class t2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ float f19275e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19276h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t2(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19276h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        t2 t2Var = new t2(this.f19276h, continuation);
        t2Var.f19275e = ((Number) obj).floatValue();
        return t2Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        t2 t2Var = (t2) create(Float.valueOf(((Number) obj).floatValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        t2Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f19276h.f().updateCellLayoutScale(this.f19275e);
        return mm.n.f17980a;
    }
}
