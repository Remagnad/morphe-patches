package com.honeyspace.ui.honeypots.workspace.presentation;

import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.app.Application;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.LightingColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.support.v4.media.e;
import android.util.ArrayMap;
import android.util.AttributeSet;
import android.util.Size;
import android.view.DragEvent;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.ImageView;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ObservableArrayList;
import androidx.dynamicanimation.animation.i;
import androidx.dynamicanimation.animation.p;
import androidx.dynamicanimation.animation.q;
import androidx.dynamicanimation.animation.r;
import androidx.lifecycle.ViewModelKt;
import androidx.recyclerview.widget.t2;
import cn.f;
import cn.m;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.PopupFolderMode;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.EmptyItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.PendingItem;
import com.honeyspace.sdk.source.entity.SpannableItem;
import com.honeyspace.sdk.source.entity.StackedWidgetItem;
import com.honeyspace.sdk.source.entity.WidgetItem;
import com.honeyspace.sdk.transition.SearchableView;
import com.honeyspace.transition.utils.GraphicsUtils;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.GridOccupancy;
import com.honeyspace.ui.common.accessibility.DragAnnouncer;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import com.honeyspace.ui.common.drag.DragAnimationOperator;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DragOutlineProvider;
import com.honeyspace.ui.common.drag.DragType;
import com.honeyspace.ui.common.drag.DropTarget;
import com.honeyspace.ui.common.drag.OtherType;
import com.honeyspace.ui.common.drag.OutlineStyleProvider;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.FolderIconSupplier;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.model.FolderStyle;
import com.honeyspace.ui.common.pagereorder.PageReorder;
import com.honeyspace.ui.common.util.LauncherAnimUtils;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostView;
import com.honeyspace.ui.common.widget.ResizableFrameHolder;
import com.honeyspace.ui.common.widget.ResizeResult;
import com.honeyspace.ui.common.widget.SpannableView;
import com.honeyspace.ui.common.widget.WidgetDropAcceptable;
import com.honeyspace.ui.common.widget.WidgetFocusOutlineHolder;
import com.honeyspace.ui.common.widget.WidgetResizableFrameListener;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import e2.a;
import f3.c;
import f9.y1;
import gi.k;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Stack;
import java.util.concurrent.CancellationException;
import java.util.concurrent.CopyOnWriteArrayList;
import jc.c0;
import jc.q1;
import jc.r1;
import ka.s;
import kf.l;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import lf.b;
import lf.i0;
import lf.x;
import mm.j;
import mm.n;
import ne.d;
import of.a0;
import of.f0;
import of.g0;
import of.h0;
import of.j0;
import of.k0;
import of.l0;
import of.n0;
import of.o0;
import of.p0;
import of.r0;
import of.s0;
import of.v;
import of.w;
import of.w0;
import of.x0;
import of.y;
import of.z;
import pf.m0;
import pf.v0;
import x0.h;

/* JADX INFO: loaded from: classes2.dex */
public final class WorkspaceCellLayout extends CellLayout implements View.OnDragListener, WidgetResizableFrameListener {
    public static final /* synthetic */ int I = 0;
    public DragInfo A;
    public ObjectAnimator B;
    public final j C;
    public DragAnimationOperator D;
    public w E;
    public boolean F;
    public final j G;
    public DragAnnouncer H;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f7485e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public WidgetSizeUtil f7486h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ResizableFrameHolder f7487i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public WidgetFocusOutlineHolder f7488j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final j f7489k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final j f7490l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final j f7491m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final j f7492n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final j f7493o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Point f7494p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public x0 f7495q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final j f7496r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public Point f7497s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public Point f7498t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public Job f7499u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f7500v;
    public Job w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public IconView f7501x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public Job f7502y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public Job f7503z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public WorkspaceCellLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f7485e = "WorkspaceCellLayout";
        this.f7489k = k.G(new h0(this, 0));
        this.f7490l = k.G(new h0(this, 4));
        this.f7491m = k.G(new h0(this, 7));
        this.f7492n = k.G(new h0(this, 3));
        int i6 = 1;
        this.f7493o = k.G(new h0(this, i6));
        this.f7494p = new Point(0, 0);
        this.f7496r = k.G(new h0(this, 2));
        this.f7498t = new Point(-1, -1);
        this.C = k.G(new h0(this, 6));
        this.G = k.G(new h0(this, 5));
        setOnDragListener(this);
        setOnClickListener(new a(25, this));
        setOnLongClickListener(new yd.a(this, i6));
        setHapticFeedbackEnabled(false);
        setOnDropViewToCellFinished(new q1(11, this));
    }

    public static void c(WorkspaceCellLayout workspaceCellLayout) {
        k.m(workspaceCellLayout, "this$0");
        workspaceCellLayout.getViewModel().Q1.mo181invoke();
    }

    public static void d(WorkspaceCellLayout workspaceCellLayout) {
        k.m(workspaceCellLayout, "this$0");
        if (!((Boolean) workspaceCellLayout.getViewModel().O1.mo181invoke()).booleanValue()) {
            LogTagBuildersKt.info(workspaceCellLayout, "skip goToHomeScreen except when in PageEdit");
            return;
        }
        if (workspaceCellLayout.getPageReorder().isStartedSpringAnimation()) {
            LogTagBuildersKt.info(workspaceCellLayout, "skip goToHomeScreen when reorder");
        } else if (workspaceCellLayout.getViewModel().L1) {
            LogTagBuildersKt.info(workspaceCellLayout, "skip goToHomeScreen when stateChanging");
        } else {
            workspaceCellLayout.getViewModel().R1.mo181invoke();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final kf.k getBinding() {
        return (kf.k) this.f7489k.getValue();
    }

    private final ClipDataHelper getClipDataHelper() {
        return (ClipDataHelper) this.f7493o.getValue();
    }

    private final x0 getDragOperation() {
        x0 x0Var = this.f7495q;
        if (x0Var != null) {
            return x0Var;
        }
        x0 x0Var2 = new x0(this, getViewModel());
        int pageIndex = getPageIndex();
        int pageId = getPageId();
        int visibility = getVisibility();
        StringBuilder sbS = e.s("dragOperation has not been initialized, pageIndex = ", pageIndex, ", pageId = ", pageId, ", visible? ");
        sbS.append(visibility);
        LogTagBuildersKt.warn(this, sbS.toString());
        return x0Var2;
    }

    private final WorkspaceFastRecyclerViewModel getFrvModel() {
        return (WorkspaceFastRecyclerViewModel) this.f7496r.getValue();
    }

    private final int getPageId() {
        return getViewModel().Y(getPageIndex());
    }

    private final PageReorder getPageReorder() {
        return (PageReorder) this.f7492n.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final HoneyPot getParentHoney() {
        return (HoneyPot) this.f7490l.getValue();
    }

    private final SALogging getSaLogging() {
        return (SALogging) this.G.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final a0 getStackedWidgetCreateModeBackgroundHolder() {
        return (a0) this.C.getValue();
    }

    private final Job getStackedWidgetMaximumToastJob() {
        return BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new n0(this, null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final WorkspaceViewModel getViewModel() {
        return (WorkspaceViewModel) this.f7491m.getValue();
    }

    public static final void i(View view, WorkspaceCellLayout workspaceCellLayout) {
        i0 i0VarT;
        workspaceCellLayout.getClass();
        if (view instanceof SpannableView) {
            ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
            CellLayout.LayoutParams layoutParams2 = layoutParams instanceof CellLayout.LayoutParams ? (CellLayout.LayoutParams) layoutParams : null;
            if (layoutParams2 == null || (i0VarT = workspaceCellLayout.t(new Point(layoutParams2.getCellX(), layoutParams2.getCellY()))) == null) {
                return;
            }
            workspaceCellLayout.I(i0VarT.getId(), true);
        }
    }

    public static final void j(WorkspaceCellLayout workspaceCellLayout, IconView iconView, List list) {
        if (workspaceCellLayout.getRootView() != null) {
            FolderIconView folderIconView = null;
            if (iconView instanceof FolderIconView) {
                k.k(iconView, "null cannot be cast to non-null type com.honeyspace.sdk.transition.SearchableView");
                int itemId = iconView.getItemId();
                WorkspaceViewModel.v(workspaceCellLayout.getViewModel(), itemId, list, false, true);
                WorkspaceViewModel viewModel = workspaceCellLayout.getViewModel();
                i0 i0VarH0 = viewModel.h0(itemId);
                if (i0VarH0 != null) {
                    viewModel.T1.l(i0VarH0, null);
                    return;
                }
                return;
            }
            ViewGroup.LayoutParams layoutParams = iconView.getLayoutParams();
            k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
            int cellX = ((CellLayout.LayoutParams) layoutParams).getCellX();
            ViewGroup.LayoutParams layoutParams2 = iconView.getLayoutParams();
            k.k(layoutParams2, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
            int cellY = ((CellLayout.LayoutParams) layoutParams2).getCellY();
            workspaceCellLayout.getOccupied().markCells(cellX, cellY, 1, 1, false);
            WorkspaceViewModel viewModel2 = workspaceCellLayout.getViewModel();
            int itemId2 = iconView.getItemId();
            viewModel2.getClass();
            k.m(list, "dragItemList");
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(viewModel2), null, null, new m0(viewModel2, itemId2, list, null), 3, null);
            FolderIconView folderChildAt = workspaceCellLayout.getFolderChildAt(cellX, cellY);
            if (folderChildAt != null) {
                folderChildAt.setVisibility(4);
                folderIconView = folderChildAt;
            }
            k.k(folderIconView, "null cannot be cast to non-null type com.honeyspace.sdk.transition.SearchableView");
            WorkspaceViewModel.v(workspaceCellLayout.getViewModel(), folderIconView.getItemId(), list, true, true);
            folderIconView.setVisibility(0);
            ViewExtensionKt.removeFromParent(iconView);
            workspaceCellLayout.getOccupied().markCells(cellX, cellY, 1, 1, true);
            folderIconView.post(new s(folderIconView, 3));
        }
    }

    public static boolean v(i0 i0Var, BaseItem baseItem) {
        Point point;
        if (baseItem instanceof PendingItem) {
            PendingItem pendingItem = (PendingItem) baseItem;
            point = new Point(pendingItem.getSpanX(), pendingItem.getSpanY());
        } else if (baseItem instanceof SpannableItem) {
            SpannableItem spannableItem = (SpannableItem) baseItem;
            point = new Point(spannableItem.getSpanX(), spannableItem.getSpanY());
        } else {
            point = null;
        }
        return i0Var != null && point != null && i0Var.getSpanX() == point.x && i0Var.getSpanY() == point.y;
    }

    /* JADX WARN: Code duplicated, block: B:49:0x0141  */
    /* JADX WARN: Code duplicated, block: B:51:0x0145  */
    public final void A(DragItem dragItem, WidgetDropAcceptable widgetDropAcceptable, Point point, DragType dragType) {
        View view;
        y yVar;
        int i6 = 0;
        if (u(dragItem, widgetDropAcceptable)) {
            View view2 = widgetDropAcceptable.getView();
            Rect rect = new Rect(view2.getLeft(), view2.getTop(), view2.getRight(), view2.getBottom());
            float f10 = 2;
            float fWidth = (rect.width() * 0.8f) / f10;
            float fHeight = (rect.height() * 0.8f) / f10;
            if (((float) point.x) >= ((float) rect.centerX()) - fWidth && ((float) point.x) <= ((float) rect.centerX()) + fWidth && ((float) point.y) >= ((float) rect.centerY()) - fHeight && ((float) point.y) <= ((float) rect.centerY()) + fHeight) {
                o();
                H();
                if (this.f7500v != 2) {
                    LogTagBuildersKt.info(this, "show StackedWidgetBg");
                    a0 stackedWidgetCreateModeBackgroundHolder = getStackedWidgetCreateModeBackgroundHolder();
                    View view3 = widgetDropAcceptable.getView();
                    stackedWidgetCreateModeBackgroundHolder.getClass();
                    k.m(view3, "targetView");
                    stackedWidgetCreateModeBackgroundHolder.f18934c = view3;
                    CopyOnWriteArrayList copyOnWriteArrayList = stackedWidgetCreateModeBackgroundHolder.f18935d;
                    Iterator it = copyOnWriteArrayList.iterator();
                    do {
                        if (!it.hasNext()) {
                            yVar = null;
                            break;
                        }
                        yVar = (y) it.next();
                    } while (!k.d(yVar.f19375a, view3));
                    if (yVar != null) {
                        yVar.b();
                    } else {
                        y yVar2 = new y(view3, stackedWidgetCreateModeBackgroundHolder.f18932a, stackedWidgetCreateModeBackgroundHolder.f18933b, new z(0, stackedWidgetCreateModeBackgroundHolder));
                        copyOnWriteArrayList.add(yVar2);
                        yVar2.b();
                    }
                    ArrayList arrayList = new ArrayList();
                    for (Object obj : copyOnWriteArrayList) {
                        if (!k.d(((y) obj).f19375a, stackedWidgetCreateModeBackgroundHolder.f18934c)) {
                            arrayList.add(obj);
                        }
                    }
                    Iterator it2 = arrayList.iterator();
                    while (it2.hasNext()) {
                        ((y) it2.next()).a();
                    }
                }
                if (this.f7502y == null && !(dragItem.getItem() instanceof PendingItem) && (view = dragItem.getView()) != null) {
                    this.f7502y = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new of.m0(widgetDropAcceptable.getDropTargetType() == 0 ? 2000L : 800L, this, widgetDropAcceptable, view, dragItem.getItem(), dragType, null), 3, null);
                }
                i6 = 2;
            } else {
                if (this.f7500v == 2) {
                    getStackedWidgetCreateModeBackgroundHolder().a();
                }
                p();
            }
        } else {
            if (this.f7500v == 2) {
                getStackedWidgetCreateModeBackgroundHolder().a();
            }
            p();
        }
        this.f7500v = i6;
    }

    public final void B(IconView iconView, DragItem dragItem) {
        BaseItem item = dragItem.getItem();
        k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PendingItem");
        PendingItem pendingItem = (PendingItem) item;
        pendingItem.setFolderTargetView(iconView);
        WorkspaceViewModel viewModel = getViewModel();
        o0 o0Var = new o0(0, this);
        viewModel.getClass();
        viewModel.f7620t1 = o0Var;
        getViewModel().P0(pendingItem);
        q(iconView, false);
        this.f7501x = null;
    }

    public final void C(WidgetDropAcceptable widgetDropAcceptable, View view, BaseItem baseItem) {
        WorkspaceViewModel viewModel = getViewModel();
        viewModel.getClass();
        k.m(baseItem, "widgetItem");
        LogTagBuildersKt.info(viewModel, "onWidgetDropOntoWidgetDropTarget");
        int dropTargetType = widgetDropAcceptable.getDropTargetType();
        Object obj = null;
        ObservableArrayList observableArrayList = viewModel.f7578e0;
        if (dropTargetType != 0 || !(widgetDropAcceptable instanceof HoneyAppWidgetHostView)) {
            if (widgetDropAcceptable.getDropTargetType() == 1) {
                for (Object obj2 : observableArrayList) {
                    if (((i0) obj2).getId() == widgetDropAcceptable.getContainerId()) {
                        obj = obj2;
                        break;
                    }
                }
                i0 i0Var = (i0) obj;
                if (i0Var != null) {
                    if (baseItem instanceof PendingItem) {
                        PendingItem pendingItem = (PendingItem) baseItem;
                        int iY = viewModel.y(pendingItem.getComponentName(), pendingItem.getUser());
                        pendingItem.setWidgetId(iY);
                        if (viewModel.m0(pendingItem, iY)) {
                            viewModel.f7605o1 = pendingItem;
                            viewModel.f7608p1 = i0Var;
                            return;
                        }
                    }
                    viewModel.I(i0Var.c(), i0Var.d(), i0Var.e(), view, baseItem, false, null);
                    return;
                }
                return;
            }
            return;
        }
        for (Object obj3 : observableArrayList) {
            PopupAnchorInfo popupAnchorInfo = (i0) obj3;
            if ((popupAnchorInfo instanceof WidgetItem) && ((WidgetItem) popupAnchorInfo).getAppWidgetId() == ((HoneyAppWidgetHostView) widgetDropAcceptable).getAppWidgetId()) {
                obj = obj3;
                break;
            }
        }
        i0 i0Var2 = (i0) obj;
        if (i0Var2 != null) {
            LogTagBuildersKt.info(viewModel, "create StackedWidget with Drag & Drop");
            viewModel.e0().d(false);
            if (baseItem instanceof PendingItem) {
                PendingItem pendingItem2 = (PendingItem) baseItem;
                int iY2 = viewModel.y(pendingItem2.getComponentName(), pendingItem2.getUser());
                pendingItem2.setWidgetId(iY2);
                if (viewModel.m0(pendingItem2, iY2)) {
                    viewModel.f7605o1 = pendingItem2;
                    viewModel.f7608p1 = i0Var2;
                    return;
                }
            }
            viewModel.F(i0Var2);
            viewModel.I(i0Var2.c(), i0Var2.d(), i0Var2.e(), view, baseItem, false, null);
        }
    }

    public final void D(View view, x xVar) {
        Context context = getContext();
        k.l(context, "context");
        LogTagBuildersKt.infoToFile$default(this, context, ViewExtensionKt.getViewScope(this), view + " min span is larger than current span, spanX : " + xVar.f17073d + ", spanY : " + xVar.f17074e + ", minSpanX : " + xVar.f17075f + ", minSpanY : " + xVar.f17076g, null, 8, null);
    }

    public final void E(View view) {
        Object next;
        k.m(view, "view");
        Iterator<T> it = getParentHoney().getHoneys().iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!k.d(((Honey) next).getView(), view));
        Honey honey = (Honey) next;
        if (honey != null) {
            HoneyPot.removeHoney$default(getParentHoney(), honey, false, 2, null);
        }
    }

    public final boolean F(x xVar, int i6) {
        boolean z2;
        Point point;
        Point point2 = xVar.f17072c;
        setIsBounceNeeded(i6 == 2);
        int i10 = -1;
        if (!k.d(this.f7498t, point2)) {
            int i11 = point2.x;
            int i12 = point2.y;
            if (getViewModel().t0(new Rect(i11, i12, xVar.f17073d + i11, xVar.f17074e + i12), getPageIndex(), -1)) {
                LogTagBuildersKt.info(this, "reorder swap");
                x0 dragOperation = getDragOperation();
                if (dragOperation != null) {
                    dragOperation.h(getPageIndex());
                }
                x0 dragOperation2 = getDragOperation();
                if (dragOperation2 != null) {
                    Point point3 = xVar.f17072c;
                    Rect rectD = dragOperation2.d(point3.x, point3.y, xVar.f17073d, xVar.f17074e);
                    rectD.offset(xVar.f17070a - rectD.centerX(), xVar.f17071b - rectD.centerY());
                    Rect rect = new Rect();
                    ArrayList arrayList = dragOperation2.f19349j;
                    WorkspaceViewModel workspaceViewModel = dragOperation2.f19347h;
                    workspaceViewModel.V(xVar, rect, arrayList, -1);
                    dragOperation2.j(rect, xVar, i6);
                    w0 w0Var = new w0();
                    dragOperation2.g(xVar, dragOperation2.f19357r, w0Var, -1);
                    if (w0Var.f19330d) {
                        ArrayMap arrayMap = new ArrayMap();
                        ArrayMap arrayMap2 = w0Var.f19327a;
                        int i13 = xVar.f17077h;
                        workspaceViewModel.d0(arrayMap2, arrayMap, i13);
                        workspaceViewModel.D0(arrayMap, i13, -1);
                    }
                    z2 = w0Var.f19330d;
                } else {
                    z2 = false;
                }
                if (z2) {
                    LogTagBuildersKt.info(this, "reorder success targetCell=" + point2);
                    r();
                    point = new Point(point2);
                } else {
                    LogTagBuildersKt.info(this, "reorder fail");
                    H();
                    if (!getViewModel().Q(new int[2], getViewModel().Y(getPageIndex()), point2.x, point2.y, xVar.f17073d, xVar.f17074e, point2, false) && i6 != 3 && getBackground().getAlpha() != 255) {
                        ObjectAnimator objectAnimator = this.B;
                        if (objectAnimator != null) {
                            objectAnimator.cancel();
                        }
                        Drawable background = getBackground();
                        LayerDrawable layerDrawable = background instanceof LayerDrawable ? (LayerDrawable) background : null;
                        if (layerDrawable != null) {
                            layerDrawable.setColorFilter(new LightingColorFilter(getResources().getColor(R.color.rounded_full_page_bg_color, null), 0));
                            Drawable drawableFindDrawableByLayerId = layerDrawable.findDrawableByLayerId(R.id.page_background);
                            GradientDrawable gradientDrawable = drawableFindDrawableByLayerId instanceof GradientDrawable ? (GradientDrawable) drawableFindDrawableByLayerId : null;
                            if (gradientDrawable != null) {
                                gradientDrawable.setStroke(1, getResources().getColor(R.color.rounded_full_page_stroke_color, null));
                            }
                            int dimensionPixelSize = getResources().getDimensionPixelSize(R.dimen.cell_bg_padding);
                            layerDrawable.setBounds(0 - Math.max(0, dimensionPixelSize - this.f7494p.x), 0 - Math.max(0, dimensionPixelSize - this.f7494p.y), Math.max(0, dimensionPixelSize - this.f7494p.x) + getWidth(), Math.max(0, dimensionPixelSize - this.f7494p.y) + getHeight());
                        }
                        ObjectAnimator objectAnimatorOfInt = ObjectAnimator.ofInt(getBackground(), LauncherAnimUtils.INSTANCE.getDRAWABLE_ALPHA(), 0, ScoverState.TYPE_NFC_SMART_COVER);
                        objectAnimatorOfInt.setDuration(200L);
                        objectAnimatorOfInt.start();
                        this.B = objectAnimatorOfInt;
                    }
                    WorkspaceViewModel viewModel = getViewModel();
                    if (viewModel.f7599m1 == null) {
                        i10 = -1;
                        point = new Point(-1, -1);
                    } else {
                        i10 = -1;
                        i0 i0Var = viewModel.f7599m1;
                        k.j(i0Var);
                        int iD = i0Var.d();
                        i0 i0Var2 = viewModel.f7599m1;
                        k.j(i0Var2);
                        point = new Point(iD, i0Var2.e());
                    }
                }
                this.f7498t = point;
            } else {
                LogTagBuildersKt.info(this, "reorder revert");
                r();
                H();
                this.f7498t = new Point(point2);
            }
            if (!isOccupied(point2.x, point2.y, xVar.f17073d, xVar.f17074e)) {
                k(xVar.f17073d, xVar.f17074e, this.f7498t);
            }
        }
        return !i4.e.w(i10, i10, this.f7498t);
    }

    public final void G() {
        int childCount = getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = getChildAt(i6);
            k.l(childAt, "getChildAt(index)");
            if (childAt instanceof IconView) {
                IconView iconView = (IconView) childAt;
                if (iconView.isRunningBounceAnimation()) {
                    iconView.stopBounceAnimation();
                }
            }
        }
    }

    public final void H() {
        Object next;
        i0 i0Var;
        WorkspaceViewModel viewModel = getViewModel();
        viewModel.getClass();
        ArrayList arrayList = new ArrayList();
        ObservableArrayList<i0> observableArrayList = viewModel.X0;
        for (i0 i0Var2 : observableArrayList) {
            Iterator<T> it = viewModel.f7578e0.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                } else {
                    next = it.next();
                    i0Var = (i0) next;
                }
            } while (!(i0Var.getId() == i0Var2.getId() && !(i0Var.d() == i0Var2.d() && i0Var.e() == i0Var2.e() && i0Var.c() == i0Var2.c())));
            i0 i0Var3 = (i0) next;
            if (i0Var3 != null) {
                i0Var3.f16964i = false;
                arrayList.add(i0Var3);
            }
        }
        observableArrayList.clear();
        if (!arrayList.isEmpty()) {
            observableArrayList.addAll(arrayList);
            observableArrayList.clear();
        }
        x0 dragOperation = getDragOperation();
        if (dragOperation != null) {
            dragOperation.h(getPageIndex());
        }
    }

    public final void I(int i6, boolean z2) {
        Object next;
        i0 i0Var;
        FastRecyclerView frViewTypeParent = getFrViewTypeParent();
        if (frViewTypeParent != null && frViewTypeParent.isScrolling()) {
            LogTagBuildersKt.info(this, "showResizableFrame - ignored by scroll");
            return;
        }
        Iterator<T> it = getViewModel().f0.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            } else {
                next = it.next();
                i0Var = (i0) next;
            }
        } while (!((i0Var instanceof SpannableItem) && i0Var.getId() == i6));
        i0 i0Var2 = (i0) next;
        if (i0Var2 == null) {
            LogTagBuildersKt.info(this, "showResizableFrame - Item is not found");
            return;
        }
        KeyEvent.Callback childWithId = getChildWithId(i6);
        if (childWithId == null) {
            LogTagBuildersKt.info(this, "showResizableFrame - targetView is not found");
            return;
        }
        if (!(childWithId instanceof SpannableView)) {
            LogTagBuildersKt.info(this, "The view to drop is not widget view thus cancel showing resize frame");
            return;
        }
        this.f7497s = null;
        this.f7495q = new x0(this, getViewModel());
        if (this.D == null) {
            this.D = DragAnimationOperator.Companion.getDragAnimationOperator(this);
        }
        getViewModel().f7602n1 = i0Var2;
        getResizableFrameHolder().showResizeFrame((SpannableView) childWithId, this, this);
        boolean zIsResizable = getResizableFrameHolder().isResizable();
        if (!z2 || zIsResizable) {
            return;
        }
        ResizableFrameHolder.clearResizeFrameIfExists$default(getResizableFrameHolder(), null, 1, null);
    }

    public final void J(int i6) {
        Object next;
        i0 i0Var;
        Iterator<T> it = getViewModel().f0.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            } else {
                next = it.next();
                i0Var = (i0) next;
            }
        } while (!((i0Var instanceof SpannableItem) && i6 == i0Var.getWidgetId()));
        i0 i0Var2 = (i0) next;
        if (i0Var2 != null) {
            I(i0Var2.getId(), true);
        }
    }

    public final void K(int i6) {
        Object next;
        i0 i0Var;
        Iterator<T> it = getViewModel().f0.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            } else {
                next = it.next();
                i0Var = (i0) next;
            }
        } while (!((i0Var instanceof SpannableItem) && i0Var.getId() == i6));
        if (((i0) next) == null) {
            LogTagBuildersKt.info(this, "showWidgetFocusOutline - Item is not found");
            return;
        }
        KeyEvent.Callback childWithId = getChildWithId(i6);
        if (childWithId == null) {
            LogTagBuildersKt.info(this, "showWidgetFocusOutline - targetView is not found");
        } else if (childWithId instanceof SpannableView) {
            getWidgetFocusOutlineHolder().showWidgetFocusOutline((SpannableView) childWithId, this);
        } else {
            LogTagBuildersKt.info(this, "The view to drop is not widget view thus cancel showing resize frame");
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void L() {
        g0 g0Var;
        HashMap map = new HashMap();
        ObservableArrayList observableArrayList = getViewModel().f0;
        ArrayList<SpannableItem> arrayList = new ArrayList();
        for (Object obj : observableArrayList) {
            if (obj instanceof SpannableItem) {
                arrayList.add(obj);
            }
        }
        for (SpannableItem spannableItem : arrayList) {
            k.k(spannableItem, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.workspace.domain.model.WorkspaceItem");
            i0 i0Var = (i0) spannableItem;
            map.put(Integer.valueOf(i0Var.getId()), new g0(i0Var.d(), i0Var.e(), spannableItem.getSpanX(), spannableItem.getSpanY()));
        }
        f fVar = new f(m.z0(k9.a.B(this), c0.H));
        while (fVar.hasNext()) {
            SpannableView spannableView = (SpannableView) fVar.next();
            SearchableView searchableView = spannableView instanceof SearchableView ? (SearchableView) spannableView : null;
            if (searchableView != null && (g0Var = (g0) map.get(Integer.valueOf(searchableView.getItemId()))) != null) {
                spannableView.updateWidgetSize(g0Var.f19069c, g0Var.f19070d, new r0(this, spannableView, g0Var));
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void M() {
        g0 g0Var;
        HashMap map = new HashMap();
        ObservableArrayList observableArrayList = getViewModel().f0;
        ArrayList<SpannableItem> arrayList = new ArrayList();
        for (Object obj : observableArrayList) {
            if (obj instanceof SpannableItem) {
                arrayList.add(obj);
            }
        }
        for (SpannableItem spannableItem : arrayList) {
            k.k(spannableItem, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.workspace.domain.model.WorkspaceItem");
            i0 i0Var = (i0) spannableItem;
            map.put(Integer.valueOf(i0Var.getId()), new g0(i0Var.d(), i0Var.e(), spannableItem.getSpanX(), spannableItem.getSpanY()));
        }
        f fVar = new f(m.z0(k9.a.B(this), c0.I));
        while (fVar.hasNext()) {
            SpannableView spannableView = (SpannableView) fVar.next();
            SearchableView searchableView = spannableView instanceof SearchableView ? (SearchableView) spannableView : null;
            if (searchableView != null && (g0Var = (g0) map.get(Integer.valueOf(searchableView.getItemId()))) != null) {
                spannableView.updateWidgetSize(g0Var.f19069c, g0Var.f19070d, new s0(this, spannableView, g0Var));
            }
        }
    }

    @Override // com.honeyspace.ui.common.CellLayout
    public final void addItem(View view, int i6, int i10, int i11, int i12) {
        DragInfo dragInfo;
        k.m(view, "view");
        super.addItem(view, i6, i10, i11, i12);
        if (!this.F || (dragInfo = this.A) == null || dragInfo.getDragItems().isEmpty()) {
            return;
        }
        DragInfo dragInfo2 = this.A;
        k.j(dragInfo2);
        BaseItem item = dragInfo2.getDragItems().get(0).getItem();
        DragInfo dragInfo3 = this.A;
        k.j(dragInfo3);
        View view2 = dragInfo3.getDragItems().get(0).getView();
        if ((item instanceof PendingItem) && view2 != null && (view instanceof HoneyAppWidgetHostView)) {
            HoneyAppWidgetHostView honeyAppWidgetHostView = (HoneyAppWidgetHostView) view;
            if (((PendingItem) item).getWidgetId() == honeyAppWidgetHostView.getAppWidgetId()) {
                LogTagBuildersKt.info(this, "startPendingWidgetDropAnimationIfNeeded - widgetId: " + honeyAppWidgetHostView.getAppWidgetId());
                honeyAppWidgetHostView.setVisibility(4);
                final w wVar = new w(view2, this, view, new PointF(getViewModel().I1, getViewModel().J1), new p0(view, this));
                this.E = wVar;
                LogTagBuildersKt.info(wVar, "startAnimation");
                q qVar = new q(new p());
                r rVar = new r();
                rVar.b(200.0f);
                rVar.a(0.78f);
                qVar.f1943s = rVar;
                qVar.e(0.002f);
                qVar.b(new i() { // from class: of.u
                    @Override // androidx.dynamicanimation.animation.i
                    public final void a(androidx.dynamicanimation.animation.k kVar, float f10, float f11) {
                        w wVar2 = wVar;
                        gi.k.m(wVar2, "this$0");
                        PointF pointF = wVar2.f19321i;
                        float f12 = pointF.x;
                        PointF pointF2 = wVar2.f19322j;
                        float f13 = f12 - (pointF2.x * f10);
                        v vVar = wVar2.f19326n;
                        vVar.f19296a = f13;
                        vVar.f19297b = pointF.y - (pointF2.y * f10);
                        float f14 = 1.0f - f10;
                        float f15 = (f14 * 1.0f) + (0.1f * f10);
                        vVar.f19300e = f15;
                        if (f15 > 1.0f) {
                            vVar.f19300e = 1.0f;
                        } else if (f15 < 0.0f) {
                            vVar.f19300e = 0.0f;
                        }
                        PointF pointF3 = wVar2.f19323k;
                        vVar.f19298c = (pointF3.x * f10) + f14;
                        vVar.f19299d = (pointF3.y * f10) + f14;
                    }
                });
                qVar.a(new d(2, wVar));
                qVar.g(0.0f);
                qVar.k(1.0f);
            }
        }
    }

    @Override // com.honeyspace.ui.common.CellLayout
    public final void calculateCellSize(int i6, int i10) {
        n nVar;
        lf.s sVar = getViewModel().X;
        if (sVar != null) {
            StateFlow stateFlow = sVar.f17051o;
            int iC = ((b) stateFlow.getValue()).c() + ((b) stateFlow.getValue()).f();
            int iE = ((b) stateFlow.getValue()).e() + ((b) stateFlow.getValue()).d();
            lf.r rVar = sVar.f17049m;
            setCellLayoutWidth(rVar.R().x - iE);
            setCellLayoutHeight(rVar.R().y - iC);
            this.f7494p = sVar.f17052p.getIconPadding();
            nVar = n.f17980a;
        } else {
            nVar = null;
        }
        if (nVar == null) {
            setCellLayoutWidth(i6);
            setCellLayoutHeight(i10);
            this.f7494p = new Point(0, 0);
        }
        setCellWidth(getCellLayoutWidth() / getCellX());
        setCellHeight(getCellLayoutHeight() / getCellY());
    }

    @Override // com.honeyspace.ui.common.CellLayout
    public final CellLayout.LayoutParams createLayoutParams(View view, int i6, int i10, int i11, int i12) {
        k.m(view, "view");
        if (!(view instanceof HoneyAppWidgetHostView)) {
            return super.createLayoutParams(view, i6, i10, i11, i12);
        }
        HoneyAppWidgetHostView honeyAppWidgetHostView = (HoneyAppWidgetHostView) view;
        Point point = new Point(getCellX(), getCellY());
        WidgetSizeUtil widgetSizeUtil = getWidgetSizeUtil();
        Point pointJ0 = getViewModel().j0();
        if (pointJ0 == null) {
            pointJ0 = new Point(getCellLayoutWidth(), getCellLayoutHeight());
        }
        Size widgetSizePx = widgetSizeUtil.getWidgetSizePx(i11, i12, pointJ0, point, honeyAppWidgetHostView.getContext() instanceof Application);
        WidgetSizeUtil widgetSizeUtil2 = getWidgetSizeUtil();
        int width = widgetSizePx.getWidth();
        int height = widgetSizePx.getHeight();
        Point pointJ1 = getViewModel().j0();
        if (pointJ1 == null) {
            pointJ1 = new Point(getCellLayoutWidth(), getCellLayoutHeight());
        }
        ResizeResult resizeResultCalculateWidgetSize = widgetSizeUtil2.calculateWidgetSize(i11, i12, width, height, pointJ1);
        LogTagBuildersKt.info(this, "createLpForHostView - " + resizeResultCalculateWidgetSize);
        honeyAppWidgetHostView.setResizeScaleResult(resizeResultCalculateWidgetSize);
        CellLayout.LayoutParams layoutParams = new CellLayout.LayoutParams(i6, i10, i11, i12, resizeResultCalculateWidgetSize, null, false, 96, null);
        layoutParams.setup(getCellWidth(), getCellHeight(), getCellX(), isRtl());
        return layoutParams;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final View focusSearch(View view, int i6) {
        LogTagBuildersKt.info(this, "clearWidgetFocusOutline");
        getWidgetFocusOutlineHolder().clearWidgetFocusOutlineIfExists();
        return super.focusSearch(view, i6);
    }

    @Override // com.honeyspace.ui.common.CellLayout
    public int getPageIndex() {
        FastRecyclerView frViewTypeParent = getFrViewTypeParent();
        if (frViewTypeParent == null) {
            return 0;
        }
        ViewParent parent = getParent();
        return frViewTypeParent.indexOfChild(parent instanceof WorkspaceCellLayoutContainer ? (WorkspaceCellLayoutContainer) parent : null);
    }

    public final ResizableFrameHolder getResizableFrameHolder() {
        ResizableFrameHolder resizableFrameHolder = this.f7487i;
        if (resizableFrameHolder != null) {
            return resizableFrameHolder;
        }
        k.Z("resizableFrameHolder");
        throw null;
    }

    @Override // com.honeyspace.ui.common.CellLayout, android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f7485e;
    }

    public final WidgetFocusOutlineHolder getWidgetFocusOutlineHolder() {
        WidgetFocusOutlineHolder widgetFocusOutlineHolder = this.f7488j;
        if (widgetFocusOutlineHolder != null) {
            return widgetFocusOutlineHolder;
        }
        k.Z("widgetFocusOutlineHolder");
        throw null;
    }

    public final WidgetSizeUtil getWidgetSizeUtil() {
        WidgetSizeUtil widgetSizeUtil = this.f7486h;
        if (widgetSizeUtil != null) {
            return widgetSizeUtil;
        }
        k.Z("widgetSizeUtil");
        throw null;
    }

    @Override // com.honeyspace.ui.common.CellLayout
    public final void initAccessibilityMoveOperator(IconView iconView) {
        k.m(iconView, "iconView");
        FastRecyclerView frViewTypeParent = getFrViewTypeParent();
        if (frViewTypeParent != null) {
            AccessibilityUtils accessibilityUtils = getAccessibilityUtils();
            WorkspaceViewModel viewModel = getViewModel();
            FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = frViewTypeParent.getAdapter();
            setAccessibilityMoveOperator(new f0(iconView, accessibilityUtils, this, frViewTypeParent, viewModel, adapter != null ? adapter.getSharedData() : null));
        }
    }

    public final void k(int i6, int i10, Point point) {
        int cellX = isRtl() ? (getCellX() - point.x) - i6 : point.x;
        DragOutlineProvider dragOutlineProvider = getDragOutlineProvider();
        Context context = getContext();
        k.l(context, "context");
        dragOutlineProvider.checkAndUpdateDragOutlinePosition(context, new Point(cellX, point.y), getCellWidth(), getCellHeight(), (112 & 16) != 0 ? 1 : i6, (112 & 32) != 0 ? 1 : i10, (112 & 64) != 0 ? false : false);
    }

    public final void l() {
        Drawable background = getBackground();
        LayerDrawable layerDrawable = background instanceof LayerDrawable ? (LayerDrawable) background : null;
        if (layerDrawable != null) {
            layerDrawable.setColorFilter(null);
            Drawable drawableFindDrawableByLayerId = layerDrawable.findDrawableByLayerId(R.id.page_background);
            GradientDrawable gradientDrawable = drawableFindDrawableByLayerId instanceof GradientDrawable ? (GradientDrawable) drawableFindDrawableByLayerId : null;
            if (gradientDrawable != null) {
                gradientDrawable.setStroke(0, (ColorStateList) null);
            }
        }
    }

    public final void m() {
        IconView iconView = this.f7501x;
        if (iconView != null) {
            LogTagBuildersKt.info(this, "clearFolderBg " + getPageIndex() + " " + iconView);
            iconView.setFolderBackground(false, (um.a) null);
            this.f7501x = null;
        }
    }

    public final void n() {
        Job job = this.w;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.w = null;
    }

    public final void o() {
        LogTagBuildersKt.info(this, "clearReorderJob");
        Job job = this.f7499u;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.f7499u = null;
    }

    @Override // android.view.View.OnDragListener
    public final boolean onDrag(View view, DragEvent dragEvent) {
        return z(dragEvent, null);
    }

    @Override // com.honeyspace.ui.common.CellLayout, android.view.View
    public final void onDraw(Canvas canvas) {
        k.m(canvas, "canvas");
        a0 stackedWidgetCreateModeBackgroundHolder = getStackedWidgetCreateModeBackgroundHolder();
        stackedWidgetCreateModeBackgroundHolder.getClass();
        for (y yVar : stackedWidgetCreateModeBackgroundHolder.f18935d) {
            yVar.getClass();
            Paint paint = yVar.f19381g;
            paint.setStyle(Paint.Style.FILL);
            paint.setColor(GraphicsUtils.INSTANCE.getColorAlphaBound(yVar.f19382h, (int) (ScoverState.TYPE_NFC_SMART_COVER * yVar.f19384j)));
            View view = yVar.f19375a;
            float scaleX = ((view.getScaleX() * view.getWidth()) / 2.0f) + view.getLeft();
            float scaleY = ((view.getScaleY() * view.getHeight()) / 2.0f) + view.getTop();
            float scaleX2 = ((view.getScaleX() * view.getWidth()) * yVar.f19383i) / 2.0f;
            float scaleY2 = ((view.getScaleY() * view.getHeight()) * yVar.f19383i) / 2.0f;
            float dimensionPixelSize = yVar.f19376b.getDimensionPixelSize(R.dimen.widget_bg_radius);
            canvas.drawRoundRect(scaleX - scaleX2, scaleY - scaleY2, scaleX + scaleX2, scaleY2 + scaleY, dimensionPixelSize, dimensionPixelSize, paint);
        }
        super.onDraw(canvas);
        w wVar = this.E;
        if (wVar != null) {
            Bitmap bitmap = wVar.f19320h;
            if (bitmap.isRecycled()) {
                LogTagBuildersKt.warn(wVar, "update - widgetBitmap is recycled");
                return;
            }
            Paint paint2 = wVar.f19325m;
            float f10 = ScoverState.TYPE_NFC_SMART_COVER;
            v vVar = wVar.f19326n;
            paint2.setAlpha((int) (f10 * vVar.f19300e));
            Matrix matrix = new Matrix();
            matrix.setTranslate(vVar.f19296a, vVar.f19297b);
            matrix.preScale(vVar.f19298c, vVar.f19299d, bitmap.getWidth() / 2.0f, bitmap.getHeight() / 2.0f);
            canvas.drawBitmap(bitmap, matrix, paint2);
        }
    }

    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (((Boolean) getViewModel().O1.mo181invoke()).booleanValue()) {
            return true;
        }
        return super.onInterceptTouchEvent(motionEvent);
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        if (motionEvent != null) {
            MotionEvent motionEvent2 = motionEvent.getActionMasked() == 0 && ((Boolean) getViewModel().O1.mo181invoke()).booleanValue() && getFrvModel().isPageCenterOnScreen(getPageIndex()) && !getViewModel().L1 ? motionEvent : null;
            if (motionEvent2 != null) {
                PageReorder pageReorder = getPageReorder();
                Object parent = getParent();
                k.k(parent, "null cannot be cast to non-null type android.view.View");
                pageReorder.setupReorderingPage((View) parent, motionEvent2);
            }
        }
        return super.onTouchEvent(motionEvent);
    }

    @Override // com.honeyspace.ui.common.widget.WidgetResizableFrameListener
    public final void onWidgetResizableFrameClosed() {
        LogTagBuildersKt.info(this, "onWidgetResizableFrameClosed");
        G();
    }

    @Override // com.honeyspace.ui.common.widget.WidgetResizableFrameListener
    public final boolean onWidgetResizeReordered(Point point, Point point2, int i6, boolean z2) {
        boolean z3;
        k.m(point, "cell");
        k.m(point2, "cellSpan");
        LogTagBuildersKt.info(this, "onWidgetResizeReordered - " + z2);
        int i10 = 2;
        boolean z9 = false;
        if (z2) {
            WorkspaceViewModel viewModel = getViewModel();
            int pageIndex = getPageIndex();
            viewModel.getClass();
            viewModel.R0(pageIndex, point, point2, i6);
            WorkspaceViewModel.L(viewModel.f7578e0, new c(i6, 5), new r1(i6, i10, viewModel), y1.J);
            viewModel.W0();
            setIsBounceNeeded(false);
            return true;
        }
        x xVar = new x(0, 0, point, point2.x, point2.y, getPageIndex(), 355);
        Point point3 = xVar.f17072c;
        LogTagBuildersKt.info(this, "start widget resize reorder");
        setIsBounceNeeded(true);
        int i11 = point3.x;
        int i12 = point3.y;
        if (getViewModel().t0(new Rect(i11, i12, xVar.f17073d + i11, xVar.f17074e + i12), getPageIndex(), i6)) {
            LogTagBuildersKt.info(this, "widget resize collides");
            x0 dragOperation = getDragOperation();
            if (dragOperation != null) {
                dragOperation.h(getPageIndex());
            }
            x0 dragOperation2 = getDragOperation();
            if (dragOperation2 != null) {
                Rect rect = new Rect();
                ArrayList arrayList = dragOperation2.f19349j;
                WorkspaceViewModel workspaceViewModel = dragOperation2.f19347h;
                workspaceViewModel.V(xVar, rect, arrayList, i6);
                dragOperation2.j(rect, xVar, 2);
                w0 w0Var = new w0();
                dragOperation2.g(xVar, dragOperation2.f19357r, w0Var, i6);
                if (w0Var.f19330d) {
                    Point point4 = xVar.f17072c;
                    Point point5 = new Point(xVar.f17073d, xVar.f17074e);
                    int i13 = xVar.f17077h;
                    workspaceViewModel.R0(i13, point4, point5, i6);
                    ArrayMap arrayMap = new ArrayMap();
                    workspaceViewModel.d0(w0Var.f19327a, arrayMap, i13);
                    workspaceViewModel.D0(arrayMap, i13, i6);
                }
                z3 = w0Var.f19330d;
            } else {
                z3 = false;
            }
            if (z3) {
                GridOccupancy occupied = getOccupied();
                Point point6 = xVar.f17072c;
                occupied.markCells(point6.x, point6.y, xVar.f17073d, xVar.f17074e, true);
                z9 = !i4.e.w(-1, -1, point3);
            } else {
                LogTagBuildersKt.info(this, "reorder after widget resize fail");
            }
        } else {
            getViewModel().R0(getPageIndex(), point3, new Point(xVar.f17073d, xVar.f17074e), i6);
            H();
            LogTagBuildersKt.info(this, "widget resized with no collision");
            z9 = true;
        }
        return z9;
    }

    public final void p() {
        Job job = this.f7502y;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.f7502y = null;
    }

    public final void q(IconView iconView, boolean z2) {
        if (z2 && this.f7500v == 1) {
            return;
        }
        if (z2 || this.f7500v != 0) {
            FolderStyle folderStyle = getViewModel().folderStyle;
            if (folderStyle == null) {
                k.Z("folderStyle");
                throw null;
            }
            if (z2 && this.f7501x != null) {
                m();
            }
            if (iconView != null) {
                Resources resources = getContext().getResources();
                FolderIconSupplier.Companion companion = FolderIconSupplier.Companion;
                Context context = getContext();
                k.l(context, "context");
                int iconSize = iconView.getIconStyle().getIconSize();
                Context context2 = getContext();
                k.l(context2, "context");
                iconView.setFolderBackground(new BitmapDrawable(resources, FolderIconSupplier.Companion.createBackgroundBitmap$default(companion, context, iconSize, FolderStyle.getColoredBg$default(folderStyle, context2, 0, 2, null), folderStyle.isDefaultTheme(), folderStyle.getColor(0), false, 32, null)), z2);
            }
            LogTagBuildersKt.info(this, "drawFolderBg " + getPageIndex() + " " + iconView + " " + z2);
            if (!z2) {
                iconView = null;
            }
            this.f7501x = iconView;
        }
    }

    public final void r() {
        if (getBackground().getAlpha() == 0) {
            return;
        }
        ObjectAnimator objectAnimator = this.B;
        if (objectAnimator != null) {
            objectAnimator.cancel();
        }
        ObjectAnimator objectAnimatorOfInt = ObjectAnimator.ofInt(getBackground(), LauncherAnimUtils.INSTANCE.getDRAWABLE_ALPHA(), getBackground().getAlpha(), 0);
        objectAnimatorOfInt.setDuration(200L);
        objectAnimatorOfInt.addListener(new androidx.appcompat.widget.e(13, this));
        objectAnimatorOfInt.start();
        this.B = objectAnimatorOfInt;
    }

    public final ArrayList s(List list, DragEvent dragEvent, int i6) {
        ArrayList arrayList = new ArrayList();
        int[] iArr = new int[2];
        getLocationOnScreen(iArr);
        if (i6 < 1) {
            i6 = 1;
        }
        Iterator it = nm.m.S0(list, i6).iterator();
        while (it.hasNext()) {
            View view = ((DragItem) it.next()).getView();
            k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
            IconView iconView = (IconView) view;
            int iconSize = iconView.getIconStyle().getIconSize();
            ImageView imageViewCreateDropView = createDropView(iconView.getIcon(), dragEvent, iconSize, iArr);
            View rootView = getRootView();
            k.l(rootView, "rootView");
            ViewExtensionKt.addView(rootView, imageViewCreateDropView, new ViewGroup.LayoutParams(iconSize, iconSize));
            arrayList.add(imageViewCreateDropView);
        }
        return arrayList;
    }

    public void setPageIndex(int i6) {
    }

    public final void setResizableFrameHolder(ResizableFrameHolder resizableFrameHolder) {
        k.m(resizableFrameHolder, "<set-?>");
        this.f7487i = resizableFrameHolder;
    }

    public final void setWidgetFocusOutlineHolder(WidgetFocusOutlineHolder widgetFocusOutlineHolder) {
        k.m(widgetFocusOutlineHolder, "<set-?>");
        this.f7488j = widgetFocusOutlineHolder;
    }

    public final void setWidgetSizeUtil(WidgetSizeUtil widgetSizeUtil) {
        k.m(widgetSizeUtil, "<set-?>");
        this.f7486h = widgetSizeUtil;
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0048  */
    public final i0 t(Point point) {
        Object next;
        boolean z2;
        WorkspaceViewModel viewModel = getViewModel();
        int pageIndex = getPageIndex();
        viewModel.getClass();
        Iterator it = viewModel.U(pageIndex).iterator();
        while (it.hasNext()) {
            next = it.next();
            i0 i0Var = (i0) next;
            int iD = i0Var.d();
            int i6 = point.x;
            if (iD <= i6) {
                if (i6 < i0Var.getSpanX() + i0Var.d()) {
                    int iE = i0Var.e();
                    int i10 = point.y;
                    if (iE <= i10) {
                        if (i10 < i0Var.getSpanY() + i0Var.e()) {
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                    } else {
                        z2 = false;
                    }
                } else {
                    z2 = false;
                }
            } else {
                z2 = false;
            }
            if (z2) {
                return (i0) next;
            }
        }
        next = null;
        return (i0) next;
    }

    @Override // android.view.View
    public final String toString() {
        return super.toString() + " - visibility:" + getVisibility() + ", alpha:" + getAlpha();
    }

    public final boolean u(DragItem dragItem, WidgetDropAcceptable widgetDropAcceptable) {
        int spanY;
        int spanX;
        if (k.d(dragItem.getView(), widgetDropAcceptable)) {
            LogTagBuildersKt.info(this, "isAbleToCreateStackedWidget: false, Same widget");
            return false;
        }
        BaseItem item = dragItem.getItem();
        if (item instanceof PendingItem) {
            PendingItem pendingItem = (PendingItem) item;
            spanX = pendingItem.getSpanX();
            spanY = pendingItem.getSpanY();
        } else if (item instanceof WidgetItem) {
            WidgetItem widgetItem = (WidgetItem) item;
            spanX = widgetItem.getSpanX();
            spanY = widgetItem.getSpanY();
        } else {
            spanY = 1;
            spanX = 1;
        }
        if (spanX <= 1) {
            LogTagBuildersKt.info(this, "isAbleToCreateStackedWidget: can't create stacked widget. spanX=" + spanX);
            return false;
        }
        ViewGroup.LayoutParams layoutParams = widgetDropAcceptable.getView().getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
        CellLayout.LayoutParams layoutParams2 = (CellLayout.LayoutParams) layoutParams;
        return layoutParams2.getCellHSpan() == spanX && layoutParams2.getCellVSpan() == spanY;
    }

    public final x w(int i6, int i10, DragInfo dragInfo) {
        Point point;
        char c3;
        char c7;
        boolean z2;
        x xVar = new x(i6, i10, new Point(), 0, 0, getPageIndex(), 376);
        int i11 = 0;
        DragItem dragItem = dragInfo.getDragItems().get(0);
        int i12 = 2;
        int i13 = 1;
        if (dragItem.getItem() instanceof SpannableItem) {
            if (dragItem.getView() instanceof HoneyAppWidgetHostView) {
                BaseItem item = dragItem.getItem();
                k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.SpannableItem");
                int spanX = ((SpannableItem) item).getSpanX();
                BaseItem item2 = dragItem.getItem();
                k.k(item2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.SpannableItem");
                int spanY = ((SpannableItem) item2).getSpanY();
                View view = dragItem.getView();
                k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.common.widget.HoneyAppWidgetHostView");
                int minSpanX = ((HoneyAppWidgetHostView) view).getMinSpanX();
                View view2 = dragItem.getView();
                k.k(view2, "null cannot be cast to non-null type com.honeyspace.ui.common.widget.HoneyAppWidgetHostView");
                int minSpanY = ((HoneyAppWidgetHostView) view2).getMinSpanY();
                xVar.f17073d = spanX;
                xVar.f17074e = spanY;
                xVar.f17075f = minSpanX;
                xVar.f17076g = minSpanY;
            } else {
                BaseItem item3 = dragItem.getItem();
                k.k(item3, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.SpannableItem");
                int spanX2 = ((SpannableItem) item3).getSpanX();
                BaseItem item4 = dragItem.getItem();
                k.k(item4, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.SpannableItem");
                int spanY2 = ((SpannableItem) item4).getSpanY();
                xVar.f17073d = spanX2;
                xVar.f17074e = spanY2;
                xVar.f17075f = spanX2;
                xVar.f17076g = spanY2;
            }
            Point point2 = dragItem.getPoint();
            if (point2 != null) {
                xVar.f17078i = point2;
            }
        } else {
            BaseItem item5 = dragItem.getItem();
            if ((item5 instanceof PendingItem) && !((PendingItem) item5).isShortcut()) {
                BaseItem item6 = dragItem.getItem();
                k.k(item6, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PendingItem");
                PendingItem pendingItem = (PendingItem) item6;
                int spanX3 = pendingItem.getSpanX();
                int spanY3 = pendingItem.getSpanY();
                xVar.f17073d = spanX3;
                xVar.f17074e = spanY3;
                xVar.f17075f = spanX3;
                xVar.f17076g = spanY3;
                if (dragItem.getPoint() != null) {
                    point = dragItem.getPoint();
                } else {
                    View view3 = dragItem.getView();
                    point = view3 != null ? new Point(view3.getWidth() / 2, view3.getHeight() / 2) : null;
                }
                xVar.f17078i = point;
            }
        }
        x0 dragOperation = getDragOperation();
        if (dragOperation != null) {
            Stack stack = dragOperation.f19351l;
            boolean zIsEmpty = stack.isEmpty();
            int i14 = dragOperation.f19353n;
            int i15 = dragOperation.f19352m;
            if (zIsEmpty) {
                int i16 = i15 * i14;
                for (int i17 = 0; i17 < i16; i17++) {
                    stack.push(new Rect());
                }
            }
            Point point3 = xVar.f17078i;
            WorkspaceCellLayout workspaceCellLayout = dragOperation.f19346e;
            Number numberValueOf = point3 != null ? Integer.valueOf(point3.x - (workspaceCellLayout.isRtl() ? (workspaceCellLayout.getCellWidth() * xVar.f17073d) - (workspaceCellLayout.getCellWidth() / 2) : workspaceCellLayout.getCellWidth() / 2)) : Float.valueOf(((xVar.f17073d - 1) * workspaceCellLayout.getCellWidth()) / 2.0f);
            Point point4 = xVar.f17078i;
            Number numberValueOf2 = point4 != null ? Integer.valueOf(point4.y - (workspaceCellLayout.getCellHeight() / 2)) : Float.valueOf(((xVar.f17074e - 1) * workspaceCellLayout.getCellHeight()) / 2.0f);
            int iIntValue = xVar.f17070a - numberValueOf.intValue();
            int iIntValue2 = xVar.f17071b - numberValueOf2.intValue();
            int[] iArr = new int[2];
            Rect rect = new Rect(-1, -1, -1, -1);
            Stack stack2 = new Stack();
            if (!(xVar.f17075f <= 0 || xVar.f17076g <= 0 || xVar.f17073d <= 0 || xVar.f17074e <= 0)) {
                int i18 = xVar.f17073d;
                int i19 = i14 - (xVar.f17074e - 1);
                int i20 = 0;
                double d3 = Double.MAX_VALUE;
                while (i20 < i19) {
                    int i21 = i15 - (i18 - 1);
                    while (i11 < i21) {
                        int i22 = i19;
                        int[] iArr2 = new int[i12];
                        Rect rectD = dragOperation.d(i11, i20, i13, i13);
                        iArr2[0] = rectD.centerX();
                        iArr2[i13] = rectD.centerY();
                        Rect rect2 = (Rect) stack.pop();
                        x0 x0Var = dragOperation;
                        rect2.set(i11, i20, i11 - 1, i20 - 1);
                        Iterator it = stack2.iterator();
                        while (true) {
                            if (!it.hasNext()) {
                                z2 = false;
                                break;
                            }
                            if (((Rect) it.next()).contains(rect2)) {
                                z2 = true;
                                break;
                            }
                        }
                        stack2.push(rect2);
                        int i23 = i15;
                        x xVar2 = xVar;
                        int i24 = iIntValue2;
                        int i25 = iIntValue;
                        double dHypot = Math.hypot(iArr2[0] - iIntValue, iArr2[1] - iIntValue2);
                        if ((dHypot <= d3 && !z2) || rect2.contains(rect)) {
                            iArr[0] = i11;
                            iArr[1] = i20;
                            rect.set(rect2);
                            d3 = dHypot;
                        }
                        i11++;
                        iIntValue = i25;
                        i19 = i22;
                        dragOperation = x0Var;
                        xVar = xVar2;
                        i15 = i23;
                        iIntValue2 = i24;
                        i12 = 2;
                        i13 = 1;
                    }
                    i20++;
                    i11 = 0;
                    i12 = 2;
                    i13 = 1;
                }
                x xVar3 = xVar;
                if (d3 == Double.MAX_VALUE) {
                    c3 = 0;
                    iArr[0] = -1;
                    c7 = 1;
                    iArr[1] = -1;
                } else {
                    c3 = 0;
                    c7 = 1;
                }
                while (!stack2.isEmpty()) {
                    stack.push(stack2.pop());
                }
                xVar3.f17072c = new Point(iArr[c3], iArr[c7]);
                new Point(iArr[c3], iArr[c7]);
                return xVar3;
            }
            new Point(iArr[0], iArr[1]);
        }
        return xVar;
    }

    public final void x(int i6, int i10, View view, BaseItem baseItem, boolean z2) {
        Object next;
        View view2;
        k.m(view, "view");
        k.m(baseItem, ParserConstants.TAG_ITEM);
        if (!z2) {
            ViewExtensionKt.removeFromParent(view);
        }
        DragInfo dragInfo = new DragInfo(uh.a.O(new DragItem(view, baseItem, null, null, 0, 28, null)), z2 ? new DragType(HomeScreen.Normal.INSTANCE, HoneyType.HOTSEAT, null, 0, null, 28, null) : new DragType(HomeScreen.Normal.INSTANCE, HoneyType.WORKSPACE, null, 0, null, 28, null), null, null, 12, null);
        x xVarW = w(i6, i10, dragInfo);
        if (view instanceof SpannableView) {
            if (xVarW.f17073d < xVarW.f17075f || xVarW.f17074e < xVarW.f17076g) {
                D(view, xVarW);
            }
        }
        getViewModel().K1 = xVarW.f17078i;
        F(xVarW, 3);
        getViewModel().J(getPageIndex(), this.f7498t, dragInfo, new mm.f(Float.valueOf(i6), Float.valueOf(i10)), xVarW.f17072c, false);
        for (DragItem dragItem : dragInfo.getDragItems()) {
            Iterator<T> it = getViewModel().f0.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!(((i0) next).getItem().getId() == dragItem.getItem().getId()));
            i0 i0Var = (i0) next;
            if (i0Var != null && (view2 = dragItem.getView()) != null) {
                if (view2 instanceof HoneyAppWidgetHostView) {
                    ((HoneyAppWidgetHostView) view2).setContainerItemId(-1);
                }
                addItem(view2, i0Var.d(), i0Var.e(), i0Var.getSpanX(), i0Var.getSpanY());
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0059  */
    /* JADX WARN: Code duplicated, block: B:53:0x00f2  */
    public final void y(IconView iconView, DragEvent dragEvent, Point point) {
        boolean z2;
        Object next;
        DragAnnouncer dragAnnouncer;
        i0 i0Var;
        List<DragItem> dragItems;
        DragInfo dragInfo = getClipDataHelper().getDragInfo(dragEvent);
        int i6 = 0;
        if (dragInfo == null || (dragItems = dragInfo.getDragItems()) == null) {
            z2 = false;
        } else {
            ArrayList arrayList = new ArrayList(cn.n.u0(dragItems, 10));
            Iterator<T> it = dragItems.iterator();
            while (it.hasNext()) {
                arrayList.add(((DragItem) it.next()).getView());
            }
            ArrayList arrayList2 = new ArrayList();
            for (Object obj : arrayList) {
                if (obj instanceof FolderIconView) {
                    arrayList2.add(obj);
                }
            }
            if (!arrayList2.isEmpty()) {
                z2 = true;
            } else {
                z2 = false;
            }
        }
        if (z2) {
            return;
        }
        if (iconView.isDrawBgBounds(dragEvent.getX(), dragEvent.getY())) {
            WorkspaceViewModel viewModel = getViewModel();
            int itemId = iconView.getItemId();
            viewModel.getClass();
            Iterator<T> it2 = viewModel.f7578e0.iterator();
            do {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                } else {
                    next = it2.next();
                    i0Var = (i0) next;
                }
            } while (!(i0Var.getItem().getId() == itemId && i0Var.d() == point.x && i0Var.e() == point.y));
            if (((i0) next) == null || (getViewModel().N() instanceof PopupFolderMode)) {
                n();
                q(this.f7501x, false);
            } else {
                o();
                H();
                if (this.w == null && (iconView instanceof FolderIconView)) {
                    this.w = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new k0(iconView, this, null), 3, null);
                }
                q(iconView, true);
                if (getAccessibilityUtils().isScreenReaderEnabled() && (dragAnnouncer = this.H) != null) {
                    dragAnnouncer.foderingChecked();
                }
                i6 = 1;
            }
        } else {
            n();
            q(this.f7501x, false);
        }
        this.f7500v = i6;
    }

    /* JADX WARN: Code duplicated, block: B:173:0x04d0  */
    /* JADX WARN: Code duplicated, block: B:175:0x04d7  */
    /* JADX WARN: Code duplicated, block: B:353:0x09aa  */
    /* JADX WARN: Type inference failed for: r3v11 */
    /* JADX WARN: Type inference failed for: r3v12, types: [android.graphics.Point, kotlinx.coroutines.Job] */
    /* JADX WARN: Type inference failed for: r3v13 */
    public final boolean z(DragEvent dragEvent, int[] iArr) {
        boolean z2;
        DragAnnouncer dragAnnouncer;
        int i6;
        ?? r10;
        DragAnnouncer dragAnnouncer2;
        DragAnnouncer dragAnnouncer3;
        boolean z3;
        int i10;
        Object obj;
        View view;
        DragInfo dragInfo;
        DragAnnouncer dragAnnouncer4;
        boolean z9;
        FastRecyclerView frViewTypeParent;
        OutlineStyleProvider outlineStyleProvider;
        IconStyle iconStyle;
        OutlineStyleProvider outlineStyleProvider2;
        IconStyle iconStyle2;
        IconStyle iconStyle3;
        View view2;
        Integer numValueOf = null;
        Integer numValueOf2 = dragEvent != null ? Integer.valueOf(dragEvent.getAction()) : null;
        boolean z10 = false;
        int i11 = 5;
        if (numValueOf2 != null && numValueOf2.intValue() == 1) {
            if (((Boolean) getViewModel().O1.mo181invoke()).booleanValue() || ((Boolean) getViewModel().P1.mo181invoke()).booleanValue() || !getClipDataHelper().isInterestingData(dragEvent, HoneyType.WORKSPACE)) {
                return false;
            }
            this.F = true;
            this.f7497s = null;
            this.f7495q = new x0(this, getViewModel());
            if (this.D == null) {
                this.D = DragAnimationOperator.Companion.getDragAnimationOperator(this);
            }
            this.f7498t = new Point(-1, -1);
            Object localState = dragEvent.getLocalState();
            DragInfo dragInfo2 = localState instanceof DragInfo ? (DragInfo) localState : null;
            if (dragInfo2 != null) {
                i0 i0VarI0 = getViewModel().i0(dragInfo2.getDragItems().get(0).getItem().getId(), getPageIndex());
                if (this.D == null) {
                    for (DragItem dragItem : dragInfo2.getDragItems()) {
                        if (getViewModel().i0(dragItem.getItem().getId(), getPageIndex()) != null && (view2 = dragItem.getView()) != null) {
                            ViewExtensionKt.removeFromParent(view2);
                        }
                    }
                }
                if (dragEvent.getX() >= 0.0f && dragEvent.getX() <= getWidth()) {
                    WorkspaceViewModel viewModel = getViewModel();
                    viewModel.getClass();
                    List<DragItem> dragItems = dragInfo2.getDragItems();
                    ArrayList arrayList = new ArrayList(cn.n.u0(dragItems, 10));
                    Iterator<T> it = dragItems.iterator();
                    while (it.hasNext()) {
                        arrayList.add(((DragItem) it.next()).getItem());
                    }
                    if (!arrayList.isEmpty()) {
                        Iterator it2 = arrayList.iterator();
                        while (it2.hasNext()) {
                            if (((BaseItem) it2.next()) instanceof FolderItem) {
                                z10 = true;
                                break;
                            }
                        }
                    }
                    viewModel.P = z10;
                }
                if (i0VarI0 != null) {
                    WorkspaceViewModel viewModel2 = getViewModel();
                    viewModel2.getClass();
                    viewModel2.f7596l1 = -1;
                    viewModel2.f7599m1 = null;
                    viewModel2.f7593k1.clear();
                    if (!(!viewModel2.X0.isEmpty())) {
                        viewModel2.f7596l1 = i0VarI0.getId();
                        viewModel2.f7599m1 = i0VarI0.a();
                        List<DragItem> dragItems2 = dragInfo2.getDragItems();
                        ArrayList arrayList2 = new ArrayList(cn.n.u0(dragItems2, 10));
                        Iterator<T> it3 = dragItems2.iterator();
                        while (it3.hasNext()) {
                            arrayList2.add(((DragItem) it3.next()).getItem());
                        }
                        Iterator it4 = arrayList2.iterator();
                        while (it4.hasNext()) {
                            WorkspaceViewModel.L(viewModel2.f7578e0, new ma.k((BaseItem) it4.next(), i11), new v0(viewModel2, 9), y1.J);
                        }
                    }
                }
            }
            this.A = getClipDataHelper().getDragInfo(dragEvent);
            LogTagBuildersKt.info(this, "ACTION_DRAG_STARTED, pageIndex = " + getPageIndex() + ", pageId = " + getPageId());
        } else {
            if (numValueOf2 == null || numValueOf2.intValue() != 5) {
                if (numValueOf2 != null && numValueOf2.intValue() == 2) {
                    if (!(getViewModel().N() instanceof PopupFolderMode) && (dragInfo = this.A) != null) {
                        x xVarW = w((int) dragEvent.getX(), (int) dragEvent.getY(), dragInfo);
                        Point point = xVarW.f17072c;
                        if (!k.d(this.f7497s, point)) {
                            if (getAccessibilityUtils().isScreenReaderEnabled()) {
                                if (this.H == null && (frViewTypeParent = getFrViewTypeParent()) != null) {
                                    this.H = new DragAnnouncer(frViewTypeParent, this, getAccessibilityUtils());
                                }
                                DragAnnouncer dragAnnouncer5 = this.H;
                                if (dragAnnouncer5 != null) {
                                    dragAnnouncer5.enterNewCell(point);
                                }
                            }
                            o();
                            DragOutlineProvider.hideCurrentOutline$default(getDragOutlineProvider(), false, 1, null);
                            if (!isOccupied(point.x, point.y, xVarW.f17073d, xVarW.f17074e)) {
                                k(xVarW.f17073d, xVarW.f17074e, point);
                            }
                        }
                        if (point.x != -1 && point.y != -1) {
                            View view3 = dragInfo.getDragItems().get(0).getView();
                            if (this.f7499u == null) {
                                this.f7499u = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new l0(200L, this, xVarW, null), 3, null);
                            }
                            BaseItem item = dragInfo.getDragItems().get(0).getItem();
                            if ((view3 instanceof HoneyAppWidgetHostView) || (((z9 = item instanceof PendingItem)) && !((PendingItem) item).isShortcut())) {
                                i0 i0VarT = t(point);
                                KeyEvent.Callback childAt = getChildAt(point.x, point.y);
                                boolean z11 = childAt instanceof WidgetDropAcceptable;
                                if (z11) {
                                    WidgetDropAcceptable widgetDropAcceptable = (WidgetDropAcceptable) childAt;
                                    if (widgetDropAcceptable.isDropAcceptable()) {
                                        Point point2 = new Point((int) dragEvent.getX(), (int) dragEvent.getY());
                                        Point point3 = dragInfo.getDragItems().get(0).getPoint();
                                        if (point3 != null && view3 != null) {
                                            point2.x = ((view3.getWidth() / 2) - point3.x) + point2.x;
                                            point2.y = ((view3.getHeight() / 2) - point3.y) + point2.y;
                                        }
                                        A(dragInfo.getDragItems().get(0), widgetDropAcceptable, point2, dragInfo.getFromType());
                                    } else {
                                        p();
                                        if (this.f7500v == 2) {
                                            getStackedWidgetCreateModeBackgroundHolder().a();
                                        }
                                        this.f7500v = 0;
                                    }
                                } else {
                                    p();
                                    if (this.f7500v == 2) {
                                        getStackedWidgetCreateModeBackgroundHolder().a();
                                    }
                                    this.f7500v = 0;
                                }
                                if (z11 && !((WidgetDropAcceptable) childAt).isDropAcceptable() && v(i0VarT, item)) {
                                    Job job = this.f7503z;
                                    if (!(job != null && job.isActive())) {
                                        this.f7503z = getStackedWidgetMaximumToastJob();
                                    }
                                }
                            } else if ((view3 instanceof IconView) || z9 || (item instanceof EmptyItem)) {
                                View childAt2 = getChildAt(point.x, point.y);
                                if (childAt2 instanceof IconView) {
                                    y((IconView) childAt2, dragEvent, point);
                                } else {
                                    n();
                                    q(this.f7501x, false);
                                    this.f7500v = 0;
                                }
                            }
                        }
                        if (getAccessibilityUtils().isScreenReaderEnabled()) {
                            int i12 = this.f7500v;
                            if (i12 == 0) {
                                DragAnnouncer dragAnnouncer6 = this.H;
                                if (dragAnnouncer6 != null) {
                                    DragAnnouncer.announce$default(dragAnnouncer6, 0, false, 2, null);
                                }
                            } else if (i12 == 1 && (dragAnnouncer4 = this.H) != null) {
                                DragAnnouncer.announce$default(dragAnnouncer4, 1, false, 2, null);
                            }
                        }
                        this.f7497s = new Point(point);
                        int bottom = getBottom();
                        int y2 = (int) dragEvent.getY();
                        if (y2 >= 0 && y2 <= bottom) {
                            View view4 = dragInfo.getDragItems().get(0).getView();
                            BaseItem item2 = dragInfo.getDragItems().get(0).getItem();
                            if ((view4 instanceof SpannableView) || ((item2 instanceof PendingItem) && !((PendingItem) item2).isShortcut())) {
                                Point point4 = new Point((int) dragEvent.getX(), (int) dragEvent.getY());
                                Point point5 = dragInfo.getDragItems().get(0).getPoint();
                                if (point5 != null && view4 != null) {
                                    point4.x = ((view4.getWidth() / 2) - point5.x) + point4.x;
                                    point4.y = ((view4.getHeight() / 2) - point5.y) + point4.y;
                                }
                                pullNextPage(dragEvent, point4);
                            } else {
                                CellLayout.pullNextPage$default(this, dragEvent, null, 2, null);
                            }
                        }
                    }
                } else if (numValueOf2 != null && numValueOf2.intValue() == 3) {
                    LogTagBuildersKt.info(this, "ACTION_DROP " + getPageIndex());
                    this.A = getClipDataHelper().getDragInfo(dragEvent);
                    o();
                    n();
                    p();
                    r();
                    DragInfo dragInfo3 = this.A;
                    if (dragInfo3 != null) {
                        DragItem dragItem2 = dragInfo3.getDragItems().get(0);
                        int i13 = this.f7500v;
                        if (i13 != 0) {
                            if (i13 == 1) {
                                LogTagBuildersKt.info(this, "DRAG_MODE_FOLDER_RING");
                                Point pointFindCellCoordinate = findCellCoordinate((int) dragEvent.getX(), (int) dragEvent.getY());
                                View childAt3 = getChildAt(pointFindCellCoordinate.x, pointFindCellCoordinate.y);
                                if (childAt3 != null && (childAt3 instanceof IconView)) {
                                    if (dragItem2.getView() instanceof IconView) {
                                        IconView iconView = (IconView) childAt3;
                                        List<DragItem> dragItems3 = dragInfo3.getDragItems();
                                        DragType fromType = dragInfo3.getFromType();
                                        boolean z12 = fromType.from(OtherType.QUICK_OPTION) || fromType.from(OtherType.ADD_ITEM) || fromType.from(HoneyType.APPLIST) || fromType.from(HoneyType.WIDGETLIST) || fromType.from(AppScreen.OpenFolder.INSTANCE) || fromType.from(HoneyType.RUNNINGTASKS);
                                        if (getRootView() != null) {
                                            int maxCountInPreview = FolderIconSupplier.Companion.getMaxCountInPreview();
                                            if (iconView instanceof FolderIconView) {
                                                h iconSupplier = iconView.getIconSupplier();
                                                k.k(iconSupplier, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.FolderIconSupplier");
                                                ArrayList arrayListS = s(dragItems3, dragEvent, maxCountInPreview - ((FolderIconSupplier) iconSupplier).getDrawIconCount());
                                                LogTagBuildersKt.info(this, "dropToExistFolder targetView=" + iconView + " dragItemList=" + dragItems3);
                                                ValueAnimator iconDropAnim = iconView.getIconDropAnim(arrayListS);
                                                int itemId = iconView.getItemId();
                                                WorkspaceViewModel.v(getViewModel(), itemId, dragItems3, false, z12);
                                                iconDropAnim.addListener(new ic.h(this, itemId, arrayListS, iconView, 1));
                                                iconDropAnim.start();
                                                String str = dragItems3.size() > 1 ? SALogging.Constants.Screen.HOME_SELECT_MODE : SALogging.Constants.Screen.HOME_SELECTED;
                                                SALogging saLogging = getSaLogging();
                                                Context context = getContext();
                                                k.l(context, "context");
                                                SALogging.insertEventLog$default(saLogging, context, str, SALogging.Constants.Event.ADD_TO_FOLDER_GESTURE, 0L, null, null, 56, null);
                                            } else {
                                                ArrayList arrayListS2 = s(dragItems3, dragEvent, maxCountInPreview - 1);
                                                LogTagBuildersKt.info(this, "dropToCreateFolder targetView=" + iconView + " dragItemList=" + dragItems3);
                                                ViewGroup.LayoutParams layoutParams = iconView.getLayoutParams();
                                                k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
                                                int cellX = ((CellLayout.LayoutParams) layoutParams).getCellX();
                                                ViewGroup.LayoutParams layoutParams2 = iconView.getLayoutParams();
                                                k.k(layoutParams2, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
                                                int cellY = ((CellLayout.LayoutParams) layoutParams2).getCellY();
                                                getOccupied().markCells(cellX, cellY, 1, 1, false);
                                                WorkspaceViewModel viewModel3 = getViewModel();
                                                int itemId2 = iconView.getItemId();
                                                viewModel3.getClass();
                                                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(viewModel3), null, null, new m0(viewModel3, itemId2, dragItems3, null), 3, null);
                                                ValueAnimator iconDropAnim2 = iconView.getIconDropAnim(arrayListS2);
                                                FolderIconView folderChildAt = getFolderChildAt(cellX, cellY);
                                                if (folderChildAt != null) {
                                                    folderChildAt.setVisibility(4);
                                                } else {
                                                    folderChildAt = null;
                                                }
                                                k.k(folderChildAt, "null cannot be cast to non-null type com.honeyspace.sdk.transition.SearchableView");
                                                WorkspaceViewModel.v(getViewModel(), folderChildAt.getItemId(), dragItems3, true, z12);
                                                iconDropAnim2.addListener(new androidx.recyclerview.widget.n(this, folderChildAt, arrayListS2, iconView, cellX, cellY));
                                                iconDropAnim2.start();
                                                String str2 = dragItems3.size() > 1 ? SALogging.Constants.Screen.HOME_SELECT_MODE : SALogging.Constants.Screen.HOME_SELECTED;
                                                SALogging saLogging2 = getSaLogging();
                                                Context context2 = getContext();
                                                k.l(context2, "context");
                                                SALogging.insertEventLog$default(saLogging2, context2, str2, SALogging.Constants.Event.CREATE_FOLDER_COMBINED_TWO_ITEMS, 0L, null, null, 56, null);
                                            }
                                            G();
                                        }
                                    } else if (dragItem2.getItem() instanceof PendingItem) {
                                        B((IconView) childAt3, dragItem2);
                                    }
                                    getViewModel().e0().b(dragInfo3, false);
                                }
                                this.f7501x = null;
                            } else if (i13 == 2) {
                                LogTagBuildersKt.info(this, "DRAG_MODE_CREATE_STACKED_WIDGET");
                                getStackedWidgetCreateModeBackgroundHolder().a();
                                Point pointFindCellCoordinate2 = findCellCoordinate((int) dragEvent.getX(), (int) dragEvent.getY());
                                KeyEvent.Callback childAt4 = getChildAt(pointFindCellCoordinate2.x, pointFindCellCoordinate2.y);
                                if (childAt4 != null && (childAt4 instanceof WidgetDropAcceptable) && ((dragItem2.getView() instanceof HoneyAppWidgetHostView) || (dragItem2.getItem() instanceof PendingItem))) {
                                    WidgetDropAcceptable widgetDropAcceptable2 = (WidgetDropAcceptable) childAt4;
                                    if (u(dragItem2, widgetDropAcceptable2) && (view = dragItem2.getView()) != null) {
                                        DragAnimationOperator dragAnimationOperator = DragAnimationOperator.Companion.getDragAnimationOperator(view);
                                        if (dragAnimationOperator != null) {
                                            dragAnimationOperator.finish();
                                        }
                                        C(widgetDropAcceptable2, view, dragItem2.getItem());
                                    }
                                }
                            }
                            z3 = true;
                        } else {
                            LogTagBuildersKt.info(this, "DRAG_MODE_NONE");
                            i0 i0VarH0 = getViewModel().h0(dragItem2.getItem().getId());
                            if (i0VarH0 != null) {
                                pf.k kVarE0 = getViewModel().e0();
                                BaseItem item3 = dragItem2.getItem();
                                boolean z13 = i0VarH0.c() != getPageId();
                                k.m(item3, "baseItem");
                                pf.k.e(kVarE0, SALogging.Constants.Screen.HOME_PAGE, item3 instanceof WidgetItem ? true : item3 instanceof StackedWidgetItem ? SALogging.Constants.Event.MOVE_WIDGET : item3 instanceof FolderItem ? SALogging.Constants.Event.MOVE_FOLDER : SALogging.Constants.Event.MOVE_APP, 0L, z13 ? "1" : "2", null, 20);
                            }
                            View view5 = dragItem2.getView();
                            DragInfo dragInfo4 = this.A;
                            if (dragInfo4 != null) {
                                int[] iArr2 = new int[2];
                                if (iArr != null) {
                                    int[] iArr3 = new int[2];
                                    getLocationOnScreen(iArr3);
                                    i10 = 0;
                                    iArr2[0] = iArr3[0] - iArr[0];
                                    iArr2[1] = iArr3[1] - iArr[1];
                                } else {
                                    i10 = 0;
                                }
                                int iMax = Math.max(Math.min(((int) dragEvent.getX()) - iArr2[i10], getWidth()), i10);
                                int iMax2 = Math.max(Math.min(((int) dragEvent.getY()) - iArr2[1], getHeight()), i10);
                                x xVarW2 = w(iMax, iMax2, dragInfo4);
                                if (view5 instanceof SpannableView) {
                                    if (xVarW2.f17073d < xVarW2.f17075f || xVarW2.f17074e < xVarW2.f17076g) {
                                        D(view5, xVarW2);
                                    }
                                }
                                getViewModel().K1 = xVarW2.f17078i;
                                Point point6 = xVarW2.f17072c;
                                boolean z14 = getViewModel().Y(getPageIndex()) == -1;
                                if (z14) {
                                    int iL0 = getViewModel().l0(getPageIndex(), false);
                                    LogTagBuildersKt.info(this, "Listed pageId : " + iL0 + " into repository due to new page drop");
                                    kf.k kVar = (kf.k) DataBindingUtil.findBinding(this);
                                    if (kVar != null) {
                                        ((l) kVar).f16516m = Integer.valueOf(iL0);
                                    }
                                }
                                if (view5 != null) {
                                    view5.setVisibility(0);
                                }
                                boolean zF = F(xVarW2, 3);
                                LogTagBuildersKt.info(this, "ACTION_DROP targetCell = " + point6 + ", reorderResult = " + zF);
                                boolean zJ = getViewModel().J(getPageIndex(), this.f7498t, dragInfo4, new mm.f(Float.valueOf((float) iMax), Float.valueOf((float) iMax2)), point6, z14);
                                G();
                                if (zF || zJ) {
                                    z3 = true;
                                } else {
                                    z3 = false;
                                }
                            } else {
                                z3 = false;
                            }
                            if (getViewModel().N() instanceof PopupFolderMode) {
                                BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new of.i0(this, null), 3, null);
                            }
                        }
                        if (!z3 && (dragInfo3.from(HoneyType.HOTSEAT) || dragInfo3.from(HoneyType.FOLDER) || dragInfo3.from(HoneyType.STACKEDWIDGET))) {
                            dragInfo3.getCancelCallback().invoke(Boolean.FALSE);
                        }
                        if (dragInfo3.from(HoneyType.HOTSEAT)) {
                            Iterator<T> it5 = dragInfo3.getDragItems().iterator();
                            while (true) {
                                if (!it5.hasNext()) {
                                    obj = null;
                                    break;
                                }
                                Object next = it5.next();
                                if (((DragItem) next).getItem() instanceof AppItem) {
                                    obj = next;
                                    break;
                                }
                            }
                            if (((DragItem) obj) != null) {
                                getViewModel().w0();
                            }
                        }
                        if (!dragInfo3.from(HoneyType.WORKSPACE)) {
                            dragInfo3.getDropCallback().invoke(DropTarget.Workspace.INSTANCE, dragInfo3);
                        }
                        DragAnimationOperator dragAnimationOperator2 = this.D;
                        if (dragAnimationOperator2 != null) {
                            dragAnimationOperator2.finish();
                        }
                        getViewModel().T1.b(DropTarget.Workspace.INSTANCE, dragInfo3);
                    }
                    if (getAccessibilityUtils().isScreenReaderEnabled() && (dragAnnouncer3 = this.H) != null) {
                        dragAnnouncer3.resetDescription();
                    }
                    DragInfo dragInfo5 = this.A;
                    if (dragInfo5 != null && dragInfo5.from(HoneyType.RUNNINGTASKS)) {
                        return false;
                    }
                } else {
                    if (numValueOf2 == null || numValueOf2.intValue() != 6) {
                        if (numValueOf2 == null || numValueOf2.intValue() != 4) {
                            return false;
                        }
                        LogTagBuildersKt.info(this, "ACTION_DRAG_ENDED " + dragEvent.getResult() + ", dragInfo=" + this.A);
                        this.F = false;
                        CellLayout.setEditGuideVisible$default(this, 4, false, 2, null);
                        setIsBounceNeeded(false);
                        m();
                        DragInfo dragInfo6 = this.A;
                        if (dragInfo6 != null) {
                            n();
                            p();
                            o();
                            Job job2 = this.f7503z;
                            if (job2 != null) {
                                Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
                            }
                            this.f7503z = null;
                            getClipDataHelper().clearDragInfo();
                            getClipDataHelper().clearDragItem(HoneyType.WORKSPACE);
                            getDragOutlineProvider().clearDragOutline();
                            MutableStateFlow state = HoneySharedDataKt.getState(getViewModel().f7600n, "IsShowDropTargetBar");
                            k.j(state);
                            Boolean bool = Boolean.FALSE;
                            state.setValue(bool);
                            this.f7500v = 0;
                            if (dragEvent.getResult()) {
                                if (!getViewModel().f7593k1.isEmpty()) {
                                    getViewModel().z0();
                                }
                                z2 = true;
                            } else {
                                z2 = true;
                                if (!getViewModel().f7593k1.isEmpty()) {
                                    dragInfo6.getCancelCallback().invoke(bool);
                                    WorkspaceViewModel viewModel4 = getViewModel();
                                    float x2 = dragEvent.getX();
                                    FastRecyclerView frViewTypeParent2 = getFrViewTypeParent();
                                    viewModel4.I1 = x2 - (frViewTypeParent2 != null ? frViewTypeParent2.getPaddingLeft() : 0);
                                    WorkspaceViewModel viewModel5 = getViewModel();
                                    float y10 = dragEvent.getY();
                                    FastRecyclerView frViewTypeParent3 = getFrViewTypeParent();
                                    viewModel5.J1 = y10 - (frViewTypeParent3 != null ? frViewTypeParent3.getPaddingTop() : 0);
                                    getViewModel().T1.b(DropTarget.Workspace.INSTANCE, dragInfo6);
                                }
                                H();
                            }
                        } else {
                            z2 = true;
                        }
                        if (getAccessibilityUtils().isScreenReaderEnabled() && (dragAnnouncer = this.H) != null) {
                            dragAnnouncer.resetDescription();
                        }
                        return z2;
                    }
                    LogTagBuildersKt.info(this, "ACTION_DRAG_EXITED");
                    int i14 = this.f7500v;
                    if (i14 != 1) {
                        if (i14 == 2) {
                            p();
                            getStackedWidgetCreateModeBackgroundHolder().a();
                        }
                        i6 = 0;
                    } else {
                        n();
                        i6 = 0;
                        q(this.f7501x, false);
                    }
                    this.f7500v = i6;
                    r();
                    o();
                    Job job3 = this.f7503z;
                    if (job3 != null) {
                        r10 = 0;
                        Job.DefaultImpls.cancel$default(job3, (CancellationException) null, 1, (Object) null);
                    } else {
                        r10 = 0;
                    }
                    this.f7503z = r10;
                    getDragOutlineProvider().clearDragOutline();
                    H();
                    this.f7497s = r10;
                    this.f7498t = new Point(-1, -1);
                    if (getAccessibilityUtils().isScreenReaderEnabled() && (dragAnnouncer2 = this.H) != null) {
                        dragAnnouncer2.resetDescription();
                    }
                }
                return true;
            }
            LogTagBuildersKt.info(this, "ACTION_DRAG_ENTERED " + this.f7498t);
            DragInfo dragInfo7 = this.A;
            if (dragInfo7 != null) {
                DragItem dragItem3 = dragInfo7.getDragItems().get(0);
                DragOutlineProvider dragOutlineProvider = getDragOutlineProvider();
                Context context3 = getContext();
                k.l(context3, "context");
                View view6 = dragItem3.getView();
                int cellWidth = getCellWidth();
                int cellHeight = getCellHeight();
                j0 j0Var = new j0(0, this);
                BaseItem item4 = dragItem3.getItem();
                if (item4 instanceof PendingItem) {
                    Resources resources = getContext().getResources();
                    k.l(resources, "context.resources");
                    IconStyle iconStyle4 = null;
                    boolean z15 = true;
                    BaseItem item5 = dragItem3.getItem();
                    k.k(item5, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PendingItem");
                    int spanX = ((PendingItem) item5).getSpanX();
                    BaseItem item6 = dragItem3.getItem();
                    k.k(item6, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PendingItem");
                    int spanY = ((PendingItem) item6).getSpanY();
                    lf.s sVar = getViewModel().X;
                    if (sVar != null && (iconStyle3 = sVar.f17052p) != null) {
                        numValueOf = Integer.valueOf(iconStyle3.getTextColor());
                    }
                    outlineStyleProvider2 = new OutlineStyleProvider(resources, iconStyle4, z15, spanX, spanY, numValueOf, 0, true, 66, null);
                } else {
                    if (item4 instanceof SpannableItem) {
                        Resources resources2 = getContext().getResources();
                        k.l(resources2, "context.resources");
                        IconStyle iconStyle5 = null;
                        boolean z16 = true;
                        BaseItem item7 = dragItem3.getItem();
                        k.k(item7, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.SpannableItem");
                        int spanX2 = ((SpannableItem) item7).getSpanX();
                        BaseItem item8 = dragItem3.getItem();
                        k.k(item8, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.SpannableItem");
                        int spanY2 = ((SpannableItem) item8).getSpanY();
                        lf.s sVar2 = getViewModel().X;
                        if (sVar2 != null && (iconStyle2 = sVar2.f17052p) != null) {
                            numValueOf = Integer.valueOf(iconStyle2.getTextColor());
                        }
                        outlineStyleProvider2 = new OutlineStyleProvider(resources2, iconStyle5, z16, spanX2, spanY2, numValueOf, 0, false, 194, null);
                    } else {
                        Resources resources3 = getContext().getResources();
                        k.l(resources3, "context.resources");
                        lf.s sVar3 = getViewModel().X;
                        IconStyle iconStyle6 = sVar3 != null ? sVar3.f17052p : null;
                        boolean z17 = false;
                        int i15 = 0;
                        int i16 = 0;
                        lf.s sVar4 = getViewModel().X;
                        if (sVar4 != null && (iconStyle = sVar4.f17052p) != null) {
                            numValueOf = Integer.valueOf(iconStyle.getTextColor());
                        }
                        outlineStyleProvider = new OutlineStyleProvider(resources3, iconStyle6, z17, i15, i16, numValueOf, 0, false, 220, null);
                    }
                    dragOutlineProvider.createDragOutline(context3, view6, cellWidth, cellHeight, j0Var, outlineStyleProvider, (64 & 64) != 0 ? false : false);
                }
                outlineStyleProvider = outlineStyleProvider2;
                dragOutlineProvider.createDragOutline(context3, view6, cellWidth, cellHeight, j0Var, outlineStyleProvider, (64 & 64) != 0 ? false : false);
            }
            DragInfo dragInfo8 = this.A;
            if (dragInfo8 != null && (dragInfo8.from(HoneyType.APPLIST) || dragInfo8.from(HoneyType.WIDGETLIST) || dragInfo8.from(AppScreen.OpenFolder.INSTANCE) || dragInfo8.from(OtherType.ADD_ITEM) || dragInfo8.from(OtherType.QUICK_OPTION))) {
                MutableStateFlow state2 = HoneySharedDataKt.getState(getViewModel().f7600n, "IsShowDropTargetBar");
                k.j(state2);
                state2.setValue(Boolean.TRUE);
            }
        }
        return true;
    }
}
