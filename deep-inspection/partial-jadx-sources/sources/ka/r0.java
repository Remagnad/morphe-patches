package ka;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class r0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ float f16356e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16357h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r0(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16357h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        r0 r0Var = new r0(this.f16357h, continuation);
        r0Var.f16356e = ((Number) obj).floatValue();
        return r0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        r0 r0Var = (r0) create(Float.valueOf(((Number) obj).floatValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        r0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        float f10 = this.f16356e;
        ga.c cVar = this.f16357h.f16424v;
        if (cVar != null) {
            cVar.f12092h.d(f10, false);
            return mm.n.f17980a;
        }
        gi.k.Z("applistContainerBinding");
        throw null;
    }
}
