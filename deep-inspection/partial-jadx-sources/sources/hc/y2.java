package hc;

import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.common.taskbar.LayoutAdjustInfo;
import com.honeyspace.ui.common.taskbar.LayoutAdjustable;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class y2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ k3 f13577e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y2(k3 k3Var, Continuation continuation) {
        super(2, continuation);
        this.f13577e = k3Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new y2(this.f13577e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        y2 y2Var = (y2) create((List) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        y2Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        k3 k3Var = this.f13577e;
        MutableStateFlow state = HoneySharedDataKt.getState(k3Var.f13371m, "HotseatCount");
        gi.k.j(state);
        boolean z2 = ((Number) state.getValue()).intValue() + ((List) k3Var.d().B.getValue()).size() > ((Number) k3Var.d().H.getValue()).intValue();
        if ((k3Var.f13375q.isAnimationAvailable() || ((Boolean) k3Var.d().f7041z.getValue()).booleanValue()) && ((Boolean) k3Var.d().f7041z.getValue()).booleanValue() == z2) {
            k3Var.f();
        } else {
            Honey parent = k3Var.getParent();
            gi.k.k(parent, "null cannot be cast to non-null type com.honeyspace.ui.common.taskbar.LayoutAdjustable");
            ((LayoutAdjustable) parent).adjustLayout(new LayoutAdjustInfo(((List) k3Var.d().B.getValue()).size(), ((Number) k3Var.d().H.getValue()).intValue(), z2));
        }
        return mm.n.f17980a;
    }
}
