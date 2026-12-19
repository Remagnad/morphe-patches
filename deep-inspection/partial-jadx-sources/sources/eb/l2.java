package eb;

import android.content.ComponentName;
import android.content.Context;
import android.graphics.Rect;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewParent;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.transition.SearchableView;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchAction;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchEvent;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderCellLayout;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class l2 implements UniversalSwitchAction {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final mm.j f9441e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m2 f9442h;

    public l2(m2 m2Var) {
        this.f9442h = m2Var;
        this.f9441e = gi.k.G(new f2(m2Var, 4));
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void addToFolder(View view, int i6, int i10, boolean z2) {
        UniversalSwitchAction.DefaultImpls.addToFolder(this, view, i6, i10, z2);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void addToHome(BaseItem baseItem) {
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        m2 m2Var = this.f9442h;
        if (((CommonSettingsDataSource) m2Var.f9476z.getValue()).getWorkspaceLock().getValue().booleanValue()) {
            return;
        }
        hb.i0 i0Var = m2Var.f9458e;
        i0Var.getClass();
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(i0Var), null, null, new hb.d(i0Var, baseItem, null), 3, null);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void checkPosition(View view, Bundle bundle) {
        UniversalSwitchAction.DefaultImpls.checkPosition(this, view, bundle);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void createFolder(View view, int i6, int i10, boolean z2) {
        UniversalSwitchAction.DefaultImpls.createFolder(this, view, i6, i10, z2);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void deleteFolder(BaseItem baseItem) {
        UniversalSwitchAction.DefaultImpls.deleteFolder(this, baseItem);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void disable(Context context, BaseItem baseItem, ComponentName componentName) {
        gi.k.m(context, "context");
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        gi.k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        if (((CommonSettingsDataSource) this.f9442h.f9476z.getValue()).getWorkspaceLock().getValue().booleanValue()) {
            return;
        }
        UniversalSwitchAction.DefaultImpls.disable(this, context, baseItem, componentName);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final DisableCandidateAppCache getDisableCandidateAppCache() {
        return (DisableCandidateAppCache) this.f9441e.getValue();
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final FastRecyclerView getFastRecyclerView() {
        m2 m2Var = this.f9442h;
        if (m2Var.f9467p.isEmpty()) {
            return null;
        }
        ViewParent parent = ((bb.i) m2Var.f9467p.get(0)).getRoot().getParent();
        if (parent instanceof FastRecyclerView) {
            return (FastRecyclerView) parent;
        }
        return null;
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return UniversalSwitchAction.DefaultImpls.getTag(this);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0064  */
    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void moveItem(View view, int i6, int i10, boolean z2) {
        KeyEvent.Callback callbackFindChildByCoordinate;
        StateFlow<Integer> currentPage;
        gi.k.m(view, "sourceView");
        m2 m2Var = this.f9442h;
        if (m2Var.f9458e.F() && (view instanceof SearchableView) && (view instanceof IconView)) {
            FastRecyclerViewModel fastRecyclerViewModel = m2Var.f9459h;
            Object obj = null;
            if (fastRecyclerViewModel == null || (currentPage = fastRecyclerViewModel.getCurrentPage()) == null) {
                callbackFindChildByCoordinate = null;
            } else {
                OpenFolderCellLayout openFolderCellLayout = ((bb.i) m2Var.f9467p.get(currentPage.getValue().intValue())).f3692e;
                gi.k.l(openFolderCellLayout, "pageItems[currentPage].openFolderCellLayout");
                int[] iArr = new int[2];
                openFolderCellLayout.getLocationOnScreen(iArr);
                int i11 = i6 - iArr[0];
                int i12 = i10 - iArr[1];
                if (new Rect(0, 0, openFolderCellLayout.getWidth(), openFolderCellLayout.getHeight()).contains(i11, i12)) {
                    callbackFindChildByCoordinate = openFolderCellLayout.findChildByCoordinate(i11, i12);
                } else {
                    callbackFindChildByCoordinate = null;
                }
            }
            if (callbackFindChildByCoordinate instanceof SearchableView) {
                hb.i0 i0Var = m2Var.f9458e;
                int itemId = ((SearchableView) callbackFindChildByCoordinate).getItemId();
                IconView iconView = (IconView) view;
                i0Var.getClass();
                if (i0Var.F()) {
                    for (Object obj2 : i0Var.f13071j) {
                        if (((cb.n) obj2).d().getId() == itemId) {
                            obj = obj2;
                            break;
                        }
                    }
                    cb.n nVar = (cb.n) obj;
                    if (nVar != null) {
                        i0Var.V0(iconView, nVar.e());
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
        return UniversalSwitchEvent.ACTION_MOVE;
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void openHomeOptions(Context context) {
        UniversalSwitchAction.DefaultImpls.openHomeOptions(this, context);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void openQuickOptions(View view, PopupAnchorInfo popupAnchorInfo) {
        gi.k.m(view, "view");
        gi.k.m(popupAnchorInfo, "anchorInfo");
        if (popupAnchorInfo.getItemInfo() instanceof IconItem) {
            BaseItem itemInfo = popupAnchorInfo.getItemInfo();
            gi.k.k(itemInfo, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem");
            m2 m2Var = this.f9442h;
            m2.a(m2Var, view, (IconItem) itemInfo, popupAnchorInfo, m2Var);
        }
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void removeFromHome(BaseItem baseItem) {
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        m2 m2Var = this.f9442h;
        if (((CommonSettingsDataSource) m2Var.f9476z.getValue()).getWorkspaceLock().getValue().booleanValue()) {
            return;
        }
        m2Var.f9458e.k1(uh.a.O(baseItem));
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void removeItem(View view) {
        UniversalSwitchAction.DefaultImpls.removeItem(this, view);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void sendMoveToOther(boolean z2, View view, Bundle bundle) {
        UniversalSwitchAction.DefaultImpls.sendMoveToOther(this, z2, view, bundle);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void uninstall(Context context, BaseItem baseItem, ComponentName componentName) {
        gi.k.m(context, "context");
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        gi.k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        if (((CommonSettingsDataSource) this.f9442h.f9476z.getValue()).getWorkspaceLock().getValue().booleanValue()) {
            return;
        }
        UniversalSwitchAction.DefaultImpls.uninstall(this, context, baseItem, componentName);
    }
}
