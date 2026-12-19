package of;

import android.appwidget.AppWidgetProviderInfo;
import android.content.ClipData;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.Point;
import android.graphics.PointF;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ObservableArrayList;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.ItemSearchable;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.quickoption.DragListener;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.FolderOption;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.ModelItemSupplier;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.sdk.source.entity.SpannableItem;
import com.honeyspace.sdk.source.entity.StackedWidgetCallback;
import com.honeyspace.sdk.transition.CloseTarget;
import com.honeyspace.sdk.transition.SearchableView;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.LocatedAppBouncing;
import com.honeyspace.ui.common.MultiSelectPanel;
import com.honeyspace.ui.common.Scrollable;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.databinding.MultiSelectPanelBinding;
import com.honeyspace.ui.common.drag.DragAnimationOperator;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DragShadowBuilderWrapper;
import com.honeyspace.ui.common.drag.DragType;
import com.honeyspace.ui.common.drag.DropTarget;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.pagereorder.PageReorder;
import com.honeyspace.ui.common.touch.HomeKeyListener;
import com.honeyspace.ui.common.trace.TraceUtils;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchAction;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchEvent;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchInfo;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchOperable;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHost;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostView;
import com.honeyspace.ui.common.widget.HoneyAppWidgetProviderInfo;
import com.honeyspace.ui.common.widget.ResizableFrameHolder;
import com.honeyspace.ui.common.widget.SpannableView;
import com.honeyspace.ui.common.widget.WidgetFocusOutlineHolder;
import com.honeyspace.ui.common.widget.WidgetManagerHelper;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceSharedViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class n2 extends FastRecyclerView.FastRecyclerViewAdapter implements pf.n, DragListener {
    public final ArrayList A;
    public final ArrayList B;
    public final HomeKeyListener C;
    public final z1 D;
    public final mm.j E;
    public final z1 F;
    public final z1 G;
    public final z1 H;
    public UniversalSwitchAction I;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final WorkspaceViewModel f19187e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final WorkspaceFastRecyclerViewModel f19188h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyAppWidgetHost f19189i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final LifecycleOwner f19190j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneyActionController f19191k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final HoneySystemSource f19192l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final WidgetSizeUtil f19193m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final ResizableFrameHolder f19194n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final WidgetFocusOutlineHolder f19195o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final HoneyPot f19196p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final QuickOptionUtil f19197q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final PageReorder f19198r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final ShortcutDataSource f19199s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final LocatedAppBouncing f19200t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final VibratorUtil f19201u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final HoneySharedData f19202v;
    public final CommonSettingsDataSource w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final WorkspaceSharedViewModel f19203x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final CoverSyncHelper f19204y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final String f19205z;

    public n2(WorkspaceViewModel workspaceViewModel, WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel, HoneyAppWidgetHost honeyAppWidgetHost, LifecycleOwner lifecycleOwner, HoneyActionController honeyActionController, HoneySystemSource honeySystemSource, WidgetSizeUtil widgetSizeUtil, ResizableFrameHolder resizableFrameHolder, WidgetFocusOutlineHolder widgetFocusOutlineHolder, HoneyPot honeyPot, QuickOptionUtil quickOptionUtil, PageReorder pageReorder, ShortcutDataSource shortcutDataSource, LocatedAppBouncing locatedAppBouncing, VibratorUtil vibratorUtil, HoneySharedData honeySharedData, CommonSettingsDataSource commonSettingsDataSource, WorkspaceSharedViewModel workspaceSharedViewModel, CoverSyncHelper coverSyncHelper) {
        gi.k.m(workspaceViewModel, "viewModel");
        gi.k.m(workspaceFastRecyclerViewModel, "frvModel");
        gi.k.m(honeyAppWidgetHost, "appWidgetHost");
        gi.k.m(lifecycleOwner, "workspacePotLifeCycle");
        gi.k.m(honeyActionController, "honeyActionController");
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(widgetSizeUtil, "widgetSizeUtil");
        gi.k.m(resizableFrameHolder, "resizableFrameHolder");
        gi.k.m(widgetFocusOutlineHolder, "widgetFocusOutlineHolder");
        gi.k.m(honeyPot, "parentHoney");
        gi.k.m(quickOptionUtil, "quickOptionUtil");
        gi.k.m(shortcutDataSource, "shortcutDataSource");
        gi.k.m(vibratorUtil, "vibratorUtil");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(commonSettingsDataSource, "commonSettingsDataSource");
        gi.k.m(workspaceSharedViewModel, "sharedViewModel");
        gi.k.m(coverSyncHelper, "coverSyncHelper");
        this.f19187e = workspaceViewModel;
        this.f19188h = workspaceFastRecyclerViewModel;
        this.f19189i = honeyAppWidgetHost;
        this.f19190j = lifecycleOwner;
        this.f19191k = honeyActionController;
        this.f19192l = honeySystemSource;
        this.f19193m = widgetSizeUtil;
        this.f19194n = resizableFrameHolder;
        this.f19195o = widgetFocusOutlineHolder;
        this.f19196p = honeyPot;
        this.f19197q = quickOptionUtil;
        this.f19198r = pageReorder;
        this.f19199s = shortcutDataSource;
        this.f19200t = locatedAppBouncing;
        this.f19201u = vibratorUtil;
        this.f19202v = honeySharedData;
        this.w = commonSettingsDataSource;
        this.f19203x = workspaceSharedViewModel;
        this.f19204y = coverSyncHelper;
        this.f19205z = "WorkspaceFastRecyclerViewAdapter";
        ArrayList arrayList = new ArrayList();
        this.A = arrayList;
        this.B = new ArrayList();
        this.C = new HomeKeyListener();
        int i6 = 0;
        z1 z1Var = new z1(this, i6);
        this.D = z1Var;
        this.E = gi.k.G(new e2(this, i6));
        z1 z1Var2 = new z1(this, 2);
        this.F = z1Var2;
        z1 z1Var3 = new z1(this, 1);
        this.G = z1Var3;
        z1 z1Var4 = new z1(this, 3);
        this.H = z1Var4;
        d2 d2Var = new d2(this);
        this.I = new m2(this);
        workspaceViewModel.T1 = this;
        ObservableArrayList observableArrayList = workspaceViewModel.f0;
        observableArrayList.addOnListChangedCallback(z1Var);
        workspaceViewModel.Y0.addOnListChangedCallback(z1Var2);
        workspaceViewModel.f7569a1.addOnListChangedCallback(z1Var3);
        workspaceViewModel.f7574c1.addOnListChangedCallback(z1Var4);
        workspaceViewModel.f7582g1.addOnPropertyChangedCallback(d2Var);
        Iterator<T> it = observableArrayList.iterator();
        while (it.hasNext()) {
            arrayList.add((lf.i0) it.next());
        }
    }

    public static final boolean a(n2 n2Var, Context context, int i6, Point point, lf.h0 h0Var, View view) {
        n2Var.getClass();
        AppWidgetProviderInfo launcherAppWidgetInfo = new WidgetManagerHelper(context).getLauncherAppWidgetInfo(i6, point);
        String strLoadLabel = launcherAppWidgetInfo != null ? launcherAppWidgetInfo.loadLabel(context.getPackageManager()) : null;
        if (strLoadLabel != null) {
            h0Var.getClass();
            h0Var.f16960x = strLoadLabel;
        }
        VibratorUtil.performHapticFeedback$default(n2Var.f19201u, view, 0, 2, null);
        return t(n2Var, view, h0Var, h0Var, strLoadLabel, false, 16);
    }

    public static void f(n2 n2Var, WorkspaceCellLayout workspaceCellLayout, lf.h0 h0Var, Boolean bool, HoneyAppWidgetProviderInfo honeyAppWidgetProviderInfo, int i6) {
        if ((i6 & 4) != 0) {
            bool = Boolean.FALSE;
        }
        Boolean bool2 = bool;
        if ((i6 & 8) != 0) {
            honeyAppWidgetProviderInfo = null;
        }
        n2Var.getClass();
        gi.k.m(h0Var, ParserConstants.TAG_ITEM);
        TraceUtils.INSTANCE.setTag("addWidget", new eb.k2(workspaceCellLayout, h0Var, n2Var, bool2, honeyAppWidgetProviderInfo, 2));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static boolean t(n2 n2Var, View view, BaseItem baseItem, PopupAnchorInfo popupAnchorInfo, String str, boolean z2, int i6) {
        String str2 = (i6 & 8) != 0 ? null : str;
        boolean z3 = (i6 & 16) != 0 ? false : z2;
        n2Var.getClass();
        if ((baseItem instanceof SpannableItem) && (baseItem instanceof lf.i0)) {
            lf.i0 i0Var = (lf.i0) baseItem;
            kf.k kVarQ = n2Var.q(i0Var.c());
            if (kVarQ == null) {
                LogTagBuildersKt.info(n2Var, "startQuickOption failed pageId=" + i0Var.c() + ", " + baseItem);
                return false;
            }
            WorkspaceCellLayout workspaceCellLayout = kVarQ.f16511h;
            gi.k.l(workspaceCellLayout, "page.wsCellLayout");
            int id2 = baseItem.getId();
            int i10 = WorkspaceCellLayout.I;
            workspaceCellLayout.I(id2, false);
        }
        if (!z3) {
            QuickOptionUtil.DefaultImpls.setDragListener$default(n2Var.f19197q, n2Var, baseItem, view, 0, 8, null);
        }
        QuickOptionUtil.DefaultImpls.showForIcon$default(n2Var.f19197q, popupAnchorInfo, view, n2Var.f19196p, str2, false, false, 48, null);
        return true;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void addPage(androidx.recyclerview.widget.t2 t2Var, int i6) {
        n1 n1Var = (n1) t2Var;
        gi.k.m(n1Var, "holder");
        boolean z2 = n1Var instanceof r1;
        ArrayList arrayList = this.B;
        if (z2) {
            arrayList.add(i6, n1Var);
        }
        v(i6, arrayList.size() - 1);
    }

    @Override // pf.n
    public final void b(DropTarget.Workspace workspace, DragInfo dragInfo) {
        gi.k.m(workspace, "dropTarget");
        s(workspace, dragInfo);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void bindEmptyViewHolder(androidx.recyclerview.widget.t2 t2Var, int i6) {
        n1 n1Var = (n1) t2Var;
        gi.k.m(n1Var, "holder");
        if (n1Var instanceof r1) {
            String.valueOf(i6);
            kf.k kVar = ((r1) n1Var).f19245h;
            kVar.getClass();
            WorkspaceCellLayout workspaceCellLayout = kVar.f16511h;
            gi.k.l(workspaceCellLayout, "holder.binding.wsCellLayout");
            LogTagBuildersKt.info(this, "setPageInfo position=" + i6);
            workspaceCellLayout.setPageIndex(i6);
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void bindViewHolder(androidx.recyclerview.widget.t2 t2Var, int i6) {
        n1 n1Var = (n1) t2Var;
        gi.k.m(n1Var, "holder");
        if (n1Var instanceof r1) {
            String.valueOf(i6);
            kf.k kVar = ((r1) n1Var).f19245h;
            kVar.getClass();
            Integer num = kVar.f16516m;
            if (num != null && num.intValue() == -1) {
                int iY = this.f19187e.Y(i6);
                ((kf.l) kVar).f16516m = Integer.valueOf(iY);
                LogTagBuildersKt.info(this, "bindViewHolder position=" + i6 + ", pageId=" + iY);
            }
            WorkspaceCellLayout workspaceCellLayout = kVar.f16511h;
            gi.k.l(workspaceCellLayout, "holder.binding.wsCellLayout");
            Integer num2 = kVar.f16516m;
            if (num2 == null) {
                num2 = -1;
            }
            int iIntValue = num2.intValue();
            LogTagBuildersKt.info(this, "setPageInfo position=" + i6);
            workspaceCellLayout.setPageIndex(i6);
            ArrayList arrayList = this.A;
            ArrayList<lf.i0> arrayList2 = new ArrayList();
            for (Object obj : arrayList) {
                if (((lf.i0) obj).c() == iIntValue) {
                    arrayList2.add(obj);
                }
            }
            for (lf.i0 i0Var : arrayList2) {
                if (i0Var instanceof lf.h0) {
                    f(this, workspaceCellLayout, (lf.h0) i0Var, null, null, 12);
                } else if (i0Var instanceof lf.g0) {
                    d((lf.g0) i0Var, workspaceCellLayout);
                } else {
                    r(workspaceCellLayout, i0Var);
                }
            }
            workspaceCellLayout.requestLayout();
        }
    }

    @Override // pf.n
    public final void c(lf.i0 i0Var, AppItem appItem) {
        Honey honeyH;
        LogTagBuildersKt.info(this, "notifyLocateApp() item: " + i0Var + ", itemInFolder: " + appItem);
        if (!(i0Var instanceof lf.b0)) {
            if (!(i0Var instanceof lf.d0) || (honeyH = h(i0Var)) == null) {
                return;
            }
            ((ItemSearchable) honeyH).locateApp(appItem);
            return;
        }
        Honey honeyH2 = h(i0Var);
        if (honeyH2 != null) {
            ItemSearchable itemSearchable = (ItemSearchable) honeyH2;
            itemSearchable.locateApp(appItem);
            this.f19200t.setLocatedApp(itemSearchable);
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void changePage(int i6, int i10) {
        if (i6 == -1 || i10 == -1) {
            return;
        }
        LogTagBuildersKt.info(this, "changePage - " + i6 + " to " + i10);
        ArrayList arrayList = this.B;
        arrayList.add(i10, arrayList.remove(i6));
        v(Integer.min(i6, i10), Integer.max(i6, i10));
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void clearPages() {
        this.B.clear();
        this.f19196p.clearHoneys();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final androidx.recyclerview.widget.t2 createViewHolder(ViewGroup viewGroup, int i6) {
        gi.k.m(viewGroup, "parent");
        LifecycleOwner lifecycleOwner = this.f19190j;
        WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel = this.f19188h;
        WorkspaceViewModel workspaceViewModel = this.f19187e;
        if (i6 != 0) {
            if (i6 == 1) {
                LayoutInflater layoutInflaterFrom = LayoutInflater.from(viewGroup.getContext());
                int i10 = kf.i.f16501l;
                kf.i iVar = (kf.i) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.plus_celllayout, viewGroup, false, DataBindingUtil.getDefaultComponent());
                iVar.f(workspaceViewModel);
                iVar.d(workspaceFastRecyclerViewModel);
                iVar.c(a.PLUS_PAGE);
                iVar.setLifecycleOwner(lifecycleOwner);
                return new q1(this, iVar);
            }
            LayoutInflater layoutInflaterFrom2 = LayoutInflater.from(viewGroup.getContext());
            int i11 = kf.c.f16475l;
            kf.c cVar = (kf.c) ViewDataBinding.inflateInternal(layoutInflaterFrom2, R.layout.minus_one_edit_page, viewGroup, false, DataBindingUtil.getDefaultComponent());
            cVar.e(workspaceViewModel);
            cVar.d(workspaceFastRecyclerViewModel);
            cVar.c(a.MINUS_ONE_EDIT_PAGE);
            cVar.setLifecycleOwner(lifecycleOwner);
            return new p1(cVar);
        }
        LayoutInflater layoutInflaterFrom3 = LayoutInflater.from(viewGroup.getContext());
        int i12 = kf.k.f16509o;
        kf.k kVar = (kf.k) ViewDataBinding.inflateInternal(layoutInflaterFrom3, R.layout.workspace_celllayout, viewGroup, false, DataBindingUtil.getDefaultComponent());
        ((kf.l) kVar).f16517n = this.f19196p;
        kVar.e(workspaceViewModel);
        kVar.d(workspaceFastRecyclerViewModel);
        ((kf.l) kVar).f16514k = this.f19198r;
        WidgetSizeUtil widgetSizeUtil = this.f19193m;
        WorkspaceCellLayout workspaceCellLayout = kVar.f16511h;
        workspaceCellLayout.setWidgetSizeUtil(widgetSizeUtil);
        workspaceCellLayout.setResizableFrameHolder(this.f19194n);
        workspaceCellLayout.setWidgetFocusOutlineHolder(this.f19195o);
        Point point = (Point) workspaceViewModel.D1.getValue();
        if (point != null) {
            workspaceCellLayout.setGridSize(point.x, point.y);
        }
        kVar.c(a.CELL_LAYOUT);
        kVar.setLifecycleOwner(lifecycleOwner);
        return new r1(this, kVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void d(final lf.g0 g0Var, WorkspaceCellLayout workspaceCellLayout) {
        final Honey honeyCreateHoney$default = HoneyPot.createHoney$default(this.f19196p, null, HoneyType.STACKEDWIDGET.getType(), g0Var.w.f16933m, uh.a.O(new StackedWidgetCallback(new n8.b(10, this))), 1, null);
        if (honeyCreateHoney$default != null) {
            final View view = honeyCreateHoney$default.getView();
            int i6 = g0Var.f16934n;
            WorkspaceViewModel workspaceViewModel = this.f19187e;
            T value = workspaceViewModel.D1.getValue();
            gi.k.j(value);
            g0Var.f16934n = Integer.min(i6, ((Point) value).x - g0Var.f16937q);
            int i10 = g0Var.f16935o;
            T value2 = workspaceViewModel.D1.getValue();
            gi.k.j(value2);
            int iMin = Integer.min(i10, ((Point) value2).y - g0Var.f16938r);
            g0Var.f16935o = iMin;
            workspaceCellLayout.addItem(view, g0Var.f16937q, g0Var.f16938r, g0Var.f16934n, iMin);
            SpannableView spannableView = view instanceof SpannableView ? (SpannableView) view : null;
            if (spannableView != null) {
                spannableView.updateWidgetSize(g0Var.f16934n, g0Var.f16935o, new r8.g(this, view, 2));
            }
            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(view), null, null, new s1(this, g0Var, null), 3, null);
            view.setOnLongClickListener(new View.OnLongClickListener() { // from class: of.m1
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view2) {
                    n2 n2Var = this.f19173e;
                    gi.k.m(n2Var, "this$0");
                    Honey honey = honeyCreateHoney$default;
                    gi.k.m(honey, "$this_apply");
                    lf.g0 g0Var2 = g0Var;
                    gi.k.m(g0Var2, "$this_addToPage");
                    View view3 = view;
                    gi.k.m(view3, "$view");
                    return n2Var.u(honey, g0Var2, view3);
                }
            });
            view.setOnTouchListener(new ka.b(this, honeyCreateHoney$default, 3, g0Var));
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v10 */
    /* JADX WARN: Type inference failed for: r2v11 */
    /* JADX WARN: Type inference failed for: r2v12 */
    /* JADX WARN: Type inference failed for: r2v2 */
    /* JADX WARN: Type inference failed for: r2v3, types: [android.view.View] */
    /* JADX WARN: Type inference failed for: r2v4 */
    /* JADX WARN: Type inference failed for: r2v5 */
    /* JADX WARN: Type inference failed for: r2v6 */
    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final CloseTarget.Value findCloseTarget(ModelItemSupplier modelItemSupplier, an.c cVar) {
        WorkspaceCellLayout workspaceCellLayout;
        gi.k.m(modelItemSupplier, "targetItem");
        gi.k.m(cVar, "pageList");
        ComponentName componentName = modelItemSupplier instanceof lf.b0 ? ((lf.b0) modelItemSupplier).f16896m.getComponent().getComponentName() : null;
        ArrayList arrayList = new ArrayList(cn.n.u0(cVar, 10));
        Iterator it = cVar.iterator();
        while (it.hasNext()) {
            arrayList.add(Integer.valueOf(this.f19187e.Y(((nm.t) it).a())));
        }
        ArrayList<kf.k> arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator it2 = arrayList.iterator();
        while (it2.hasNext()) {
            arrayList2.add(q(((Number) it2.next()).intValue()));
        }
        ?? r10 = 0;
        for (kf.k kVar : arrayList2) {
            if (kVar != null && (workspaceCellLayout = kVar.f16511h) != null) {
                int childCount = workspaceCellLayout.getChildCount();
                int i6 = 0;
                r10 = r10;
                while (i6 < childCount) {
                    KeyEvent.Callback childAt = workspaceCellLayout.getChildAt(i6);
                    gi.k.l(childAt, "getChildAt(index)");
                    if (childAt instanceof SearchableView) {
                        SearchableView searchableView = (SearchableView) childAt;
                        if (searchableView.getItemId() == modelItemSupplier.getItem().getId()) {
                            LogTagBuildersKt.info(this, "findCloseTarget : " + searchableView.getItemId() + ", " + componentName);
                            r10 = childAt;
                        }
                    }
                    i6++;
                    r10 = r10;
                }
            }
        }
        if (r10 != 0) {
            return new CloseTarget.Value(r10, componentName, modelItemSupplier instanceof lf.f0);
        }
        return null;
    }

    public final Honey g(int i6) {
        Object obj;
        Object next;
        boolean z2;
        HoneyData honeyData;
        Iterator<T> it = this.f19196p.getHoneys().iterator();
        do {
            obj = null;
            if (it.hasNext()) {
                next = it.next();
                Honey honey = (Honey) next;
                HoneyPot honeyPot = honey instanceof HoneyPot ? (HoneyPot) honey : null;
                z2 = false;
                if (honeyPot != null && (honeyData = honeyPot.getHoneyData()) != null && honeyData.getId() == i6) {
                    z2 = true;
                }
            }
            return (Honey) obj;
        } while (!z2);
        obj = next;
        return (Honey) obj;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final int getItemCount() {
        List listW0 = nm.m.W0(this.A);
        ArrayList arrayList = new ArrayList(cn.n.u0(listW0, 10));
        Iterator it = listW0.iterator();
        while (it.hasNext()) {
            arrayList.add(Integer.valueOf(((lf.i0) it.next()).c()));
        }
        return nm.m.E0(arrayList).size();
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final HoneySharedData getSharedData() {
        return this.f19202v;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f19205z;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final UniversalSwitchAction getUniversalSwitchAction() {
        return this.I;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final androidx.recyclerview.widget.t2 getViewHolder(int i6) {
        if (i6 >= 0) {
            ArrayList arrayList = this.B;
            if (i6 < arrayList.size()) {
                return (n1) arrayList.get(i6);
            }
        }
        return null;
    }

    public final Honey h(lf.i0 i0Var) {
        Object next;
        Iterator<T> it = this.f19196p.getHoneys().iterator();
        while (it.hasNext()) {
            next = it.next();
            HoneyData data = ((Honey) next).getData();
            boolean z2 = false;
            if (data != null && data.getId() == i0Var.getItem().getId()) {
                z2 = true;
            }
            if (z2) {
                return (Honey) next;
            }
        }
        next = null;
        return (Honey) next;
    }

    @Override // pf.n
    public final void i(ArrayList arrayList) {
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            Honey honeyH = h((lf.i0) it.next());
            if (honeyH != null) {
                HoneyPot.removeHoney$default(this.f19196p, honeyH, false, 2, null);
            }
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final boolean isPlusCelllayoutHolderView(int i6) {
        return i6 == this.B.size();
    }

    @Override // pf.n
    public final void l(lf.i0 i0Var, um.a aVar) {
        Honey honeyG = g(i0Var.getItem().getId());
        if (honeyG != null) {
            honeyG.onDataChanged(aVar);
        }
    }

    public final MultiSelectPanel n() {
        View view;
        FrameLayout frameLayout;
        MultiSelectPanelBinding multiSelectPanelBinding;
        Honey parent = this.f19196p.getParent();
        if (parent == null || (view = parent.getView()) == null || (frameLayout = (FrameLayout) view.findViewById(R.id.multi_select_panel)) == null || (multiSelectPanelBinding = (MultiSelectPanelBinding) DataBindingUtil.getBinding(frameLayout)) == null) {
            return null;
        }
        return multiSelectPanelBinding.getVm();
    }

    @Override // com.honeyspace.sdk.quickoption.DragListener
    public final void onChangeTargetScreen(View view) {
        DragListener.DefaultImpls.onChangeTargetScreen(this, view);
    }

    public final kf.k q(int i6) {
        Object next;
        Integer num;
        Iterator it = this.B.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            num = ((r1) next).f19245h.f16516m;
        } while (!(num != null && num.intValue() == i6));
        r1 r1Var = (r1) next;
        if (r1Var != null) {
            return r1Var.f19245h;
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void r(WorkspaceCellLayout workspaceCellLayout, lf.i0 i0Var) {
        List listP;
        View view;
        String str;
        IconStyle iconStyle;
        BaseItem item = i0Var.getItem();
        gi.k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem");
        WorkspaceViewModel workspaceViewModel = this.f19187e;
        ((IconItem) item).setMultiSelectMode(workspaceViewModel.f7575d0);
        BaseItem item2 = i0Var.getItem();
        gi.k.k(item2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem");
        IconItem iconItem = (IconItem) item2;
        lf.s sVar = workspaceViewModel.X;
        iconItem.setStyle(new MutableLiveData<>((sVar == null || (iconStyle = sVar.f17052p) == null) ? null : iconStyle.copy((32766 & 1) != 0 ? iconStyle.iconSize : 0, (32766 & 2) != 0 ? iconStyle.hideLabel : false, (32766 & 4) != 0 ? iconStyle.orientation : 0, (32766 & 8) != 0 ? iconStyle.maxLine : 0, (32766 & 16) != 0 ? iconStyle.textColor : 0, (32766 & 32) != 0 ? iconStyle.drawablePadding : 0, (32766 & 64) != 0 ? iconStyle.textSize : 0.0f, (32766 & 128) != 0 ? iconStyle.hideBadge : false, (32766 & 256) != 0 ? iconStyle.shadowRadius : 0.0f, (32766 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? iconStyle.shadowDx : 0.0f, (32766 & 1024) != 0 ? iconStyle.shadowDy : 0.0f, (32766 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? iconStyle.shadowColor : 0, (32766 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? iconStyle.iconPadding : null, (32766 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? iconStyle.adjustIconSize : false, (32766 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? iconStyle.applyThemeLabel : false)));
        boolean z2 = i0Var instanceof lf.b0;
        if (z2) {
            listP = uh.a.P(ItemType.APP.getValue(), ((lf.b0) i0Var).f16896m);
        } else if (i0Var instanceof lf.d0) {
            Object[] objArr = new Object[2];
            objArr[0] = ItemType.FOLDER.getValue();
            FolderItem folderItem = ((lf.d0) i0Var).f16911m;
            HomeScreen.Normal normal = HomeScreen.Normal.INSTANCE;
            a2 a2Var = new a2(this, folderItem);
            WorkspaceSharedViewModel workspaceSharedViewModel = this.f19203x;
            objArr[1] = new FolderOption(folderItem, normal, a2Var, 0, workspaceSharedViewModel.f7562o == DisplayType.MAIN ? workspaceSharedViewModel.f7565r : workspaceSharedViewModel.f7564q, ((Boolean) workspaceViewModel.f7584h0.getValue()).booleanValue(), workspaceViewModel.X1);
            listP = uh.a.P(objArr);
        } else if (i0Var instanceof lf.c0) {
            listP = uh.a.P(ItemType.DEEP_SHORTCUT.getValue(), ((lf.c0) i0Var).f16903m);
        } else if (i0Var instanceof lf.e0) {
            listP = uh.a.P(ItemType.PAIR_APPS.getValue(), ((lf.e0) i0Var).f16917m);
        } else {
            listP = i0Var instanceof lf.f0 ? uh.a.P(ItemType.SHORTCUT.getValue(), ((lf.f0) i0Var).f16927m) : nm.o.f18313e;
        }
        List list = listP;
        boolean z3 = i0Var instanceof lf.d0;
        HoneyType honeyType = z3 ? HoneyType.FOLDER : HoneyType.APPICON;
        Honey honeyCreateHoney$default = HoneyPot.createHoney$default(this.f19196p, null, honeyType.getType(), z3 ? i0Var.getId() : i0Var.getItem().getId(), list, 1, null);
        if (honeyCreateHoney$default == null || (view = honeyCreateHoney$default.getView()) == 0) {
            LogTagBuildersKt.errorInfo(this, honeyType + " is null");
        } else {
            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(view), null, null, new g2(i0Var, view, this, workspaceCellLayout, null), 3, null);
            View view2 = !(i0Var.getItem() instanceof FolderItem) ? view : null;
            if (view2 != null) {
                view2.setOnClickListener(new v1.d(24, this, i0Var));
            }
            view.setOnLongClickListener(new t9.i(6, this, i0Var));
            view.setOnTouchListener(new androidx.picker.widget.f(3, this, i0Var));
            view.setOnKeyListener(this.C);
            if (i0Var.f16963h) {
                CellLayout.addViewToCellWithAnimation$default(workspaceCellLayout, view, workspaceViewModel.I1, workspaceViewModel.J1, i0Var.d(), i0Var.e(), 0, 0, false, 224, null);
                i0Var.f16963h = false;
                BaseItem item3 = i0Var.getItem();
                gi.k.k(item3, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem");
                ((IconItem) item3).getDrag().setValue(Boolean.FALSE);
            } else {
                CellLayout.addItem$default(workspaceCellLayout, view, i0Var.d(), i0Var.e(), 0, 0, 24, null);
            }
            if (view instanceof UniversalSwitchOperable) {
                UniversalSwitchOperable universalSwitchOperable = (UniversalSwitchOperable) view;
                boolean zIsHomeOnlySpace = this.f19196p.getHoneySpaceInfo().isHomeOnlySpace();
                if (z3) {
                    str = UniversalSwitchEvent.TYPE_HOME_FOLDER;
                } else {
                    str = zIsHomeOnlySpace ? UniversalSwitchEvent.TYPE_SHORTCUT_HOME_ONLY : "Shortcut";
                }
                universalSwitchOperable.setUniversalSwitchInfo(new UniversalSwitchInfo(i0Var, z2 ? ((lf.b0) i0Var).f16896m.getComponent().getComponentName() : null, str, h2.f19089e, this.I, this.f19196p));
            }
        }
        LogTagBuildersKt.info(this, "inflateAndAddIcon, item=" + i0Var);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void release() {
        WorkspaceViewModel workspaceViewModel = this.f19187e;
        workspaceViewModel.f0.removeOnListChangedCallback(this.D);
        workspaceViewModel.Y0.removeOnListChangedCallback(this.F);
        workspaceViewModel.f7569a1.removeOnListChangedCallback(this.G);
        workspaceViewModel.f7574c1.removeOnListChangedCallback(this.H);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void removePage(int i6) {
        if (i6 == -1) {
            return;
        }
        LogTagBuildersKt.info(this, "removePage - " + i6);
        ArrayList arrayList = this.B;
        arrayList.remove(i6);
        v(i6, arrayList.size() - 1);
    }

    public final void s(DropTarget dropTarget, DragInfo dragInfo) {
        Object next;
        View view;
        if (!gi.k.d(dropTarget, DropTarget.Workspace.INSTANCE) || dragInfo.from(HomeScreen.OpenFolder.INSTANCE)) {
            return;
        }
        for (DragItem dragItem : dragInfo.getDragItems()) {
            Iterator it = this.A.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!(((lf.i0) next).getItem().getId() == dragItem.getItem().getId()));
            lf.i0 i0Var = (lf.i0) next;
            if (i0Var != null && (view = dragItem.getView()) != null) {
                kf.k kVarQ = q(i0Var.c());
                if (kVarQ == null) {
                    LogTagBuildersKt.info(this, "onDrop failed by invalid pageId =" + i0Var.c() + ", " + i0Var);
                } else {
                    if (view instanceof HoneyAppWidgetHostView) {
                        ((HoneyAppWidgetHostView) view).setContainerItemId(-1);
                    }
                    DragAnimationOperator dragAnimationOperator = DragAnimationOperator.Companion.getDragAnimationOperator(view);
                    if (dragAnimationOperator != null) {
                        dragAnimationOperator.finish();
                    }
                    WorkspaceCellLayout workspaceCellLayout = kVarQ.f16511h;
                    WorkspaceViewModel workspaceViewModel = this.f19187e;
                    workspaceCellLayout.dropViewToCell(view, workspaceViewModel.I1, workspaceViewModel.J1, i0Var.d(), i0Var.e(), i0Var.getSpanX(), i0Var.getSpanY(), i0Var instanceof SpannableItem ? workspaceViewModel.K1 : null);
                }
            }
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void setUniversalSwitchAction(UniversalSwitchAction universalSwitchAction) {
        gi.k.m(universalSwitchAction, "<set-?>");
        this.I = universalSwitchAction;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.sdk.quickoption.DragListener
    public final boolean startDrag(BaseItem baseItem, View view, int i6, PointF pointF) {
        Point point;
        Point point2;
        gi.k.m(baseItem, "iconItem");
        gi.k.m(view, "view");
        this.f19201u.performHapticFeedback(view, VibratorUtil.Companion.getVIBRATION_DRAG_AND_DROP());
        Intent intent = new Intent();
        if (!(baseItem instanceof SpannableItem)) {
            intent.putExtra("iconsize", ((IconView) view).getIconStyle().getIconSize());
            intent.putExtra("id", baseItem.getId());
            if (baseItem instanceof AppItem) {
                AppItem appItem = (AppItem) baseItem;
                intent.putExtra(ParserConstants.ATTR_CLASS_NAME, appItem.getComponent().getComponentName().getClassName());
                intent.putExtra(ParserConstants.ATTR_PACKAGE_NAME, appItem.getComponent().getComponentName().getPackageName());
                intent.putExtra("user", appItem.getComponent().getUser().semGetIdentifier());
            }
        }
        ClipData clipData = new ClipData(intent.toUri(1), new String[]{"text/plain"}, new ClipData.Item(intent));
        if (pointF != null) {
            if (view instanceof SpannableView) {
                int[] iArr = new int[2];
                view.getLocationOnScreen(iArr);
                point2 = new Point((int) (pointF.x - iArr[0]), (int) (pointF.y - iArr[1]));
            } else {
                point2 = null;
            }
            point = point2;
        } else {
            point = null;
        }
        Point point3 = point;
        ArrayList arrayListC = uh.a.c(new DragItem(view, baseItem, point, null, 0, 24, null));
        WorkspaceViewModel workspaceViewModel = this.f19187e;
        MultiSelectMode multiSelectMode = (MultiSelectMode) workspaceViewModel.o0().getValue();
        if (multiSelectMode != null && multiSelectMode.getVisibility()) {
            MultiSelectPanel multiSelectPanelN = n();
            if (multiSelectPanelN != null) {
                ((DragItem) arrayListC.get(0)).setFromType(multiSelectPanelN.getSelectedItemsFromType().get(Integer.valueOf(((DragItem) arrayListC.get(0)).getItem().getId())));
            }
            int id2 = baseItem.getId();
            MultiSelectPanel multiSelectPanelN2 = n();
            if (multiSelectPanelN2 != null) {
                ArrayList<BaseItem> selectedItems = multiSelectPanelN2.getSelectedItems();
                ArrayList<BaseItem> arrayList = new ArrayList();
                for (Object obj : selectedItems) {
                    if (((BaseItem) obj).getId() != id2) {
                        arrayList.add(obj);
                    }
                }
                for (BaseItem baseItem2 : arrayList) {
                    IconView itemView = multiSelectPanelN2.getItemView(baseItem2);
                    if (itemView == null) {
                        throw new IllegalStateException("selected view is null".toString());
                    }
                    arrayListC.add(new DragItem(itemView, baseItem2, null, multiSelectPanelN2.getSelectedItemsFromType().get(Integer.valueOf(baseItem2.getId())), 0, 20, null));
                }
            }
        }
        if (arrayListC.size() != workspaceViewModel.f0(arrayListC).size()) {
            LogTagBuildersKt.info(this, "Cancel drag because there is invalid drag item.");
            return false;
        }
        b2 b2Var = new b2(point3, view, arrayListC);
        DragShadowBuilderWrapper dragShadowBuilderWrapper = DragShadowBuilderWrapper.INSTANCE;
        View.DragShadowBuilder dragShadowBuilderCreateDragShadowBuilder = dragShadowBuilderWrapper.createDragShadowBuilder(view, b2Var, arrayListC, false);
        View.DragShadowBuilder dragShadowBuilderCreateDragShadowBuilder$default = DragShadowBuilderWrapper.createDragShadowBuilder$default(dragShadowBuilderWrapper, view, b2Var, arrayListC, false, 8, null);
        DragAnimationOperator dragAnimationOperator = DragAnimationOperator.Companion.getDragAnimationOperator(view);
        DragInfo dragInfo = new DragInfo(arrayListC, new DragType(HomeScreen.Normal.INSTANCE, HoneyType.WORKSPACE, null, 0, null, 28, null), new z(1, this), new la.f(7, dragAnimationOperator, this));
        if (workspaceViewModel.p0()) {
            workspaceViewModel.O().setDragInfo(dragInfo);
        }
        if (dragAnimationOperator == null) {
            boolean zStartDragAndDrop = view.startDragAndDrop(clipData, dragShadowBuilderCreateDragShadowBuilder$default, dragInfo, 1049344);
            if (!zStartDragAndDrop) {
                return zStartDragAndDrop;
            }
            view.setVisibility(4);
            return zStartDragAndDrop;
        }
        if (view.startDragAndDrop(clipData, dragShadowBuilderCreateDragShadowBuilder, dragInfo, 1049344)) {
            DragAnimationOperator.DefaultImpls.startDrag$default(dragAnimationOperator, arrayListC, 0.0f, new la.g(view, dragShadowBuilderCreateDragShadowBuilder$default, 2), 2, null);
            return true;
        }
        LogTag logTag = this.f19196p;
        Scrollable scrollable = logTag instanceof Scrollable ? (Scrollable) logTag : null;
        if (scrollable != null) {
            scrollable.skipScroll();
        }
        return false;
    }

    public final boolean u(Honey honey, lf.g0 g0Var, View view) {
        String string;
        HoneyData data = honey.getData();
        Bundle bundleData = data != null ? data.getBundleData() : null;
        String str = (bundleData == null || (string = bundleData.getString(SharedDataConstants.STACKED_WIDGET_LABEL_KEY)) == null) ? "" : string;
        String string2 = bundleData != null ? bundleData.getString("component") : null;
        g0Var.f16939s = string2 != null ? string2 : "";
        g0Var.f16940t = bundleData != null ? bundleData.getInt(SharedDataConstants.CURRENT_STACKED_WIDGET_ID) : -1;
        VibratorUtil.performHapticFeedback$default(this.f19201u, view, 0, 2, null);
        return t(this, view, g0Var.w, g0Var, str, false, 16);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void updateItemAccessibility(int i6) {
        ArrayList arrayList = this.B;
        ArrayList<WorkspaceCellLayout> arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(((r1) it.next()).f19245h.f16511h);
        }
        for (WorkspaceCellLayout workspaceCellLayout : arrayList2) {
            gi.k.l(workspaceCellLayout, "cellLayout");
            int childCount = workspaceCellLayout.getChildCount();
            for (int i10 = 0; i10 < childCount; i10++) {
                View childAt = workspaceCellLayout.getChildAt(i10);
                gi.k.l(childAt, "getChildAt(index)");
                childAt.setImportantForAccessibility(i6);
            }
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void updateItemForKeyboard(int i6) {
        ArrayList arrayList = this.B;
        ArrayList<WorkspaceCellLayout> arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(((r1) it.next()).f19245h.f16511h);
        }
        for (WorkspaceCellLayout workspaceCellLayout : arrayList2) {
            gi.k.l(workspaceCellLayout, "cellLayout");
            int childCount = workspaceCellLayout.getChildCount();
            for (int i10 = 0; i10 < childCount; i10++) {
                View childAt = workspaceCellLayout.getChildAt(i10);
                gi.k.l(childAt, "getChildAt(index)");
                childAt.setFocusable(i6);
            }
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView.FastRecyclerViewAdapter
    public final void updatePageAccessibility(int i6) {
        ArrayList arrayList = this.B;
        ArrayList arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((r1) it.next()).f19186e.setImportantForAccessibility(i6);
            arrayList2.add(mm.n.f17980a);
        }
    }

    public final void v(int i6, int i10) {
        ArrayList arrayList = this.B;
        int size = arrayList.size();
        LogTagBuildersKt.info(this, "updateContentDescription, pageHolders size=" + size);
        int iMax = Integer.max(0, i6);
        int iMin = Integer.min(i10, size + (-1));
        if (iMax > iMin) {
            return;
        }
        while (true) {
            Object obj = arrayList.get(iMax);
            gi.k.l(obj, "pageHolders[index]");
            r1 r1Var = (r1) obj;
            LogTagBuildersKt.info(this, "updateContentDescription, " + iMax + ", " + r1Var);
            HoneyPot honeyPot = this.f19196p;
            int i11 = iMax + 1;
            String string = honeyPot.getContext().getString(R.string.default_scroll_format, Integer.valueOf(i11), Integer.valueOf(size));
            gi.k.l(string, "parentHoney.context.getS…       size\n            )");
            r1Var.f19186e.setContentDescription(string);
            String string2 = honeyPot.getContext().getString(R.string.remove_page_button);
            gi.k.l(string2, "parentHoney.context.getS…tring.remove_page_button)");
            String string3 = honeyPot.getContext().getString(R.string.accessibility_button);
            gi.k.l(string3, "parentHoney.context.getS…ing.accessibility_button)");
            r1Var.f19245h.f16510e.getRoot().setContentDescription(string + ", " + string2 + ", " + string3);
            if (iMax == iMin) {
                return;
            } else {
                iMax = i11;
            }
        }
    }

    public final void w(int i6, boolean z2) {
        IconView iconView;
        Object next;
        MultiSelectPanel multiSelectPanelN;
        Iterator it = this.A.iterator();
        do {
            iconView = null;
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((lf.i0) next).getItem().getId() == i6));
        lf.i0 i0Var = (lf.i0) next;
        if (i0Var == null || (multiSelectPanelN = n()) == null) {
            return;
        }
        if (!z2) {
            multiSelectPanelN.removeItem(i0Var.getItem());
            return;
        }
        BaseItem item = i0Var.getItem();
        BaseItem item2 = i0Var.getItem();
        ArrayList arrayList = this.B;
        ArrayList<WorkspaceCellLayout> arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
        Iterator it2 = arrayList.iterator();
        while (it2.hasNext()) {
            arrayList2.add(((r1) it2.next()).f19245h.f16511h);
        }
        loop2: for (WorkspaceCellLayout workspaceCellLayout : arrayList2) {
            gi.k.l(workspaceCellLayout, "cellLayout");
            int childCount = workspaceCellLayout.getChildCount();
            for (int i10 = 0; i10 < childCount; i10++) {
                View childAt = workspaceCellLayout.getChildAt(i10);
                gi.k.l(childAt, "getChildAt(index)");
                if (childAt instanceof IconView) {
                    IconView iconView2 = (IconView) childAt;
                    if (iconView2.getItemId() == item2.getId()) {
                        iconView = iconView2;
                        break loop2;
                    }
                }
            }
        }
        multiSelectPanelN.addItem(item, iconView, new DragType(HomeScreen.Normal.INSTANCE, HoneyType.WORKSPACE, null, 0, null, 28, null));
    }
}
