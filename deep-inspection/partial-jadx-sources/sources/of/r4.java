package of;

import android.os.Bundle;
import android.view.View;
import com.honeyspace.sdk.source.entity.AccessibilityMoveItemData;
import com.honeyspace.sdk.source.entity.MoveItemFrom;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchAction;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchEvent;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class r4 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19250e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19251h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r4(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19251h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        r4 r4Var = new r4(this.f19251h, continuation);
        r4Var.f19250e = obj;
        return r4Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        r4 r4Var = (r4) create((mm.f) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        r4Var.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        View iconView;
        View iconView2;
        View iconView3;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        mm.f fVar = (mm.f) this.f19250e;
        WorkspaceFastRecyclerView workspaceFastRecyclerView = this.f19251h.H;
        if (workspaceFastRecyclerView == null) {
            gi.k.Z("workspaceFastRecyclerView");
            throw null;
        }
        FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter = workspaceFastRecyclerView.getAdapter();
        if (adapter != null) {
            UniversalSwitchAction universalSwitchAction = adapter.getUniversalSwitchAction();
            if (((AccessibilityMoveItemData) fVar.f17966e).getSender() == MoveItemFrom.HOTSEAT) {
                Object obj2 = fVar.f17967h;
                String string = ((Bundle) obj2).getString(UniversalSwitchEvent.KEY_ACTION_MENU, "");
                if (string != null) {
                    int iHashCode = string.hashCode();
                    Object obj3 = fVar.f17966e;
                    switch (iHashCode) {
                        case -1881281404:
                            if (string.equals(UniversalSwitchEvent.ACTION_REMOVE)) {
                                universalSwitchAction.removeItem(((AccessibilityMoveItemData) obj3).getIconView());
                            }
                            break;
                        case -1597612940:
                            if (string.equals(UniversalSwitchEvent.ACTION_ADD_TO_FOLDER) && (iconView = ((AccessibilityMoveItemData) obj3).getIconView()) != null) {
                                universalSwitchAction.addToFolder(iconView, ((Bundle) obj2).getInt("X"), ((Bundle) obj2).getInt("Y"), true);
                            }
                            break;
                        case -822008559:
                            if (string.equals(UniversalSwitchEvent.ACTION_CREATE_FOLDER) && (iconView2 = ((AccessibilityMoveItemData) obj3).getIconView()) != null) {
                                universalSwitchAction.createFolder(iconView2, ((Bundle) obj2).getInt("X"), ((Bundle) obj2).getInt("Y"), true);
                            }
                            break;
                        case -410352052:
                            if (string.equals(UniversalSwitchEvent.ACTION_MOVE_THIS)) {
                                universalSwitchAction.checkPosition(((AccessibilityMoveItemData) obj3).getIconView(), (Bundle) obj2);
                            }
                            break;
                        case 2104194:
                            if (string.equals(UniversalSwitchEvent.ACTION_MOVE_DONE) && (iconView3 = ((AccessibilityMoveItemData) obj3).getIconView()) != null) {
                                universalSwitchAction.moveItem(iconView3, ((Bundle) obj2).getInt("X"), ((Bundle) obj2).getInt("Y"), true);
                            }
                            break;
                    }
                }
            }
        }
        return mm.n.f17980a;
    }
}
