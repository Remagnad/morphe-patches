package hc;

import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class c3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ k3 f13233e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ mm.f f13234h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c3(k3 k3Var, mm.f fVar, Continuation continuation) {
        super(2, continuation);
        this.f13233e = k3Var;
        this.f13234h = fVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c3(this.f13233e, this.f13234h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        c3 c3Var = (c3) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        c3Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        RunningTaskViewModel runningTaskViewModelD = this.f13233e.d();
        mm.f fVar = this.f13234h;
        String str = (String) fVar.f17966e;
        int iIntValue = ((Number) fVar.f17967h).intValue();
        runningTaskViewModelD.getClass();
        gi.k.m(str, "pn");
        runningTaskViewModelD.f7038v.removeIf(new com.honeyspace.ui.common.widget.d(15, new jc.r1(iIntValue, 0, str)));
        runningTaskViewModelD.g();
        return mm.n.f17980a;
    }
}
