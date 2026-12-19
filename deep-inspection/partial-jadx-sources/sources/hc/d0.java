package hc;

import android.content.ComponentName;
import android.content.Context;
import android.graphics.Rect;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.transition.SearchableView;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchAction;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchEvent;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class d0 implements UniversalSwitchAction {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final mm.j f13236e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ h0 f13237h;

    public d0(h0 h0Var) {
        this.f13237h = h0Var;
        this.f13236e = gi.k.G(new p(h0Var, 2));
    }

    public final View a(int i6, int i10) {
        int[] iArr = new int[2];
        h0 h0Var = this.f13237h;
        h0Var.f13309p.getLocationOnScreen(iArr);
        int i11 = i6 - iArr[0];
        int i12 = i10 - iArr[1];
        if (new Rect(0, 0, h0Var.f13309p.getWidth(), h0Var.f13309p.getHeight()).contains(i11, i12)) {
            return h0Var.f13309p.findChildByCoordinate(i11, i12);
        }
        return null;
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void addToFolder(View view, int i6, int i10, boolean z2) {
        gi.k.m(view, "sourceView");
        View viewA = a(i6, i10);
        if ((view instanceof SearchableView) && (viewA instanceof SearchableView)) {
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this.f13237h.f13301h), null, null, new x(view, viewA, this, this.f13237h, null, z2), 3, null);
        }
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void addToHome(BaseItem baseItem) {
        UniversalSwitchAction.DefaultImpls.addToHome(this, baseItem);
    }

    public final void b(View view) {
        h0 h0Var = this.f13237h;
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(h0Var.f13301h), null, null, new c0(h0Var, view, null), 3, null);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void checkPosition(View view, Bundle bundle) {
        UniversalSwitchAction.DefaultImpls.checkPosition(this, view, bundle);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void createFolder(View view, int i6, int i10, boolean z2) {
        gi.k.m(view, "sourceView");
        View viewA = a(i6, i10);
        if ((view instanceof SearchableView) && (viewA instanceof SearchableView)) {
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this.f13237h.f13301h), null, null, new y(viewA, view, this, this.f13237h, null, z2), 3, null);
        }
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void deleteFolder(BaseItem baseItem) {
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        h0 h0Var = this.f13237h;
        if (((CommonSettingsDataSource) h0Var.C.getValue()).getWorkspaceLock().getValue().booleanValue()) {
            return;
        }
        HotseatViewModel.Z(h0Var.f13301h, baseItem.getId(), null, true, 2);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void disable(Context context, BaseItem baseItem, ComponentName componentName) {
        gi.k.m(context, "context");
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        gi.k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        if (((CommonSettingsDataSource) this.f13237h.C.getValue()).getWorkspaceLock().getValue().booleanValue()) {
            return;
        }
        UniversalSwitchAction.DefaultImpls.disable(this, context, baseItem, componentName);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final DisableCandidateAppCache getDisableCandidateAppCache() {
        return (DisableCandidateAppCache) this.f13236e.getValue();
    }

    /* JADX WARN: Code restructure failed: missing block: B:15:0x0011, code lost:
    
        r2 = null;
     */
    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final FastRecyclerView getFastRecyclerView() {
        View view = this.f13237h.f13300e.getView();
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
        Object next;
        Object next2;
        Object next3;
        gi.k.m(view, "sourceView");
        int[] iArr = new int[2];
        h0 h0Var = this.f13237h;
        h0Var.f13309p.getLocationOnScreen(iArr);
        int i11 = i6 - iArr[0];
        if (i11 < 0) {
            i11 = 1;
        }
        int height = i10 - iArr[1];
        if (height < 0) {
            height = 1;
        }
        HotseatCellLayout hotseatCellLayout = h0Var.f13309p;
        if (height > hotseatCellLayout.getHeight()) {
            height = hotseatCellLayout.getHeight() - 1;
        }
        Object obj = null;
        View viewFindChildByCoordinate = new Rect(0, 0, hotseatCellLayout.getWidth(), hotseatCellLayout.getHeight()).contains(i11, height) ? hotseatCellLayout.findChildByCoordinate(i11, height) : null;
        if (view instanceof SearchableView) {
            if (z2) {
                if (viewFindChildByCoordinate == null) {
                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(h0Var.f13301h), null, null, new z(h0Var, view, null), 3, null);
                }
                if ((viewFindChildByCoordinate instanceof SearchableView) && h0Var.f13301h.P.size() < h0Var.f13301h.L()) {
                    Iterator it = h0Var.f13301h.P.iterator();
                    do {
                        if (!it.hasNext()) {
                            next3 = null;
                            break;
                        }
                        next3 = it.next();
                    } while (!(((fc.i) next3).b().getId() == ((SearchableView) viewFindChildByCoordinate).getItemId()));
                    fc.i iVar = (fc.i) next3;
                    if (iVar != null) {
                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(h0Var.f13301h), null, null, new a0(h0Var, view, iVar, null), 3, null);
                    }
                    b(view);
                    return;
                }
                return;
            }
            if (viewFindChildByCoordinate == null) {
                Iterator it2 = h0Var.f13301h.P.iterator();
                do {
                    if (!it2.hasNext()) {
                        next2 = null;
                        break;
                    }
                    next2 = it2.next();
                } while (!(((fc.i) next2).b().getId() == ((SearchableView) view).getItemId()));
                fc.i iVar2 = (fc.i) next2;
                if (iVar2 != null) {
                    ArrayList arrayList = h0Var.f13301h.P;
                    arrayList.add(arrayList.size(), iVar2);
                    HotseatViewModel hotseatViewModel = h0Var.f13301h;
                    h0Var.f13309p.addItem(view, hotseatViewModel.P.size());
                    hotseatViewModel.X();
                }
            }
            if (viewFindChildByCoordinate instanceof SearchableView) {
                Iterator it3 = h0Var.f13301h.P.iterator();
                do {
                    if (!it3.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it3.next();
                } while (!(((fc.i) next).b().getId() == ((SearchableView) viewFindChildByCoordinate).getItemId()));
                fc.i iVar3 = (fc.i) next;
                if (iVar3 != null) {
                    for (Object obj2 : h0Var.f13301h.P) {
                        if (((fc.i) obj2).b().getId() == ((SearchableView) view).getItemId()) {
                            obj = obj2;
                            break;
                        }
                    }
                    fc.i iVar4 = (fc.i) obj;
                    if (iVar4 != null) {
                        HotseatCellLayout hotseatCellLayout2 = h0Var.f13309p;
                        hotseatCellLayout2.x(view);
                        HotseatViewModel hotseatViewModel2 = h0Var.f13301h;
                        hotseatViewModel2.P.remove(iVar4);
                        hotseatViewModel2.P.add(iVar3.c(), iVar4);
                        hotseatCellLayout2.addItem(view, iVar3.c());
                        hotseatViewModel2.X();
                    }
                }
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
        gi.k.m(view, "sourceView");
        View viewA = a(i6, i10);
        int[] iArr = new int[2];
        View view2 = this.f13237h.f13300e.getView();
        view2.getLocationOnScreen(iArr);
        boolean zContains = true ^ new Rect(0, 0, view2.getWidth(), view2.getHeight()).contains(i6 - iArr[0], i10 - iArr[1]);
        if (viewA == null) {
            if (zContains) {
                return (!zContains || z2) ? "" : UniversalSwitchEvent.ACTION_MOVE_TO_OTHER;
            }
            return UniversalSwitchEvent.ACTION_MOVE;
        }
        if (gi.k.d(view, viewA) || (view instanceof FolderIconView)) {
            return UniversalSwitchEvent.ACTION_MOVE;
        }
        return viewA instanceof FolderIconView ? "Folder" : "App";
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void openHomeOptions(Context context) {
        UniversalSwitchAction.DefaultImpls.openHomeOptions(this, context);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void openQuickOptions(View view, PopupAnchorInfo popupAnchorInfo) {
        gi.k.m(view, "view");
        gi.k.m(popupAnchorInfo, "anchorInfo");
        fc.i iVar = popupAnchorInfo instanceof fc.i ? (fc.i) popupAnchorInfo : null;
        if (iVar == null) {
            return;
        }
        this.f13237h.n(view, iVar.b(), iVar, iVar.c(), true);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void removeFromHome(BaseItem baseItem) {
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        h0 h0Var = this.f13237h;
        if (((CommonSettingsDataSource) h0Var.C.getValue()).getWorkspaceLock().getValue().booleanValue()) {
            return;
        }
        h0Var.f13301h.a0(uh.a.O(baseItem));
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void removeItem(View view) {
        Object next;
        if (view instanceof SearchableView) {
            h0 h0Var = this.f13237h;
            Iterator it = h0Var.f13301h.P.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!(((fc.i) next).b().getId() == ((SearchableView) view).getItemId()));
            fc.i iVar = (fc.i) next;
            if (iVar != null) {
                HotseatCellLayout hotseatCellLayout = h0Var.f13309p;
                hotseatCellLayout.x(view);
                HotseatViewModel hotseatViewModel = h0Var.f13301h;
                hotseatViewModel.P.remove(iVar);
                HotseatCellLayout.w(hotseatCellLayout, null, 3);
                hotseatViewModel.X();
            }
        }
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void sendMoveToOther(boolean z2, View view, Bundle bundle) {
        gi.k.m(view, "sourceView");
        gi.k.m(bundle, "bundle");
        if (view instanceof SearchableView) {
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this.f13237h.f13301h), null, null, new b0(this.f13237h, view, z2, bundle, null), 3, null);
        }
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void uninstall(Context context, BaseItem baseItem, ComponentName componentName) {
        gi.k.m(context, "context");
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        gi.k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        if (((CommonSettingsDataSource) this.f13237h.C.getValue()).getWorkspaceLock().getValue().booleanValue()) {
            return;
        }
        UniversalSwitchAction.DefaultImpls.uninstall(this, context, baseItem, componentName);
    }
}
