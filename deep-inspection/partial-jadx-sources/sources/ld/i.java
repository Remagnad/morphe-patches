package ld;

import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f16864e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ j f16865h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(j jVar, Continuation continuation) {
        super(2, continuation);
        this.f16865h = jVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        i iVar = new i(this.f16865h, continuation);
        iVar.f16864e = obj;
        return iVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        i iVar = (i) create((Integer) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        iVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        int iIntValue;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f16864e;
        j jVar = this.f16865h;
        if (jVar.f16871o && jVar.f16870n) {
            k.k(num, "null cannot be cast to non-null type kotlin.Int");
            iIntValue = num.intValue();
        } else {
            iIntValue = jVar.f16872p;
        }
        jVar.f16873q = iIntValue;
        return n.f17980a;
    }
}
