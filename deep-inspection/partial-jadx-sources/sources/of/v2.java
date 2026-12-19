package of;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class v2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f19314e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ kf.m f19315h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v2(kf.m mVar, Continuation continuation) {
        super(2, continuation);
        this.f19315h = mVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        v2 v2Var = new v2(this.f19315h, continuation);
        v2Var.f19314e = ((Number) obj).intValue();
        return v2Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        v2 v2Var = (v2) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        v2Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f19315h.f16525j.setPageSpacing(this.f19314e);
        return mm.n.f17980a;
    }
}
