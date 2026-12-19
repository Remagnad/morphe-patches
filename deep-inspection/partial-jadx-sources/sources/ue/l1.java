package ue;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class l1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ um.c f23911e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.z f23912h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l1(um.c cVar, kotlin.jvm.internal.z zVar, Continuation continuation) {
        super(2, continuation);
        this.f23911e = cVar;
        this.f23912h = zVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new l1(this.f23911e, this.f23912h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        l1 l1Var = (l1) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        l1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f23911e.invoke(this.f23912h.f16619e);
        return mm.n.f17980a;
    }
}
