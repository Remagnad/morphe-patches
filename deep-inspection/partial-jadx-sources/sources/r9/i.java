package r9;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class i extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f21403e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n f21404h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(n nVar, Continuation continuation) {
        super(2, continuation);
        this.f21404h = nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        i iVar = new i(this.f21404h, continuation);
        iVar.f21403e = ((Boolean) obj).booleanValue();
        return iVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        i iVar = (i) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        iVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f21403e;
        n nVar = this.f21404h;
        nVar.q(z2);
        LogTagBuildersKt.info(nVar, "flow current mode : ".concat(i4.e.C(nVar.J)));
        return mm.n.f17980a;
    }
}
