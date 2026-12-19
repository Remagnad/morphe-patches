package hb;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ cb.n f13044e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i0 f13045h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(cb.n nVar, i0 i0Var, Continuation continuation) {
        super(2, continuation);
        this.f13044e = nVar;
        this.f13045h = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f13044e, this.f13045h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f fVar = (f) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        fVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        i0 i0Var = this.f13045h;
        boolean zP0 = i0Var.P0();
        cb.n nVar = this.f13044e;
        nVar.h(zP0);
        i0Var.f13071j.add(nVar);
        LogTagBuildersKt.info(i0Var, "load progress: " + nVar + " " + i0Var.d0());
        return mm.n.f17980a;
    }
}
