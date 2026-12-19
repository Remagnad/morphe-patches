package t9;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.databinding.DataBindingUtil;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.OpenFolderMode;
import com.honeyspace.sdk.quickoption.DragListener;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DragType;
import com.honeyspace.ui.common.util.EditLockPopup;
import com.honeyspace.ui.common.widget.BaseData;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandCell;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandCellPreview;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import com.samsung.android.honeyboard.plugins.board.BoardRequestInfo;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import eb.r2;
import hc.u1;
import hj.p0;
import hj.r0;
import lf.i0;
import of.n2;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class i implements View.OnLongClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22920e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f22921h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f22922i;

    public /* synthetic */ i(int i6, Object obj, Object obj2) {
        this.f22920e = i6;
        this.f22921h = obj;
        this.f22922i = obj2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v42, types: [kotlin.jvm.internal.k, um.c] */
    /* JADX WARN: Type inference failed for: r0v5, types: [kotlin.jvm.internal.k, um.c] */
    @Override // android.view.View.OnLongClickListener
    public final boolean onLongClick(View view) {
        ?? r10;
        WidgetListViewModel widgetListViewModel;
        ?? r11;
        int i6 = this.f22920e;
        boolean z2 = false;
        Object obj = this.f22922i;
        Object obj2 = this.f22921h;
        switch (i6) {
            case 0:
                a aVar = (a) obj2;
                l lVar = (l) obj;
                gi.k.m(aVar, "$card");
                gi.k.m(lVar, "this$0");
                um.c cVar = aVar.f22888l;
                if (cVar == null) {
                    return false;
                }
                View root = lVar.f22931h.f8516i.getRoot();
                gi.k.l(root, "binding.headerLayout.root");
                return ((Boolean) cVar.invoke(root)).booleanValue();
            case 1:
                u9.a aVar2 = (u9.a) obj2;
                u9.c cVar2 = (u9.c) obj;
                int i10 = u9.a.f23704l;
                gi.k.m(aVar2, "this$0");
                gi.k.m(cVar2, "$cardItem");
                LogTagBuildersKt.info(aVar2, "longClick of " + cVar2.f23710d);
                um.e eVar = cVar2.f23729x;
                if (eVar != null) {
                    ImageView imageView = ((d9.c) aVar2.f23706k).f8416e;
                    gi.k.l(imageView, "binding.icon");
                    eVar.invoke(imageView, cVar2);
                }
                return true;
            case 2:
                u9.a aVar3 = (u9.a) obj2;
                u9.c cVar3 = (u9.c) obj;
                int i11 = u9.a.f23704l;
                gi.k.m(aVar3, "this$0");
                gi.k.m(cVar3, "$cardItem");
                LogTagBuildersKt.info(aVar3, "longClick of " + cVar3.f23710d);
                um.e eVar2 = cVar3.f23729x;
                if (eVar2 != null) {
                    ImageView imageView2 = ((d9.e) aVar3.f23706k).f8437e;
                    gi.k.l(imageView2, "binding.icon");
                    eVar2.invoke(imageView2, cVar3);
                }
                return true;
            case 3:
                r2 r2Var = (r2) obj2;
                cb.n nVar = (cb.n) obj;
                gi.k.m(r2Var, "this$0");
                gi.k.m(nVar, "$iconItem");
                LogTagBuildersKt.info(r2Var, "long clicked " + nVar.d() + " rank: " + nVar.e());
                fb.g gVar = r2Var.f9551m;
                gi.k.l(view, "it");
                gVar.a(view, nVar);
                return true;
            case 4:
                u1 u1Var = (u1) obj2;
                yc.g gVar2 = (yc.g) obj;
                gi.k.m(u1Var, "this$0");
                gi.k.m(gVar2, "$item");
                gi.k.k(view, "null cannot be cast to non-null type android.view.ViewGroup");
                View childAt = ((ViewGroup) view).getChildAt(0);
                gi.k.l(childAt, "view as ViewGroup).getChildAt(0)");
                u1Var.a(childAt, gVar2);
                return true;
            case 5:
                ListExpandCell listExpandCell = (ListExpandCell) obj2;
                BaseData baseData = (BaseData) obj;
                int i12 = ListExpandCell.f7387k;
                gi.k.m(listExpandCell, "this$0");
                gi.k.m(baseData, "$baseData");
                um.a aVar4 = listExpandCell.f7389h;
                if (aVar4 != null ? gi.k.d(((View) aVar4.mo181invoke()).getParent(), listExpandCell) : false) {
                    return false;
                }
                if (listExpandCell.e()) {
                    EditLockPopup editLockPopup = EditLockPopup.INSTANCE;
                    Context context = listExpandCell.getContext();
                    gi.k.l(context, "context");
                    EditLockPopup.createAndShow$default(editLockPopup, context, listExpandCell, false, null, 12, null);
                    return false;
                }
                ef.k kVar = (ef.k) DataBindingUtil.getBinding(listExpandCell);
                if (kVar != null && (widgetListViewModel = kVar.f9790n) != null) {
                    ListExpandCellPreview listExpandCellPreview = listExpandCell.f7388e;
                    if (listExpandCellPreview == null) {
                        gi.k.Z(BoardRequestInfo.VALUE_BOARD_SEARCH_PREVIEW_TYPE_PREVIEW);
                        throw null;
                    }
                    View hostView = listExpandCellPreview.getHostView();
                    if (hostView == null) {
                        ListExpandCellPreview listExpandCellPreview2 = listExpandCell.f7388e;
                        if (listExpandCellPreview2 == null) {
                            gi.k.Z(BoardRequestInfo.VALUE_BOARD_SEARCH_PREVIEW_TYPE_PREVIEW);
                            throw null;
                        }
                        hostView = listExpandCellPreview2.getImage();
                    }
                    View view2 = hostView;
                    if (view2 != null) {
                        widgetListViewModel.b(HomeScreen.Drag.INSTANCE);
                        ListExpandCellPreview listExpandCellPreview3 = listExpandCell.f7388e;
                        if (listExpandCellPreview3 == null) {
                            gi.k.Z(BoardRequestInfo.VALUE_BOARD_SEARCH_PREVIEW_TYPE_PREVIEW);
                            throw null;
                        }
                        if (!listExpandCell.startDragAndDrop(null, new View.DragShadowBuilder(listExpandCellPreview3), new DragInfo(uh.a.O(new DragItem(view2, listExpandCell.c(baseData), null, null, 0, 28, null)), new DragType(widgetListViewModel.f7433n, HoneyType.WIDGETLIST, null, 0, null, 28, null), null, null, 12, null), AppTransitionParams.TransitionParams.FLAG_ALPHA)) {
                            widgetListViewModel.b(HomeScreen.Normal.INSTANCE);
                        }
                    }
                    HoneyState honeyState = widgetListViewModel.f7433n;
                    String packageName = baseData.getComponentName().getPackageName();
                    gi.k.l(packageName, "baseData.componentName.packageName");
                    listExpandCell.d(honeyState, packageName, false);
                }
                return true;
            case 6:
                n2 n2Var = (n2) obj2;
                i0 i0Var = (i0) obj;
                gi.k.m(n2Var, "this$0");
                gi.k.m(i0Var, "$app");
                if (n2Var.f19196p.getHoneyScreenManager().isOnStateTransition()) {
                    LogTagBuildersKt.info(n2Var, "skip long click item state is in transition");
                    return false;
                }
                if (QuickOptionUtil.Companion.isShowQuickOption()) {
                    LogTagBuildersKt.info(n2Var, "skip long click item quickoption is showing");
                    return false;
                }
                WorkspaceViewModel workspaceViewModel = n2Var.f19187e;
                if (gi.k.d(workspaceViewModel.N(), HomeScreen.Drag.INSTANCE)) {
                    LogTagBuildersKt.info(n2Var, "skip long click item in drag state");
                    return false;
                }
                if (workspaceViewModel.N() instanceof OpenFolderMode) {
                    LogTagBuildersKt.info(n2Var, "skip long click item in open folder mode");
                } else {
                    MultiSelectMode multiSelectMode = (MultiSelectMode) workspaceViewModel.f7575d0.getValue();
                    if (multiSelectMode != null && multiSelectMode.getVisibility()) {
                        z2 = true;
                    }
                    if (!z2) {
                        gi.k.l(view, "it");
                        return n2.t(n2Var, view, i0Var.getItem(), i0Var, null, false, 24);
                    }
                    BaseItem item = i0Var.getItem();
                    gi.k.l(view, "it");
                    DragListener.DefaultImpls.startDrag$default(n2Var, item, view, 0, null, 8, null);
                }
                return true;
            case 7:
                ni.d dVar = (ni.d) obj2;
                ni.c cVar4 = (ni.c) obj;
                gi.k.m(dVar, "this$0");
                gi.k.m(cVar4, "$holder");
                ni.a aVar5 = dVar.f18227m;
                if (aVar5 == null || (r11 = ((hj.h) aVar5).f13736c) == 0) {
                    return true;
                }
                return ((Boolean) r11.invoke(cVar4.f18220h)).booleanValue();
            default:
                r0 r0Var = (r0) obj2;
                p0 p0Var = (p0) obj;
                gi.k.m(r0Var, "this$0");
                gi.k.m(p0Var, "$holder");
                Object tag = view.getTag();
                AppsEdgeItem appsEdgeItem = tag instanceof AppsEdgeItem ? (AppsEdgeItem) tag : null;
                if (appsEdgeItem != null) {
                    appsEdgeItem.setFavorite(false);
                }
                ni.a aVar6 = r0Var.f13803n;
                if (aVar6 == null || (r10 = ((hj.h) aVar6).f13736c) == 0) {
                    return true;
                }
                return ((Boolean) r10.invoke(p0Var.f13788i)).booleanValue();
        }
    }
}
