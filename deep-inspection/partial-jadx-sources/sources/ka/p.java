package ka;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.graphics.Rect;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.transition.SearchableView;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.quickoption.DeleteFolderDialog;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchAction;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchEvent;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import com.sec.android.app.launcher.R;
import java.util.Iterator;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class p implements UniversalSwitchAction {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final mm.j f16321e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ q f16322h;

    public p(q qVar) {
        this.f16322h = qVar;
        this.f16321e = gi.k.G(new c(qVar, 4));
    }

    public final View a(int i6, int i10) {
        FastRecyclerView fastRecyclerView = getFastRecyclerView();
        if (fastRecyclerView == null) {
            return null;
        }
        View childAt = fastRecyclerView.getChildAt(fastRecyclerView.getCurrentPage());
        ViewGroup viewGroup = childAt instanceof ViewGroup ? (ViewGroup) childAt : null;
        View childAt2 = viewGroup != null ? viewGroup.getChildAt(0) : null;
        CellLayout cellLayout = childAt2 instanceof CellLayout ? (CellLayout) childAt2 : null;
        if (cellLayout == null) {
            return null;
        }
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
        gi.k.m(view, "sourceView");
        if (view instanceof SearchableView) {
            KeyEvent.Callback callbackA = a(i6, i10);
            if (callbackA instanceof SearchableView) {
                this.f16322h.f16329h.r(((SearchableView) view).getItemId(), ((SearchableView) callbackA).getItemId());
            }
        }
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void addToHome(BaseItem baseItem) {
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        q qVar = this.f16322h;
        if (((CommonSettingsDataSource) qVar.A.getValue()).get(CommonSettingsDataSource.Constants.KEY_LOCK_SCREEN_LAYOUT)) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(qVar.f16333l, null, null, new n(qVar, baseItem, null), 3, null);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void checkPosition(View view, Bundle bundle) {
        UniversalSwitchAction.DefaultImpls.checkPosition(this, view, bundle);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void createFolder(View view, int i6, int i10, boolean z2) {
        Object obj;
        Object next;
        gi.k.m(view, "sourceView");
        if (view instanceof SearchableView) {
            q qVar = this.f16322h;
            Iterator it = qVar.f16338q.iterator();
            do {
                obj = null;
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!(((ha.e) next).c().getId() == ((SearchableView) view).getItemId()));
            ha.e eVar = (ha.e) next;
            if (eVar == null) {
                return;
            }
            KeyEvent.Callback callbackA = a(i6, i10);
            if (callbackA instanceof SearchableView) {
                for (Object obj2 : qVar.f16338q) {
                    if (((ha.e) obj2).c().getId() == ((SearchableView) callbackA).getItemId()) {
                        obj = obj2;
                        break;
                    }
                }
                ha.e eVar2 = (ha.e) obj;
                if (eVar2 == null) {
                    return;
                }
                qVar.f16329h.x(uh.a.P(eVar.c(), eVar2.c()));
            }
        }
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void deleteFolder(BaseItem baseItem) {
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        if (baseItem instanceof FolderItem) {
            q qVar = this.f16322h;
            Context context = qVar.f16328e;
            if (context instanceof Activity) {
                DeleteFolderDialog.Companion companion = DeleteFolderDialog.Companion;
                Activity activity = (Activity) context;
                String string = context.getString(R.string.quick_option_delete_folder_alert);
                gi.k.l(string, "context.getString(R.stri…tion_delete_folder_alert)");
                companion.createAndShow(activity, string, new f.e(25, baseItem, qVar));
            }
        }
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void disable(Context context, BaseItem baseItem, ComponentName componentName) {
        UniversalSwitchAction.DefaultImpls.disable(this, context, baseItem, componentName);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final DisableCandidateAppCache getDisableCandidateAppCache() {
        return (DisableCandidateAppCache) this.f16321e.getValue();
    }

    /* JADX WARN: Code restructure failed: missing block: B:15:0x0011, code lost:
    
        r2 = null;
     */
    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final FastRecyclerView getFastRecyclerView() {
        View view = this.f16322h.f16330i.getView();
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
        gi.k.m(view, "sourceView");
        if (view instanceof SearchableView) {
            KeyEvent.Callback callbackA = a(i6, i10);
            if (callbackA instanceof SearchableView) {
                ViewExtensionKt.removeFromParent(view);
                q qVar = this.f16322h;
                SearchableView searchableView = (SearchableView) view;
                qVar.f16329h.b0(searchableView.getItemId(), ((SearchableView) callbackA).getItemId(), true);
                Iterator it = qVar.f16338q.iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!(((ha.e) next).c().getId() == searchableView.getItemId()));
                ha.e eVar = (ha.e) next;
                if (eVar != null) {
                    ((ga.a) qVar.f16336o.get(eVar.d())).f12086e.addItem(view, eVar.e());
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
        View viewA;
        gi.k.m(view, "view");
        if (getFastRecyclerView() == null || (viewA = a(i6, i10)) == null || gi.k.d(view, viewA) || (view instanceof FolderIconView)) {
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
        BaseItem itemInfo = popupAnchorInfo.getItemInfo();
        gi.k.k(itemInfo, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem");
        this.f16322h.r(view, popupAnchorInfo);
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchAction
    public final void removeFromHome(BaseItem baseItem) {
        UniversalSwitchAction.DefaultImpls.removeFromHome(this, baseItem);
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
        UniversalSwitchAction.DefaultImpls.uninstall(this, context, baseItem, componentName);
    }
}
