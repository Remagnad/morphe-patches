package qd;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ h f20853e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(h hVar, Continuation continuation) {
        super(2, continuation);
        this.f20853e = hVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c(this.f20853e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        c cVar = (c) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        n nVar = n.f17980a;
        cVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f20853e.c(false);
        return n.f17980a;
    }
}
