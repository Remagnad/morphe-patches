package hb;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ i0 f13100e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ cb.n f13101h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(cb.n nVar, i0 i0Var, Continuation continuation) {
        super(2, continuation);
        this.f13100e = i0Var;
        this.f13101h = nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new j(this.f13101h, this.f13100e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        j jVar = (j) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        jVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        i0 i0Var = this.f13100e;
        String strD0 = i0Var.d0();
        StringBuilder sb2 = new StringBuilder("Package shortcut removed: ");
        cb.n nVar = this.f13101h;
        sb2.append(nVar);
        sb2.append(" ");
        sb2.append(strD0);
        LogTagBuildersKt.info(i0Var, sb2.toString());
        i0Var.f13071j.remove(nVar);
        i0Var.R().c(nVar, "shortcut changed");
        i0.Z0(i0Var, uh.a.O(nVar));
        return mm.n.f17980a;
    }
}
