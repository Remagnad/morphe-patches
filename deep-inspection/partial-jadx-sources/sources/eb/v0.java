package eb;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class v0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ w0 f9590e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v0(w0 w0Var, Continuation continuation) {
        super(2, continuation);
        this.f9590e = w0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new v0(this.f9590e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        v0 v0Var = (v0) create((mm.n) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        v0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        w0 w0Var = this.f9590e;
        LogTagBuildersKt.info(w0Var, "dismiss by close external folder");
        w0Var.dismiss();
        return mm.n.f17980a;
    }
}
