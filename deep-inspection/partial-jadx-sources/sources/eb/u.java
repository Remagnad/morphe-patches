package eb;

import com.honeyspace.sdk.source.entity.AccessibilityMoveItemData;
import com.honeyspace.sdk.source.entity.MoveItemFrom;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator;
import com.honeyspace.ui.common.accessibility.CustomAction;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderFRView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class u extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f9571e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o0 f9572h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(o0 o0Var, Continuation continuation) {
        super(2, continuation);
        this.f9572h = o0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        u uVar = new u(this.f9572h, continuation);
        uVar.f9571e = obj;
        return uVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        u uVar = (u) create((AccessibilityMoveItemData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        uVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        OpenFolderFRView openFolderFRView;
        CellLayout currentCellLayout;
        AccessibilityMoveOperator accessibilityMoveOperator;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        AccessibilityMoveItemData accessibilityMoveItemData = (AccessibilityMoveItemData) this.f9571e;
        o0 o0Var = this.f9572h;
        u1 u1Var = o0Var.p().f9613h;
        if (u1Var != null && (openFolderFRView = u1Var.getOpenFolderFRView()) != null && (currentCellLayout = openFolderFRView.getCurrentCellLayout(openFolderFRView.getCurrentPage())) != null && !accessibilityMoveItemData.isStart() && o0Var.getAccessibilityUtils().isMoveMode() && accessibilityMoveItemData.getSender() == MoveItemFrom.OHTER && (accessibilityMoveOperator = currentCellLayout.getAccessibilityMoveOperator()) != null) {
            accessibilityMoveOperator.endMoveItem(CustomAction.EndReason.ETC);
        }
        return mm.n.f17980a;
    }
}
