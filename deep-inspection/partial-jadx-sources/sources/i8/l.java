package i8;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class l extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f14153e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o f14154h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(o oVar, Continuation continuation) {
        super(2, continuation);
        this.f14154h = oVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        l lVar = new l(this.f14154h, continuation);
        lVar.f14153e = obj;
        return lVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        l lVar = (l) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        lVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f14153e;
        boolean z2 = num != null && num.intValue() == 1;
        o oVar = this.f14154h;
        oVar.G = z2;
        if (oVar.G) {
            oVar.f14170r = null;
        } else {
            oVar.o(true, false);
        }
        return mm.n.f17980a;
    }
}
