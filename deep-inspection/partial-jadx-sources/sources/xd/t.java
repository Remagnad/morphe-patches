package xd;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ r0 f25584e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(r0 r0Var, Continuation continuation) {
        super(2, continuation);
        this.f25584e = r0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new t(this.f25584e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        t tVar = (t) create((mm.n) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        tVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        r0 r0Var = this.f25584e;
        LogTagBuildersKt.info(r0Var, "reset icon cache");
        r0Var.refresh(1);
        return mm.n.f17980a;
    }
}
