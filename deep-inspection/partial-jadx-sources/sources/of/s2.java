package of;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class s2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f19260e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ kf.m f19261h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s2(kf.m mVar, Continuation continuation) {
        super(2, continuation);
        this.f19261h = mVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        s2 s2Var = new s2(this.f19261h, continuation);
        s2Var.f19260e = ((Number) obj).intValue();
        return s2Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        s2 s2Var = (s2) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        s2Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f19261h.f16525j.u(this.f19260e);
        return mm.n.f17980a;
    }
}
