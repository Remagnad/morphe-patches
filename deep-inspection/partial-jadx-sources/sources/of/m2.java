package of;

import android.content.ComponentName;
import android.content.Context;
import android.graphics.Point;
import android.graphics.Rect;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.transition.SearchableView;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchAction;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchEvent;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import com.honeyspace.ui.common.widget.SpannableView;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class m2 implements UniversalSwitchAction {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final mm.j f19177e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n2 f19178h;

    public m2(n2 n2Var) {
        this.f19178h = n2Var;
        this.f19177e = gi.k.G(new e2(n2Var, 1));
    }

    public static View a(CellLayout cellLayout, int i6, int i10) {
        int[] iArr = new int[2];
        cellLayout.getLocationOnScreen(iArr);
        int i11 = i6 - iArr[0];
        int i12 = i10 - iArr[1];
        if (new Rect(0, 0, cellLayout.getWidth(), cellLayout.getHeight()).contains(i11, i12)) {
            return cellLayout.findChildByCoordinate(i11, i12);
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void addToFolder(View view, int i6, int i10, boolean z2) {
        WorkspaceViewModel workspaceViewModel;
        Object next;
        kf.k kVar;
        WorkspaceCellLayout workspaceCellLayout;
        Integer num;
        gi.k.m(view, "sourceView");
        if (view instanceof SearchableView) {
            n2 n2Var = this.f19178h;
            Iterator it = n2Var.B.iterator();
            do {
                boolean zHasNext = it.hasNext();
                workspaceViewModel = n2Var.f19187e;
                if (!zHasNext) {
                    next = null;
                    break;
                } else {
                    next = it.next();
                    num = ((r1) next).f19245h.f16516m;
                }
            } while (!(num != null && num.intValue() == workspaceViewModel.Y(n2Var.f19188h.getCurrentPage().getValue().intValue())));
            r1 r1Var = (r1) next;
            if (r1Var == null || (kVar = r1Var.f19245h) == null || (workspaceCellLayout = kVar.f16511h) == null) {
                return;
            }
            KeyEvent.Callback callbackA = a(workspaceCellLayout, i6, i10);
            if (callbackA instanceof SearchableView) {
                workspaceViewModel.s(((SearchableView) view).getItemId(), ((SearchableView) callbackA).getItemId());
                if (z2) {
                    b(view);
                } else {
                    ViewExtensionKt.removeFromParent(view);
                }
            }
        }
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void addToHome(BaseItem baseItem) {
        UniversalSwitchAction.DefaultImpls.addToHome(this, baseItem);
    }

    public final void b(View view) {
        n2 n2Var = this.f19178h;
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(n2Var.f19187e), null, null, new l2(n2Var, view, null), 3, null);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void checkPosition(View view, Bundle bundle) {
        UniversalSwitchAction.DefaultImpls.checkPosition(this, view, bundle);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void createFolder(View view, int i6, int i10, boolean z2) {
        WorkspaceViewModel workspaceViewModel;
        Object obj;
        Object next;
        kf.k kVar;
        WorkspaceCellLayout workspaceCellLayout;
        Object next2;
        Integer num;
        gi.k.m(view, "sourceView");
        n2 n2Var = this.f19178h;
        Iterator it = n2Var.B.iterator();
        do {
            boolean zHasNext = it.hasNext();
            workspaceViewModel = n2Var.f19187e;
            obj = null;
            if (!zHasNext) {
                next = null;
                break;
            } else {
                next = it.next();
                num = ((r1) next).f19245h.f16516m;
            }
        } while (!(num != null && num.intValue() == workspaceViewModel.Y(n2Var.f19188h.getCurrentPage().getValue().intValue())));
        r1 r1Var = (r1) next;
        if (r1Var == null || (kVar = r1Var.f19245h) == null || (workspaceCellLayout = kVar.f16511h) == null) {
            return;
        }
        View viewA = a(workspaceCellLayout, i6, i10);
        if ((view instanceof SearchableView) && (viewA instanceof SearchableView)) {
            if (z2) {
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModel), null, null, new i2(n2Var, viewA, view, workspaceCellLayout, null), 3, null);
                b(view);
                return;
            }
            ArrayList arrayList = n2Var.A;
            Iterator it2 = arrayList.iterator();
            do {
                if (!it2.hasNext()) {
                    next2 = null;
                    break;
                }
                next2 = it2.next();
            } while (!(((lf.i0) next2).getItem().getId() == ((SearchableView) view).getItemId()));
            lf.i0 i0Var = (lf.i0) next2;
            if (i0Var != null) {
                for (Object obj2 : arrayList) {
                    if (((lf.i0) obj2).getItem().getId() == ((SearchableView) viewA).getItemId()) {
                        obj = obj2;
                        break;
                    }
                }
                lf.i0 i0Var2 = (lf.i0) obj;
                if (i0Var2 != null) {
                    workspaceViewModel.C(uh.a.P(i0Var.getItem(), i0Var2.getItem()));
                }
            }
        }
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void deleteFolder(BaseItem baseItem) {
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        n2 n2Var = this.f19178h;
        if (n2Var.w.getWorkspaceLock().getValue().booleanValue()) {
            return;
        }
        WorkspaceViewModel.A0(n2Var.f19187e, baseItem.getId(), null, true, 2);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void disable(Context context, BaseItem baseItem, ComponentName componentName) {
        gi.k.m(context, "context");
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        gi.k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        if (this.f19178h.w.getWorkspaceLock().getValue().booleanValue()) {
            return;
        }
        UniversalSwitchAction.DefaultImpls.disable(this, context, baseItem, componentName);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final DisableCandidateAppCache getDisableCandidateAppCache() {
        return (DisableCandidateAppCache) this.f19177e.getValue();
    }

    /* JADX WARN: Code restructure failed: missing block: B:15:0x0011, code lost:
    
        r2 = null;
     */
    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final FastRecyclerView getFastRecyclerView() {
        View view = this.f19178h.f19196p.getView();
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            while (!(viewGroup instanceof FastRecyclerView)) {
                if (viewGroup == null) {
                    return null;
                }
                View childAt = viewGroup.getChildAt(0);
                viewGroup = childAt instanceof ViewGroup ? (ViewGroup) childAt : null;
            }
            return (FastRecyclerView) viewGroup;
        }
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return UniversalSwitchAction.DefaultImpls.getTag(this);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void moveItem(View view, int i6, int i10, boolean z2) {
        Object obj;
        Object next;
        kf.k kVar;
        WorkspaceCellLayout workspaceCellLayout;
        Point point;
        CellLayout currentCellLayout;
        Integer num;
        gi.k.m(view, "sourceView");
        if (view instanceof SearchableView) {
            n2 n2Var = this.f19178h;
            Iterator it = n2Var.B.iterator();
            do {
                obj = null;
                if (!it.hasNext()) {
                    next = null;
                    break;
                } else {
                    next = it.next();
                    num = ((r1) next).f19245h.f16516m;
                }
            } while (!(num != null && num.intValue() == n2Var.f19187e.Y(n2Var.f19188h.getCurrentPage().getValue().intValue())));
            r1 r1Var = (r1) next;
            if (r1Var == null || (kVar = r1Var.f19245h) == null || (workspaceCellLayout = kVar.f16511h) == null) {
                return;
            }
            FastRecyclerView fastRecyclerView = getFastRecyclerView();
            if (fastRecyclerView == null || (currentCellLayout = fastRecyclerView.getCurrentCellLayout(n2Var.f19188h.getCurrentPage().getValue().intValue())) == null) {
                point = new Point();
            } else {
                int[] iArr = new int[2];
                fastRecyclerView.getLocationOnScreen(iArr);
                int[] iArr2 = new int[2];
                currentCellLayout.getLocationOnScreen(iArr2);
                point = new Point(i6 - (iArr2[0] - iArr[0]), i10 - (iArr2[1] - iArr[1]));
            }
            if (z2) {
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(n2Var.f19187e), null, null, new j2(n2Var, view, workspaceCellLayout, point, null), 3, null);
                b(view);
                return;
            }
            for (Object obj2 : n2Var.A) {
                if (((lf.i0) obj2).getItem().getId() == ((SearchableView) view).getItemId()) {
                    obj = obj2;
                    break;
                }
            }
            lf.i0 i0Var = (lf.i0) obj;
            if (i0Var != null) {
                workspaceCellLayout.x(point.x, point.y, view, i0Var.getItem(), false);
            }
        }
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void moveNextPage(Context context) {
        UniversalSwitchAction.DefaultImpls.moveNextPage(this, context);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void movePreviousPage(Context context) {
        UniversalSwitchAction.DefaultImpls.movePreviousPage(this, context);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final String moveThis(View view, int i6, int i10, boolean z2) {
        CellLayout currentCellLayout;
        gi.k.m(view, "sourceView");
        FastRecyclerView fastRecyclerView = getFastRecyclerView();
        if (fastRecyclerView == null || (currentCellLayout = fastRecyclerView.getCurrentCellLayout(this.f19178h.f19188h.getCurrentPage().getValue().intValue())) == null) {
            return UniversalSwitchEvent.ACTION_MOVE;
        }
        View viewA = a(currentCellLayout, i6, i10);
        int[] iArr = new int[2];
        FastRecyclerView fastRecyclerView2 = getFastRecyclerView();
        boolean zContains = true;
        if (fastRecyclerView2 != null) {
            fastRecyclerView2.getLocationOnScreen(iArr);
            zContains = true ^ new Rect(0, 0, fastRecyclerView2.getWidth(), fastRecyclerView2.getHeight()).contains(i6 - iArr[0], i10 - iArr[1]);
        }
        if (viewA == null) {
            if (zContains) {
                return (!zContains || z2) ? "" : UniversalSwitchEvent.ACTION_MOVE_TO_OTHER;
            }
            return UniversalSwitchEvent.ACTION_MOVE;
        }
        if (gi.k.d(view, viewA) || (view instanceof FolderIconView)) {
            return UniversalSwitchEvent.ACTION_MOVE;
        }
        if (viewA instanceof FolderIconView) {
            return "Folder";
        }
        return ((view instanceof SpannableView) || (viewA instanceof SpannableView)) ? UniversalSwitchEvent.ACTION_MOVE : "App";
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void openHomeOptions(Context context) {
        UniversalSwitchAction.DefaultImpls.openHomeOptions(this, context);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void openQuickOptions(View view, PopupAnchorInfo popupAnchorInfo) {
        gi.k.m(view, "view");
        gi.k.m(popupAnchorInfo, "anchorInfo");
        n2.t(this.f19178h, view, popupAnchorInfo.getItemInfo(), popupAnchorInfo, null, true, 8);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void removeFromHome(BaseItem baseItem) {
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        n2 n2Var = this.f19178h;
        if (n2Var.w.getWorkspaceLock().getValue().booleanValue()) {
            return;
        }
        n2Var.f19187e.B0(null, uh.a.O(baseItem));
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void removeItem(View view) {
        WorkspaceViewModel workspaceViewModel;
        Object obj;
        Object next;
        kf.k kVar;
        WorkspaceCellLayout workspaceCellLayout;
        Integer num;
        if (view instanceof SearchableView) {
            n2 n2Var = this.f19178h;
            Iterator it = n2Var.B.iterator();
            do {
                boolean zHasNext = it.hasNext();
                workspaceViewModel = n2Var.f19187e;
                obj = null;
                if (!zHasNext) {
                    next = null;
                    break;
                } else {
                    next = it.next();
                    num = ((r1) next).f19245h.f16516m;
                }
            } while (!(num != null && num.intValue() == workspaceViewModel.Y(n2Var.f19188h.getCurrentPage().getValue().intValue())));
            r1 r1Var = (r1) next;
            if (r1Var == null || (kVar = r1Var.f19245h) == null || (workspaceCellLayout = kVar.f16511h) == null) {
                return;
            }
            workspaceCellLayout.E(view);
            for (Object obj2 : workspaceViewModel.f0) {
                if (((lf.i0) obj2).getItem().getId() == ((SearchableView) view).getItemId()) {
                    obj = obj2;
                    break;
                }
            }
            lf.i0 i0Var = (lf.i0) obj;
            if (i0Var != null) {
                workspaceViewModel.f0.remove(i0Var);
            }
        }
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void sendMoveToOther(boolean z2, View view, Bundle bundle) {
        gi.k.m(view, "sourceView");
        gi.k.m(bundle, "bundle");
        if (view instanceof SearchableView) {
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this.f19178h.f19187e), null, null, new k2(this.f19178h, view, z2, bundle, null), 3, null);
        }
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void uninstall(Context context, BaseItem baseItem, ComponentName componentName) {
        gi.k.m(context, "context");
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        gi.k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        if (this.f19178h.w.getWorkspaceLock().getValue().booleanValue()) {
            return;
        }
        UniversalSwitchAction.DefaultImpls.uninstall(this, context, baseItem, componentName);
    }
}
