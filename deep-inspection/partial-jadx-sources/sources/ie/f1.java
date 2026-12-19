package ie;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class f1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ q1 f14360e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f1(q1 q1Var, Continuation continuation) {
        super(2, continuation);
        this.f14360e = q1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f1(this.f14360e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f1 f1Var = (f1) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        f1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        f fVar = this.f14360e.B;
        if (fVar != null) {
            fVar.e();
            return mm.n.f17980a;
        }
        gi.k.Z("recentsView");
        throw null;
    }
}
