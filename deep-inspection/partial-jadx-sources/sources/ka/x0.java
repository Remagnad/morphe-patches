package ka;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class x0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f16399e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16400h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x0(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16400h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        x0 x0Var = new x0(this.f16400h, continuation);
        x0Var.f16399e = obj;
        return x0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        x0 x0Var = (x0) create((ha.e) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        x0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        ha.e eVar = (ha.e) this.f16399e;
        ga.c cVar = this.f16400h.f16424v;
        if (cVar == null) {
            gi.k.Z("applistContainerBinding");
            throw null;
        }
        cVar.f12092h.snapToPage(eVar.d(), 0);
        return mm.n.f17980a;
    }
}
