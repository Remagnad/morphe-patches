package yi;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f26122e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i f26123h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(i iVar, Continuation continuation) {
        super(2, continuation);
        this.f26123h = iVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        a aVar = new a(this.f26123h, continuation);
        aVar.f26122e = obj;
        return aVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        a aVar = (a) create((bj.c) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        aVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        bj.c cVar = (bj.c) this.f26122e;
        i iVar = this.f26123h;
        if (iVar.p().i()) {
            if (cVar.f3859a) {
                i.F(iVar, i.E);
            } else {
                if (cVar.f3860b) {
                    i.F(iVar, i.D);
                } else {
                    iVar.p().g();
                    iVar.doOnStateChangeEnd(i.D);
                    iVar.G().dismiss();
                }
                um.a aVar = iVar.A;
                if (aVar != null) {
                    aVar.mo181invoke();
                }
            }
        }
        return n.f17980a;
    }
}
