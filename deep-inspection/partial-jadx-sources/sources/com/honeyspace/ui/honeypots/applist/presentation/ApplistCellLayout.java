package com.honeyspace.ui.honeypots.applist.presentation;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.util.AttributeSet;
import android.view.DragEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.ImageView;
import androidx.databinding.ObservableArrayList;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.PopupFolderMode;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.accessibility.DragAnnouncer;
import com.honeyspace.ui.common.drag.DragAnimationOperator;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DragOutlineProvider;
import com.honeyspace.ui.common.drag.DropTarget;
import com.honeyspace.ui.common.drag.OutlineStyleProvider;
import com.honeyspace.ui.common.iconview.FolderIconSupplier;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.model.FolderStyle;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.sec.android.app.launcher.R;
import gi.k;
import ha.e;
import ha.n;
import ha.q;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CancellationException;
import ka.r;
import ka.t;
import ka.u;
import ka.v;
import ka.w;
import ka.x;
import ka.y;
import ka.y1;
import ka.z;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;
import ma.d;
import ma.p;
import nm.m;
import nm.o;
import um.a;
import x0.h;

/* JADX INFO: loaded from: classes2.dex */
public final class ApplistCellLayout extends CellLayout implements View.OnDragListener {

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final /* synthetic */ int f6586t = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f6587e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ApplistViewModel f6588h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public CommonSettingsDataSource f6589i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f6590j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Job f6591k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f6592l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Job f6593m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public IconView f6594n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public DragAnimationOperator f6595o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Point f6596p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Job f6597q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f6598r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public DragAnnouncer f6599s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ApplistCellLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6587e = "ApplistCellLayout";
        this.f6590j = -1;
        this.f6592l = -1;
        setOnDragListener(this);
    }

    public static final void c(ApplistCellLayout applistCellLayout, List list, List list2) {
        applistCellLayout.getClass();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            BaseItem baseItem = (BaseItem) it.next();
            ApplistViewModel applistViewModel = applistCellLayout.f6588h;
            if (applistViewModel == null) {
                k.Z("viewModel");
                throw null;
            }
            d dVar = applistViewModel.f6673n1;
            if (dVar != null) {
                ((y1) dVar).m(baseItem.getId());
            }
        }
        Iterator it2 = list2.iterator();
        while (it2.hasNext()) {
            ViewExtensionKt.removeFromParent((View) it2.next());
        }
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0041  */
    /* JADX WARN: Code duplicated, block: B:45:0x0081  */
    /* JADX WARN: Code duplicated, block: B:50:0x0089  */
    /* JADX WARN: Code duplicated, block: B:52:0x008d  */
    /* JADX WARN: Code duplicated, block: B:56:0x00a4  */
    /* JADX WARN: Code duplicated, block: B:58:0x00a8  */
    /* JADX WARN: Code duplicated, block: B:60:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:64:0x00c6  */
    /* JADX WARN: Code duplicated, block: B:66:0x00ca  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.CellLayout
    public final void calculateCellSize(int i6, int i10) {
        n nVar;
        boolean z2;
        ApplistViewModel applistViewModel;
        Context context;
        ApplistViewModel applistViewModel2;
        q qVar;
        n nVar2;
        boolean z3;
        ApplistViewModel applistViewModel3 = this.f6588h;
        if (applistViewModel3 == null) {
            return;
        }
        if (applistViewModel3.f6664k1) {
            super.calculateCellSize(i6, i10);
            return;
        }
        q qVar2 = applistViewModel3.A;
        mm.n nVar3 = null;
        if (qVar2 != null && (nVar = qVar2.f12997p) != null) {
            int iK = 0;
            if (((Boolean) applistViewModel3.N0.getValue()).booleanValue()) {
                z2 = true;
            } else {
                ApplistViewModel applistViewModel4 = this.f6588h;
                if (applistViewModel4 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                if (applistViewModel4.L0 && k.d(applistViewModel4.f6700x0, AppScreen.Grid.INSTANCE)) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            }
            if (z2) {
                applistViewModel = this.f6588h;
                if (applistViewModel != null) {
                    k.Z("viewModel");
                    throw null;
                }
                context = getContext();
                k.l(context, "context");
                if (applistViewModel.K(context) != 1 || ModelFeature.Companion.isTabletModel()) {
                    applistViewModel2 = this.f6588h;
                    if (applistViewModel2 == null) {
                        k.Z("viewModel");
                        throw null;
                    }
                    qVar = applistViewModel2.A;
                    if (qVar != null && (nVar2 = qVar.f12997p) != null) {
                        iK = nVar2.K();
                    }
                }
            } else {
                ApplistViewModel applistViewModel5 = this.f6588h;
                if (applistViewModel5 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                if (((Boolean) applistViewModel5.K0.getValue()).booleanValue()) {
                    z3 = true;
                } else {
                    ApplistViewModel applistViewModel6 = this.f6588h;
                    if (applistViewModel6 == null) {
                        k.Z("viewModel");
                        throw null;
                    }
                    if (((Boolean) applistViewModel6.I0.getValue()).booleanValue()) {
                        ApplistViewModel applistViewModel7 = this.f6588h;
                        if (applistViewModel7 == null) {
                            k.Z("viewModel");
                            throw null;
                        }
                        if (k.d(applistViewModel7.f6700x0, AppScreen.Grid.INSTANCE)) {
                            z3 = true;
                        }
                    }
                    z3 = false;
                }
                if (z3) {
                    applistViewModel = this.f6588h;
                    if (applistViewModel != null) {
                        k.Z("viewModel");
                        throw null;
                    }
                    context = getContext();
                    k.l(context, "context");
                    if (applistViewModel.K(context) != 1) {
                        applistViewModel2 = this.f6588h;
                        if (applistViewModel2 == null) {
                            k.Z("viewModel");
                            throw null;
                        }
                        qVar = applistViewModel2.A;
                        if (qVar != null) {
                            iK = nVar2.K();
                        }
                    } else {
                        applistViewModel2 = this.f6588h;
                        if (applistViewModel2 == null) {
                            k.Z("viewModel");
                            throw null;
                        }
                        qVar = applistViewModel2.A;
                        if (qVar != null) {
                            iK = nVar2.K();
                        }
                    }
                }
            }
            setCellLayoutWidth(nVar.f());
            setCellLayoutHeight(nVar.e() - iK);
            nVar3 = mm.n.f17980a;
        }
        if (nVar3 == null) {
            setCellLayoutWidth(i6);
            setCellLayoutHeight(i10);
        }
        setCellWidth(getCellLayoutWidth() / getCellX());
        setCellHeight(getCellLayoutHeight() / getCellY());
    }

    public final void d(int i6) {
        DragOutlineProvider dragOutlineProvider = getDragOutlineProvider();
        Context context = getContext();
        k.l(context, "context");
        dragOutlineProvider.checkAndUpdateDragOutlinePosition(context, new Point(isRtl() ? (getCellX() - (i6 % getCellX())) - 1 : i6 % getCellX(), i6 / getCellX()), getCellWidth(), getCellHeight(), (112 & 16) != 0 ? 1 : 0, (112 & 32) != 0 ? 1 : 0, (112 & 64) != 0 ? false : false);
    }

    public final void e() {
        IconView iconView = this.f6594n;
        if (iconView != null) {
            LogTagBuildersKt.info(this, "clearFolderBg " + getPageIndex() + " " + iconView);
            iconView.setFolderBackground(false, (a) null);
            this.f6594n = null;
            ApplistViewModel applistViewModel = this.f6588h;
            if (applistViewModel != null) {
                applistViewModel.f6678p0 = 0;
            } else {
                k.Z("viewModel");
                throw null;
            }
        }
    }

    public final void f() {
        Job job = this.f6593m;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.f6593m = null;
        g(this.f6594n, false);
        ApplistViewModel applistViewModel = this.f6588h;
        if (applistViewModel != null) {
            applistViewModel.f6678p0 = 0;
        } else {
            k.Z("viewModel");
            throw null;
        }
    }

    public final void g(IconView iconView, boolean z2) {
        if (z2) {
            ApplistViewModel applistViewModel = this.f6588h;
            if (applistViewModel == null) {
                k.Z("viewModel");
                throw null;
            }
            if (applistViewModel.f6678p0 == 1) {
                return;
            }
        }
        if (!z2) {
            ApplistViewModel applistViewModel2 = this.f6588h;
            if (applistViewModel2 == null) {
                k.Z("viewModel");
                throw null;
            }
            if (applistViewModel2.f6678p0 == 0) {
                return;
            }
        }
        ApplistViewModel applistViewModel3 = this.f6588h;
        if (applistViewModel3 == null) {
            k.Z("viewModel");
            throw null;
        }
        FolderStyle folderStyle = applistViewModel3.folderStyle;
        if (folderStyle == null) {
            k.Z("folderStyle");
            throw null;
        }
        if (z2 && this.f6594n != null) {
            e();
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
        this.f6594n = iconView;
    }

    @Override // com.honeyspace.ui.common.CellLayout
    public int getPageIndex() {
        FastRecyclerView frViewTypeParent = getFrViewTypeParent();
        if (frViewTypeParent == null) {
            return 0;
        }
        ViewParent parent = getParent();
        return frViewTypeParent.indexOfChild(parent instanceof ApplistCellLayoutContainer ? (ApplistCellLayoutContainer) parent : null);
    }

    @Override // com.honeyspace.ui.common.CellLayout, android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6587e;
    }

    public final ArrayList h(List list, DragEvent dragEvent, int i6) {
        ArrayList arrayList = new ArrayList();
        int[] iArr = new int[2];
        getLocationOnScreen(iArr);
        if (i6 < 1) {
            i6 = 1;
        }
        Iterator it = m.S0(list, i6).iterator();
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

    public final Point i(DragEvent dragEvent) {
        Rect rect = new Rect();
        getGlobalVisibleRect(rect);
        Object parent = getParent();
        k.k(parent, "null cannot be cast to non-null type android.view.View");
        float scaleX = ((View) parent).getScaleX();
        Object parent2 = getParent();
        k.k(parent2, "null cannot be cast to non-null type android.view.View");
        return new Point((int) ((dragEvent.getX() * scaleX) + rect.left), (int) ((dragEvent.getY() * ((View) parent2).getScaleY()) + rect.top));
    }

    @Override // com.honeyspace.ui.common.CellLayout
    public final void initAccessibilityMoveOperator(IconView iconView) {
        k.m(iconView, "iconView");
        FastRecyclerView frViewTypeParent = getFrViewTypeParent();
        if (frViewTypeParent != null) {
            AccessibilityUtils accessibilityUtils = getAccessibilityUtils();
            ApplistViewModel applistViewModel = this.f6588h;
            if (applistViewModel != null) {
                setAccessibilityMoveOperator(new r(iconView, accessibilityUtils, this, frViewTypeParent, applistViewModel));
            } else {
                k.Z("viewModel");
                throw null;
            }
        }
    }

    public final int j(Point point) {
        k.m(point, "point");
        if (getChildCount() == 0) {
            return 0;
        }
        if (getChildCount() > (getCellX() * point.y) + point.x) {
            return (getCellX() * point.y) + point.x;
        }
        int childCount = getChildCount();
        int cellY = (getCellY() * getCellX()) - 1;
        return childCount > cellY ? cellY : childCount;
    }

    public final void k(DragEvent dragEvent, Point point) {
        String str;
        DragAnnouncer dragAnnouncer;
        Point point2;
        mm.n nVar;
        IconView iconView;
        FolderIconView folderIconView;
        String str2;
        Object next;
        LogTagBuildersKt.info(this, "ACTION_DROP " + this.f6590j + " " + getPageIndex());
        Job job = this.f6591k;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.f6591k = null;
        Job job2 = this.f6593m;
        if (job2 != null) {
            Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
        }
        this.f6593m = null;
        Object localState = dragEvent.getLocalState();
        String str3 = "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo";
        k.k(localState, "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo");
        View view = ((DragInfo) localState).getDragItems().get(0).getView();
        ApplistViewModel applistViewModel = this.f6588h;
        if (applistViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        int i6 = applistViewModel.f6678p0;
        if (i6 == 0) {
            str = "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo";
            if (applistViewModel.F()) {
                int iJ = j(findCellCoordinate(((int) dragEvent.getX()) - point.x, ((int) dragEvent.getY()) - point.y));
                if (this.f6590j != iJ) {
                    this.f6590j = iJ;
                    ApplistViewModel applistViewModel2 = this.f6588h;
                    if (applistViewModel2 == null) {
                        k.Z("viewModel");
                        throw null;
                    }
                    ApplistViewModel.t0(applistViewModel2, iJ, getPageIndex(), 0, 12);
                }
                ApplistViewModel applistViewModel3 = this.f6588h;
                if (applistViewModel3 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                applistViewModel3.y(dragEvent.getX() - point.x, getPageIndex(), this.f6590j, dragEvent.getY() - point.y);
            } else {
                ApplistViewModel applistViewModel4 = this.f6588h;
                if (applistViewModel4 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                applistViewModel4.y(dragEvent.getX() - point.x, getPageIndex(), this.f6590j, dragEvent.getY() - point.y);
            }
            ApplistViewModel applistViewModel5 = this.f6588h;
            if (applistViewModel5 == null) {
                k.Z("viewModel");
                throw null;
            }
            if (applistViewModel5.f6700x0 instanceof PopupFolderMode) {
                BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new t(this, null), 3, null);
            }
        } else if (i6 != 1) {
            str = "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo";
        } else {
            Point pointFindCellCoordinate = findCellCoordinate(((int) dragEvent.getX()) - point.x, ((int) dragEvent.getY()) - point.y);
            View childAt = getChildAt(pointFindCellCoordinate.x, pointFindCellCoordinate.y);
            if (childAt != null) {
                if ((childAt instanceof IconView) && (view instanceof IconView)) {
                    IconView iconView2 = (IconView) childAt;
                    Object localState2 = dragEvent.getLocalState();
                    k.k(localState2, "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo");
                    List<DragItem> dragItems = ((DragInfo) localState2).getDragItems();
                    if (getRootView() != null) {
                        ApplistViewModel applistViewModel6 = this.f6588h;
                        if (applistViewModel6 == null) {
                            k.Z("viewModel");
                            throw null;
                        }
                        ApplistViewModel.r0(iconView2.getItemId(), 1, applistViewModel6, false);
                        ApplistViewModel applistViewModel7 = this.f6588h;
                        if (applistViewModel7 == null) {
                            k.Z("viewModel");
                            throw null;
                        }
                        if (applistViewModel7.F()) {
                            int maxCountInPreview = FolderIconSupplier.Companion.getMaxCountInPreview();
                            if (iconView2 instanceof FolderIconView) {
                                h iconSupplier = iconView2.getIconSupplier();
                                k.k(iconSupplier, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.FolderIconSupplier");
                                int drawIconCount = maxCountInPreview - ((FolderIconSupplier) iconSupplier).getDrawIconCount();
                                ArrayList arrayList = new ArrayList(cn.n.u0(dragItems, 10));
                                Iterator<T> it = dragItems.iterator();
                                while (it.hasNext()) {
                                    arrayList.add(((DragItem) it.next()).getItem());
                                }
                                ArrayList arrayListH = h(dragItems, dragEvent, drawIconCount);
                                int itemId = iconView2.getItemId();
                                LogTagBuildersKt.info(this, "dropToExistFolder targetView=" + iconView2 + " " + itemId);
                                ValueAnimator iconDropAnim = iconView2.getIconDropAnim(arrayListH);
                                ApplistViewModel applistViewModel8 = this.f6588h;
                                if (applistViewModel8 == null) {
                                    k.Z("viewModel");
                                    throw null;
                                }
                                ApplistViewModel.q(applistViewModel8, itemId, false);
                                iconDropAnim.addListener(new x(this, itemId, arrayList, arrayListH, iconView2));
                                iconDropAnim.start();
                                str = "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo";
                                point2 = pointFindCellCoordinate;
                            } else {
                                ArrayList arrayList2 = new ArrayList(cn.n.u0(dragItems, 10));
                                Iterator<T> it2 = dragItems.iterator();
                                while (it2.hasNext()) {
                                    arrayList2.add(((DragItem) it2.next()).getItem());
                                }
                                ArrayList arrayListH2 = h(dragItems, dragEvent, maxCountInPreview - 1);
                                int itemId2 = iconView2.getItemId();
                                LogTagBuildersKt.info(this, "dropToCreateFolder targetView=" + iconView2 + " " + itemId2);
                                ViewGroup.LayoutParams layoutParams = iconView2.getLayoutParams();
                                k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
                                int cellX = ((CellLayout.LayoutParams) layoutParams).getCellX();
                                ViewGroup.LayoutParams layoutParams2 = iconView2.getLayoutParams();
                                k.k(layoutParams2, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
                                int cellY = ((CellLayout.LayoutParams) layoutParams2).getCellY();
                                getOccupied().markCells(cellX, cellY, 1, 1, false);
                                ApplistViewModel applistViewModel9 = this.f6588h;
                                if (applistViewModel9 == null) {
                                    k.Z("viewModel");
                                    throw null;
                                }
                                e eVarD = applistViewModel9.D(itemId2);
                                if (eVarD != null) {
                                    int newHoneyId = applistViewModel9.f6665l.getNewHoneyId();
                                    ha.d dVarT = applistViewModel9.T(eVarD.d(), eVarD.e(), newHoneyId, eVarD.c());
                                    ArrayList arrayList3 = new ArrayList();
                                    LogTagBuildersKt.info(applistViewModel9, "createFolderByDrop target: " + eVarD + "  folderId: " + newHoneyId);
                                    ArrayList arrayList4 = applistViewModel9.f6666l0;
                                    Iterator it3 = arrayList4.iterator();
                                    while (it3.hasNext()) {
                                        BaseItem baseItem = (BaseItem) it3.next();
                                        Iterator it4 = it3;
                                        Iterator it5 = applistViewModel9.f6681q0.iterator();
                                        while (true) {
                                            if (!it5.hasNext()) {
                                                str2 = str3;
                                                next = null;
                                                break;
                                            }
                                            next = it5.next();
                                            Iterator it6 = it5;
                                            str2 = str3;
                                            if (((e) next).c().getId() == baseItem.getId()) {
                                                break;
                                            }
                                            it5 = it6;
                                            str3 = str2;
                                        }
                                        e eVar = (e) next;
                                        if (eVar != null) {
                                            LogTagBuildersKt.info(applistViewModel9, "createFolderByDrop source: " + eVar);
                                            arrayList3.add(eVar);
                                        }
                                        it3 = it4;
                                        pointFindCellCoordinate = pointFindCellCoordinate;
                                        str3 = str2;
                                    }
                                    str = str3;
                                    point2 = pointFindCellCoordinate;
                                    applistViewModel9.G0(dVarT, eVarD, arrayList3, newHoneyId);
                                    ObservableArrayList observableArrayList = applistViewModel9.C;
                                    observableArrayList.add(dVarT);
                                    observableArrayList.remove(eVarD);
                                    applistViewModel9.n0();
                                    ApplistViewModel.d0(applistViewModel9, uh.a.c(eVarD), o.f18313e, false, true, false, 112);
                                    arrayList4.clear();
                                    applistViewModel9.S();
                                } else {
                                    str = "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo";
                                    point2 = pointFindCellCoordinate;
                                }
                                ValueAnimator iconDropAnim2 = iconView2.getIconDropAnim(arrayListH2);
                                FolderIconView folderChildAt = getFolderChildAt(cellX, cellY);
                                if (folderChildAt != null) {
                                    folderChildAt.setVisibility(4);
                                    folderIconView = folderChildAt;
                                } else {
                                    folderIconView = null;
                                }
                                iconDropAnim2.addListener(new w(this, folderIconView, iconView2, arrayList2, arrayListH2));
                                iconDropAnim2.start();
                            }
                        } else {
                            str = "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo";
                            point2 = pointFindCellCoordinate;
                            g(this.f6594n, false);
                            int itemId3 = iconView2.getItemId();
                            if (iconView2 instanceof FolderIconView) {
                                ApplistViewModel applistViewModel10 = this.f6588h;
                                if (applistViewModel10 == null) {
                                    k.Z("viewModel");
                                    throw null;
                                }
                                ApplistViewModel.q(applistViewModel10, itemId3, true);
                            } else {
                                ApplistViewModel applistViewModel11 = this.f6588h;
                                if (applistViewModel11 == null) {
                                    k.Z("viewModel");
                                    throw null;
                                }
                                applistViewModel11.f6671n.gotoScreen(AppScreen.Normal.INSTANCE);
                                ApplistViewModel applistViewModel12 = this.f6588h;
                                if (applistViewModel12 == null) {
                                    k.Z("viewModel");
                                    throw null;
                                }
                                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(applistViewModel12), null, null, new p(applistViewModel12, itemId3, null), 3, null);
                            }
                        }
                        iconView = null;
                    } else {
                        iconView = null;
                        str = "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo";
                        point2 = pointFindCellCoordinate;
                    }
                    this.f6594n = iconView;
                } else {
                    str = "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo";
                    point2 = pointFindCellCoordinate;
                    LogTagBuildersKt.info(this, "ACTION_DROP - drop to folder failed " + childAt + " " + view);
                    f();
                }
                nVar = mm.n.f17980a;
            } else {
                str = "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo";
                point2 = pointFindCellCoordinate;
                nVar = null;
            }
            if (nVar == null) {
                LogTagBuildersKt.info(this, "ACTION_DROP - drop to folder failed " + point2);
                f();
            }
        }
        Object localState3 = dragEvent.getLocalState();
        String str4 = str;
        k.k(localState3, str4);
        um.e dropCallback = ((DragInfo) localState3).getDropCallback();
        DropTarget.AppsList appsList = DropTarget.AppsList.INSTANCE;
        Object localState4 = dragEvent.getLocalState();
        k.k(localState4, str4);
        dropCallback.invoke(appsList, (DragInfo) localState4);
        if (!getAccessibilityUtils().isScreenReaderEnabled() || (dragAnnouncer = this.f6599s) == null) {
            return;
        }
        dragAnnouncer.resetDescription();
    }

    public final void l(DragEvent dragEvent, Point point) {
        mm.n nVar;
        DragAnnouncer dragAnnouncer;
        FastRecyclerView frViewTypeParent;
        ApplistViewModel applistViewModel = this.f6588h;
        if (applistViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        if (applistViewModel.f6700x0 instanceof PopupFolderMode) {
            return;
        }
        Point point2 = this.f6596p;
        if (point2 != null) {
            Point pointI = i(dragEvent);
            int scaledTouchSlop = ViewConfiguration.get(getContext()).getScaledTouchSlop();
            if (Math.abs(point2.x - pointI.x) > scaledTouchSlop || Math.abs(point2.y - pointI.y) > scaledTouchSlop) {
                Job job = this.f6597q;
                if (job != null) {
                    Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                }
                this.f6597q = null;
                this.f6596p = null;
            }
        }
        int iJ = j(findCellCoordinate(((int) dragEvent.getX()) - point.x, ((int) dragEvent.getY()) - point.y));
        View childWithRank = getChildWithRank(iJ);
        if (this.f6592l != iJ) {
            if (getAccessibilityUtils().isScreenReaderEnabled()) {
                if (this.f6599s == null && (frViewTypeParent = getFrViewTypeParent()) != null) {
                    this.f6599s = new DragAnnouncer(frViewTypeParent, this, getAccessibilityUtils());
                }
                DragAnnouncer dragAnnouncer2 = this.f6599s;
                if (dragAnnouncer2 != null) {
                    dragAnnouncer2.enterNewCell(new Point(iJ % getCellX(), iJ / getCellX()));
                }
            }
            Job job2 = this.f6591k;
            if (job2 != null) {
                Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
            }
            this.f6591k = null;
            Job job3 = this.f6593m;
            if (job3 != null) {
                Job.DefaultImpls.cancel$default(job3, (CancellationException) null, 1, (Object) null);
            }
            this.f6593m = null;
            DragOutlineProvider.hideCurrentOutline$default(getDragOutlineProvider(), false, 1, null);
            if (childWithRank == null && this.f6598r) {
                d(iJ);
                if (getAccessibilityUtils().isScreenReaderEnabled() && (dragAnnouncer = this.f6599s) != null) {
                    DragAnnouncer.announce$default(dragAnnouncer, 0, false, 2, null);
                }
            }
        }
        if (childWithRank != null) {
            IconView iconView = (IconView) childWithRank;
            if (this.f6591k == null) {
                this.f6591k = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new z(this, iJ, null), 3, null);
            }
            Object localState = dragEvent.getLocalState();
            k.k(localState, "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo");
            List<DragItem> dragItems = ((DragInfo) localState).getDragItems();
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
            if (!(!arrayList2.isEmpty())) {
                if (iconView.isDrawBgBounds(dragEvent.getX() - point.x, dragEvent.getY() - point.y)) {
                    Job job4 = this.f6591k;
                    if (job4 != null) {
                        Job.DefaultImpls.cancel$default(job4, (CancellationException) null, 1, (Object) null);
                    }
                    this.f6591k = null;
                    IconView iconView2 = this.f6594n;
                    if (iconView2 != null && !k.d(iconView, iconView2)) {
                        g(this.f6594n, false);
                    }
                    if (this.f6593m == null && (iconView instanceof FolderIconView)) {
                        this.f6593m = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new y(this, iconView, null), 3, null);
                    }
                    g(iconView, true);
                    ApplistViewModel applistViewModel2 = this.f6588h;
                    if (applistViewModel2 == null) {
                        k.Z("viewModel");
                        throw null;
                    }
                    applistViewModel2.f6678p0 = 1;
                    if (getAccessibilityUtils().isScreenReaderEnabled()) {
                        DragAnnouncer dragAnnouncer3 = this.f6599s;
                        if (dragAnnouncer3 != null) {
                            dragAnnouncer3.foderingChecked();
                        }
                        DragAnnouncer dragAnnouncer4 = this.f6599s;
                        if (dragAnnouncer4 != null) {
                            DragAnnouncer.announce$default(dragAnnouncer4, 1, false, 2, null);
                        }
                    }
                } else {
                    f();
                }
                ApplistViewModel applistViewModel3 = this.f6588h;
                if (applistViewModel3 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                LogTagBuildersKt.info(this, "onDragIconCell " + applistViewModel3.f6678p0 + " " + getPageIndex());
            }
            nVar = mm.n.f17980a;
        } else {
            nVar = null;
        }
        if (nVar == null && this.f6591k == null && iJ != this.f6590j) {
            this.f6591k = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new z(this, iJ, null), 3, null);
        }
        this.f6592l = iJ;
        if (point.x < getWidth()) {
            CellLayout.pullNextPage$default(this, dragEvent, null, 2, null);
        }
    }

    public final void m(int i6) {
        if (this.f6590j != i6) {
            ApplistViewModel applistViewModel = this.f6588h;
            if (applistViewModel == null) {
                k.Z("viewModel");
                throw null;
            }
            ApplistViewModel.t0(applistViewModel, i6, getPageIndex(), 0, 12);
        }
        this.f6590j = i6;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // android.view.View.OnDragListener
    public final boolean onDrag(View view, DragEvent dragEvent) {
        DragAnnouncer dragAnnouncer;
        DragAnnouncer dragAnnouncer2;
        MutableLiveData<Boolean> mutableLiveDataIsLocked;
        Integer numValueOf = dragEvent != null ? Integer.valueOf(dragEvent.getAction()) : null;
        boolean z2 = false;
        if (numValueOf != null && numValueOf.intValue() == 1) {
            if (dragEvent.getLocalState() != null) {
                Object localState = dragEvent.getLocalState();
                if (localState instanceof DragInfo) {
                    DragInfo dragInfo = (DragInfo) localState;
                    HoneyType honeyType = HoneyType.APPLIST;
                    if (dragInfo.from(honeyType) || dragInfo.from(AppScreen.OpenFolder.INSTANCE)) {
                        if (this.f6595o == null) {
                            this.f6595o = DragAnimationOperator.Companion.getDragAnimationOperator(this);
                        }
                        LogTagBuildersKt.info(this, "ACTION_DRAG_STARTED");
                        this.f6590j = -1;
                        this.f6592l = -1;
                        this.f6596p = null;
                        this.f6598r = false;
                        if (dragEvent.getX() < 0.0f || dragEvent.getX() > getWidth()) {
                            FastRecyclerView frViewTypeParent = getFrViewTypeParent();
                            if (!(frViewTypeParent != null && frViewTypeParent.getChildCount() == 1)) {
                                return true;
                            }
                        }
                        boolean zFrom = dragInfo.from(honeyType);
                        if (zFrom && this.f6595o == null) {
                            Iterator<T> it = dragInfo.getDragItems().iterator();
                            while (it.hasNext()) {
                                View view2 = ((DragItem) it.next()).getView();
                                if (view2 != null) {
                                    ViewExtensionKt.removeFromParent(view2);
                                }
                            }
                        }
                        ApplistViewModel applistViewModel = this.f6588h;
                        if (applistViewModel == null) {
                            k.Z("viewModel");
                            throw null;
                        }
                        List<DragItem> dragItems = dragInfo.getDragItems();
                        ArrayList arrayList = new ArrayList(cn.n.u0(dragItems, 10));
                        Iterator<T> it2 = dragItems.iterator();
                        while (it2.hasNext()) {
                            arrayList.add(((DragItem) it2.next()).getItem());
                        }
                        applistViewModel.E0(arrayList, zFrom);
                        if (zFrom) {
                            m(j(findCellCoordinate((int) dragEvent.getX(), (int) dragEvent.getY())));
                        }
                        if (!dragInfo.from(AppScreen.Select.INSTANCE)) {
                            return true;
                        }
                        if (Rune.Companion.getSUPPORT_FOLDER_LOCK()) {
                            List<DragItem> dragItems2 = dragInfo.getDragItems();
                            if (!(dragItems2 instanceof Collection) || !dragItems2.isEmpty()) {
                                Iterator<T> it3 = dragItems2.iterator();
                                while (it3.hasNext()) {
                                    BaseItem item = ((DragItem) it3.next()).getItem();
                                    FolderItem folderItem = item instanceof FolderItem ? (FolderItem) item : null;
                                    if ((folderItem == null || (mutableLiveDataIsLocked = folderItem.isLocked()) == null) ? false : k.d(mutableLiveDataIsLocked.getValue(), Boolean.TRUE)) {
                                        z2 = true;
                                        break;
                                    }
                                }
                            }
                            if (z2) {
                                return true;
                            }
                        }
                        this.f6596p = i(dragEvent);
                        this.f6597q = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new v(this, dragInfo.getDragItems().size(), null), 3, null);
                        return true;
                    }
                }
                LogTagBuildersKt.errorInfo(this, "not valid type");
            }
        } else {
            if (numValueOf != null && numValueOf.intValue() == 2) {
                l(dragEvent, new Point());
                return true;
            }
            if (numValueOf != null && numValueOf.intValue() == 3) {
                k(dragEvent, new Point());
                return true;
            }
            if (numValueOf != null && numValueOf.intValue() == 5) {
                LogTagBuildersKt.info(this, "ACTION_DRAG_ENTERED " + this.f6590j + " " + getPageIndex());
                this.f6598r = true;
                ApplistViewModel applistViewModel2 = this.f6588h;
                if (applistViewModel2 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                if (applistViewModel2.f6678p0 == 1) {
                    f();
                }
                this.f6592l = -1;
                Object localState2 = dragEvent.getLocalState();
                DragInfo dragInfo2 = localState2 instanceof DragInfo ? (DragInfo) localState2 : null;
                if (dragInfo2 == null || !(!dragInfo2.getDragItems().isEmpty())) {
                    return true;
                }
                DragOutlineProvider dragOutlineProvider = getDragOutlineProvider();
                Context context = getContext();
                k.l(context, "context");
                View view3 = ((DragItem) m.H0(dragInfo2.getDragItems())).getView();
                int cellWidth = getCellWidth();
                int cellHeight = getCellHeight();
                u uVar = new u(this);
                Resources resources = getContext().getResources();
                k.l(resources, "context.resources");
                ApplistViewModel applistViewModel3 = this.f6588h;
                if (applistViewModel3 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                q qVar = applistViewModel3.A;
                dragOutlineProvider.createDragOutline(context, view3, cellWidth, cellHeight, uVar, new OutlineStyleProvider(resources, qVar != null ? qVar.f12999r : null, false, 0, 0, null, R.color.app_label_color, false, 188, null), (64 & 64) != 0 ? false : false);
                return true;
            }
            if (numValueOf != null && numValueOf.intValue() == 6) {
                LogTagBuildersKt.info(this, "ACTION_DRAG_EXITED " + dragEvent.getX() + " " + getPageIndex());
                this.f6598r = false;
                ApplistViewModel applistViewModel4 = this.f6588h;
                if (applistViewModel4 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                if (applistViewModel4.f6678p0 == 1) {
                    f();
                }
                DragOutlineProvider.hideCurrentOutline$default(getDragOutlineProvider(), false, 1, null);
                if (!getAccessibilityUtils().isScreenReaderEnabled() || (dragAnnouncer2 = this.f6599s) == null) {
                    return true;
                }
                dragAnnouncer2.resetDescription();
                return true;
            }
            if (numValueOf != null && numValueOf.intValue() == 4) {
                LogTagBuildersKt.info(this, "ACTION_DRAG_ENDED");
                Job job = this.f6591k;
                if (job != null) {
                    Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                }
                this.f6591k = null;
                Job job2 = this.f6593m;
                if (job2 != null) {
                    Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
                }
                this.f6593m = null;
                Job job3 = this.f6597q;
                if (job3 != null) {
                    Job.DefaultImpls.cancel$default(job3, (CancellationException) null, 1, (Object) null);
                }
                this.f6597q = null;
                this.f6596p = null;
                getDragOutlineProvider().clearDragOutline();
                e();
                this.f6598r = false;
                if (!getAccessibilityUtils().isScreenReaderEnabled() || (dragAnnouncer = this.f6599s) == null) {
                    return true;
                }
                dragAnnouncer.resetDescription();
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0027  */
    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        boolean z2;
        ApplistViewModel applistViewModel = this.f6588h;
        if (applistViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        if (k.d(applistViewModel.f6695v0, AppScreen.Grid.INSTANCE)) {
            z2 = false;
        } else {
            ApplistViewModel applistViewModel2 = this.f6588h;
            if (applistViewModel2 == null) {
                k.Z("viewModel");
                throw null;
            }
            if (k.d(applistViewModel2.f6695v0, AppScreen.CleanUp.INSTANCE)) {
                z2 = false;
            } else {
                z2 = true;
            }
        }
        FastRecyclerView frViewTypeParent = getFrViewTypeParent();
        boolean zIsScrolling = frViewTypeParent != null ? frViewTypeParent.isScrolling() : false;
        boolean z3 = !z2 || zIsScrolling;
        if (z3) {
            LogTagBuildersKt.info(this, "block touch inIconClickableState:" + z2 + " isScrolling:" + zIsScrolling);
        }
        if (z3) {
            return true;
        }
        return super.onInterceptTouchEvent(motionEvent);
    }

    @Override // android.view.View
    public final String toString() {
        return super.toString() + " - pageIndex:" + getPageIndex() + ", visibility:" + getVisibility() + ", alpha:" + getAlpha();
    }

    @Override // com.honeyspace.ui.common.CellLayout
    public final void onDrag(DragEvent dragEvent, Point point) {
        k.m(dragEvent, "event");
        k.m(point, "diffPoint");
        int action = dragEvent.getAction();
        if (action == 2) {
            l(dragEvent, point);
        } else {
            if (action != 3) {
                return;
            }
            k(dragEvent, point);
        }
    }
}
