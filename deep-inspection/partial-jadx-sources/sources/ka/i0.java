package ka;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class i0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f16273e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ga.c f16274h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ y1 f16275i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i0(ga.c cVar, y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16274h = cVar;
        this.f16275i = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        i0 i0Var = new i0(this.f16274h, this.f16275i, continuation);
        i0Var.f16273e = ((Boolean) obj).booleanValue();
        return i0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        i0 i0Var = (i0) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        i0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        if (!this.f16273e) {
            ga.c cVar = this.f16274h;
            cVar.f12092h.getFrViewModel().loadComplete();
            StateFlow<Integer> currentPage = cVar.f12092h.getFrViewModel().getCurrentPage();
            y1 y1Var = this.f16275i;
            FlowKt.launchIn(FlowKt.onEach(currentPage, new h0(y1Var, null)), y1Var.getHoneyPotScope());
            if (!y1Var.j()) {
                y1Var.h().H0(y1Var.getContext());
            }
        }
        return mm.n.f17980a;
    }
}
