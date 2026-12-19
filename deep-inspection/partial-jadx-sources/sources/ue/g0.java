package ue;

import java.util.function.Consumer;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class g0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Consumer f23854e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g0(Consumer consumer, Continuation continuation) {
        super(2, continuation);
        this.f23854e = consumer;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new g0(this.f23854e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        g0 g0Var = (g0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        g0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f23854e.accept(Boxing.boxBoolean(true));
        return mm.n.f17980a;
    }
}
