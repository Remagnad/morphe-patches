package ld;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f16862e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ j f16863h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(j jVar, Continuation continuation) {
        super(2, continuation);
        this.f16863h = jVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        h hVar = new h(this.f16863h, continuation);
        hVar.f16862e = obj;
        return hVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        h hVar = (h) create((Integer) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        hVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f16862e;
        boolean z2 = false;
        boolean z3 = num != null && num.intValue() == 1;
        j jVar = this.f16863h;
        jVar.f16870n = z3;
        if (jVar.f16871o && jVar.f16870n) {
            z2 = true;
        }
        j.e(jVar, z2);
        return n.f17980a;
    }
}
