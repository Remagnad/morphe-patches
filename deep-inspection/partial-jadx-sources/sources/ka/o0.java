package ka;

import com.honeyspace.sdk.source.entity.AccessibilityMoveItemData;
import com.honeyspace.sdk.source.entity.MoveItemFrom;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator;
import com.honeyspace.ui.common.accessibility.CustomAction;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistFastRecyclerView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class o0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f16316e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16317h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o0(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16317h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        o0 o0Var = new o0(this.f16317h, continuation);
        o0Var.f16316e = obj;
        return o0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        o0 o0Var = (o0) create((AccessibilityMoveItemData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        o0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        AccessibilityMoveOperator accessibilityMoveOperator;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        AccessibilityMoveItemData accessibilityMoveItemData = (AccessibilityMoveItemData) this.f16316e;
        if (!accessibilityMoveItemData.isStart()) {
            y1 y1Var = this.f16317h;
            if (y1Var.getAccessibilityUtils().isMoveMode() && accessibilityMoveItemData.getSender() == MoveItemFrom.OHTER) {
                ApplistFastRecyclerView applistFastRecyclerView = y1Var.A;
                if (applistFastRecyclerView == null) {
                    gi.k.Z("applistFastRecyclerView");
                    throw null;
                }
                if (applistFastRecyclerView == null) {
                    gi.k.Z("applistFastRecyclerView");
                    throw null;
                }
                CellLayout currentCellLayout = applistFastRecyclerView.getCurrentCellLayout(applistFastRecyclerView.getCurrentPage());
                if (currentCellLayout != null && (accessibilityMoveOperator = currentCellLayout.getAccessibilityMoveOperator()) != null) {
                    accessibilityMoveOperator.endMoveItem(CustomAction.EndReason.ETC);
                }
            }
        }
        return mm.n.f17980a;
    }
}
