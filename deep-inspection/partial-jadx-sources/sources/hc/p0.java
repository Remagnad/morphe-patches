package hc;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class p0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ HotseatCellLayout f13426e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p0(HotseatCellLayout hotseatCellLayout, Continuation continuation) {
        super(2, continuation);
        this.f13426e = hotseatCellLayout;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new p0(this.f13426e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        p0 p0Var = (p0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        p0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HotseatCellLayout hotseatCellLayout = this.f13426e;
        LogTagBuildersKt.info(hotseatCellLayout, "first onDraw()");
        hotseatCellLayout.y(false);
        return mm.n.f17980a;
    }
}
