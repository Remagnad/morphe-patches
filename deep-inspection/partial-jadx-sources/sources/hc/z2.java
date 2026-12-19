package hc;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class z2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ k3 f13584e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z2(k3 k3Var, Continuation continuation) {
        super(2, continuation);
        this.f13584e = k3Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new z2(this.f13584e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        z2 z2Var = (z2) create((mm.n) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        z2Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        k3 k3Var = this.f13584e;
        LogTagBuildersKt.info(k3Var, "reset icon cache");
        k3Var.refresh(1);
        return mm.n.f17980a;
    }
}
