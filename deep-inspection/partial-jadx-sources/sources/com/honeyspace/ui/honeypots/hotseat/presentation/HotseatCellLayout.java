package com.honeyspace.ui.honeypots.hotseat.presentation;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Point;
import android.graphics.Rect;
import android.support.v4.media.e;
import android.util.AttributeSet;
import android.util.Property;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import cn.f;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.taskbar.TaskbarController;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.GridOccupancy;
import com.honeyspace.ui.common.MultiSelectPanel;
import com.honeyspace.ui.common.accessibility.DragAnnouncer;
import com.honeyspace.ui.common.databinding.MultiSelectPanelBinding;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DragOutlineProvider;
import com.honeyspace.ui.common.drag.OutlineStyleProvider;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.iconview.c;
import com.honeyspace.ui.common.model.FolderStyle;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import com.sec.android.app.launcher.R;
import fc.d;
import fc.g;
import fc.i;
import fc.l;
import fc.m;
import gi.k;
import hb.a0;
import hc.h0;
import hc.k0;
import hc.l0;
import hc.m0;
import hc.n0;
import hc.o0;
import hc.p0;
import hc.q0;
import hc.r0;
import java.util.ArrayList;
import java.util.Iterator;
import jc.s0;
import kotlin.jvm.internal.v;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.SharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;
import m6.s;
import mm.n;
import r8.h;
import r8.j;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class HotseatCellLayout extends CellLayout {
    public static final /* synthetic */ int w = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f6957e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f6958h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public FolderStyle f6959i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f6960j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public TaskbarController f6961k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public h0 f6962l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public HoneyPot f6963m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public HotseatViewModel f6964n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public AnimatorSet f6965o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public AnimatorSet f6966p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f6967q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final MutableSharedFlow f6968r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final SharedFlow f6969s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public DragAnnouncer f6970t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public boolean f6971u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public float f6972v;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HotseatCellLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6958h = e.l("HotseatCellLayout@", System.identityHashCode(this));
        this.f6965o = new AnimatorSet();
        this.f6967q = true;
        MutableSharedFlow mutableSharedFlowMutableSharedFlow$default = SharedFlowKt.MutableSharedFlow$default(1, 0, null, 6, null);
        this.f6968r = mutableSharedFlowMutableSharedFlow$default;
        this.f6969s = FlowKt.asSharedFlow(mutableSharedFlowMutableSharedFlow$default);
        this.f6971u = true;
        this.f6972v = 1.0f;
        setCellX(1);
        setCellY(1);
    }

    private final l0 getContainerPadding() {
        l lVar;
        MutableStateFlow mutableStateFlowD;
        l lVar2;
        MutableStateFlow mutableStateFlowC;
        HotseatViewModel hotseatViewModel = this.f6964n;
        if (hotseatViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        m mVar = hotseatViewModel.f6987h0;
        int iIntValue = 0;
        int iIntValue2 = (mVar == null || (lVar2 = mVar.f11010h) == null || (mutableStateFlowC = lVar2.c()) == null) ? 0 : ((Number) mutableStateFlowC.getValue()).intValue();
        HotseatViewModel hotseatViewModel2 = this.f6964n;
        if (hotseatViewModel2 == null) {
            k.Z("viewModel");
            throw null;
        }
        m mVar2 = hotseatViewModel2.f6987h0;
        if (mVar2 != null && (lVar = mVar2.f11010h) != null && (mutableStateFlowD = lVar.d()) != null) {
            iIntValue = ((Number) mutableStateFlowD.getValue()).intValue();
        }
        return new l0(iIntValue2, iIntValue);
    }

    private final int getEmptyCellCount() {
        int cellY = getCellY();
        int i6 = 0;
        for (int i10 = 0; i10 < cellY; i10++) {
            int cellX = getCellX();
            for (int i11 = 0; i11 < cellX; i11++) {
                if (e(getChildAt(i11, i10))) {
                    i6++;
                }
            }
        }
        return i6;
    }

    private final MultiSelectPanel getMultiSelectPanel() {
        HoneyPot honeyPot = this.f6963m;
        if (honeyPot == null) {
            k.Z("parentHoney");
            throw null;
        }
        MultiSelectPanelBinding multiSelectPanelBinding = (MultiSelectPanelBinding) DataBindingUtil.getBinding((FrameLayout) honeyPot.getRoot().getView().findViewById(R.id.multi_select_panel));
        if (multiSelectPanelBinding != null) {
            return multiSelectPanelBinding.getVm();
        }
        return null;
    }

    public static void s(HotseatCellLayout hotseatCellLayout, int i6, BaseItem baseItem, int i10) {
        if ((i10 & 1) != 0) {
            i6 = -1;
        }
        if ((i10 & 2) != 0) {
            baseItem = null;
        }
        HotseatViewModel hotseatViewModel = hotseatCellLayout.f6964n;
        if (hotseatViewModel != null) {
            hotseatViewModel.h0(i6, baseItem, false, false);
        } else {
            k.Z("viewModel");
            throw null;
        }
    }

    private final void setCenterAlign(IconView iconView) {
        HotseatViewModel hotseatViewModel = this.f6964n;
        if (hotseatViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        if (!hotseatViewModel.X && iconView.getIconStyle().getOrientation() == 1) {
            ViewGroup.LayoutParams layoutParams = iconView.getLayoutParams();
            k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
            CellLayout.LayoutParams layoutParams2 = (CellLayout.LayoutParams) layoutParams;
            if (layoutParams2.isLockedToGrid()) {
                if (layoutParams2.getCellX() == 0 && layoutParams2.getCellY() == 0 && getCellX() == 1) {
                    layoutParams2.setX(((getWidth() - iconView.iconSize()) / 2) - iconView.getIconStyle().getIconPadding().x);
                    iconView.layout(layoutParams2.getX(), layoutParams2.getY(), layoutParams2.getX() + ((ViewGroup.MarginLayoutParams) layoutParams2).width, layoutParams2.getY() + ((ViewGroup.MarginLayoutParams) layoutParams2).height);
                } else {
                    layoutParams2.setX(getCellWidth() * layoutParams2.getCellX());
                    iconView.layout(layoutParams2.getX(), layoutParams2.getY(), layoutParams2.getX() + ((ViewGroup.MarginLayoutParams) layoutParams2).width, layoutParams2.getY() + ((ViewGroup.MarginLayoutParams) layoutParams2).height);
                }
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:35:0x0081  */
    public static void w(HotseatCellLayout hotseatCellLayout, a aVar, int i6) {
        int cellX;
        a aVar2 = (i6 & 1) != 0 ? null : aVar;
        int i10 = 2;
        int i11 = 0;
        boolean z2 = (i6 & 2) != 0;
        hotseatCellLayout.getClass();
        LogTagBuildersKt.debug(hotseatCellLayout, "removeEmptyCell()");
        if (!hotseatCellLayout.f()) {
            if (aVar2 != null) {
                aVar2.mo181invoke();
                return;
            }
            return;
        }
        l0 containerPadding = hotseatCellLayout.getContainerPadding();
        Point emptyCellPosition = hotseatCellLayout.getEmptyCellPosition();
        ArrayList<View> arrayList = new ArrayList();
        nm.l.y0(arrayList, k9.a.B(hotseatCellLayout));
        nm.k.w0(arrayList, new a0(9));
        HotseatViewModel hotseatViewModel = hotseatCellLayout.f6964n;
        if (hotseatViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        if (hotseatViewModel.D()) {
            HotseatViewModel hotseatViewModel2 = hotseatCellLayout.f6964n;
            if (hotseatViewModel2 == null) {
                k.Z("viewModel");
                throw null;
            }
            if (hotseatViewModel2.P()) {
                int childCount = hotseatCellLayout.getChildCount();
                HotseatViewModel hotseatViewModel3 = hotseatCellLayout.f6964n;
                if (hotseatViewModel3 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                if (childCount >= hotseatViewModel3.E()) {
                    HotseatViewModel hotseatViewModel4 = hotseatCellLayout.f6964n;
                    if (hotseatViewModel4 == null) {
                        k.Z("viewModel");
                        throw null;
                    }
                    cellX = hotseatViewModel4.E();
                } else {
                    cellX = hotseatCellLayout.getCellX() - 1;
                }
            } else {
                cellX = hotseatCellLayout.getCellX() - 1;
            }
        } else {
            cellX = hotseatCellLayout.getCellX() - 1;
        }
        hotseatCellLayout.setCellX(Math.max(cellX, 1));
        hotseatCellLayout.setCellY(1);
        HotseatViewModel hotseatViewModel5 = hotseatCellLayout.f6964n;
        if (hotseatViewModel5 == null) {
            k.Z("viewModel");
            throw null;
        }
        hotseatCellLayout.setOccupied(new GridOccupancy(hotseatViewModel5.L(), hotseatCellLayout.getCellY()));
        HotseatViewModel hotseatViewModel6 = hotseatCellLayout.f6964n;
        if (hotseatViewModel6 == null) {
            k.Z("viewModel");
            throw null;
        }
        if (!hotseatViewModel6.X || hotseatViewModel6.Q()) {
            HotseatViewModel hotseatViewModel7 = hotseatCellLayout.f6964n;
            if (hotseatViewModel7 == null) {
                k.Z("viewModel");
                throw null;
            }
            if (hotseatViewModel7.Q()) {
                h0 h0Var = hotseatCellLayout.f6962l;
                if (h0Var == null) {
                    k.Z("adapter");
                    throw null;
                }
                h0.t(h0Var, hotseatCellLayout, cn.m.w0(k9.a.B(hotseatCellLayout)));
            } else {
                hotseatCellLayout.C();
            }
            CellLayout.calculateCellSize$default(hotseatCellLayout, hotseatCellLayout.getLayoutParams().width, 0, 2, null);
        } else {
            CellLayout.calculateCellSize$default(hotseatCellLayout, 0, 0, 3, null);
        }
        if (hotseatCellLayout.f6965o.isRunning()) {
            hotseatCellLayout.f6965o.cancel();
        }
        ArrayList arrayList2 = new ArrayList();
        int i12 = hotseatCellLayout.i();
        for (View view : arrayList) {
            ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
            CellLayout.LayoutParams layoutParams2 = layoutParams instanceof CellLayout.LayoutParams ? (CellLayout.LayoutParams) layoutParams : null;
            if (layoutParams2 != null) {
                view.setVisibility(i11);
                Point point = new Point(emptyCellPosition.x < layoutParams2.getCellX() ? layoutParams2.getCellX() - ((i12 < 0 || layoutParams2.getCellX() != i12 + 1) ? (i12 < 0 || i12 != layoutParams2.getCellX() || hotseatCellLayout.getCellX() <= layoutParams2.getCellX()) ? 1 : i11 : i10) : layoutParams2.getCellX(), layoutParams2.getCellY());
                if (z2) {
                    arrayList2.add(hotseatCellLayout.o(view, point, hotseatCellLayout.k(containerPadding)));
                } else {
                    hotseatCellLayout.q(point.x, view, point.y);
                    hotseatCellLayout.layoutChild(view);
                }
            }
            i10 = 2;
            i11 = 0;
        }
        if (!(!arrayList2.isEmpty())) {
            hotseatCellLayout.z();
            if (aVar2 != null) {
                aVar2.mo181invoke();
                return;
            }
            return;
        }
        hotseatCellLayout.f6965o.getChildAnimations().clear();
        AnimatorSet animatorSet = new AnimatorSet();
        hotseatCellLayout.f6965o = animatorSet;
        animatorSet.playTogether(arrayList2);
        animatorSet.addListener(new j(4, hotseatCellLayout, aVar2));
        animatorSet.start();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r11v0, types: [boolean] */
    /* JADX WARN: Type inference failed for: r11v10 */
    /* JADX WARN: Type inference failed for: r11v2 */
    /* JADX WARN: Type inference failed for: r11v6 */
    /* JADX WARN: Type inference failed for: r11v7 */
    /* JADX WARN: Type inference failed for: r11v9 */
    public final void A(boolean z2) {
        LogTagBuildersKt.info(this, "shrinkEmptyCells() remainEmptyCell = " + ((boolean) z2));
        if (getEmptyCellCount() <= z2) {
            return;
        }
        int childCount = getChildCount() + (z2 == true ? 1 : 0);
        HotseatViewModel hotseatViewModel = this.f6964n;
        if (hotseatViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        int iMax = Math.max(Math.min(childCount, hotseatViewModel.L()), 1);
        HotseatViewModel hotseatViewModel2 = this.f6964n;
        if (hotseatViewModel2 == null) {
            k.Z("viewModel");
            throw null;
        }
        if (hotseatViewModel2.D()) {
            HotseatViewModel hotseatViewModel3 = this.f6964n;
            if (hotseatViewModel3 == null) {
                k.Z("viewModel");
                throw null;
            }
            if (hotseatViewModel3.P()) {
                HotseatViewModel hotseatViewModel4 = this.f6964n;
                if (hotseatViewModel4 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                iMax = Math.min(iMax, hotseatViewModel4.E());
            }
        }
        if (getCellX() == iMax) {
            HotseatViewModel hotseatViewModel5 = this.f6964n;
            if (hotseatViewModel5 == null) {
                k.Z("viewModel");
                throw null;
            }
            if (!hotseatViewModel5.D()) {
                return;
            }
        }
        setCellX(iMax);
        setCellY(1);
        HotseatViewModel hotseatViewModel6 = this.f6964n;
        if (hotseatViewModel6 == null) {
            k.Z("viewModel");
            throw null;
        }
        setOccupied(new GridOccupancy(hotseatViewModel6.L(), getCellY()));
        CellLayout.calculateCellSize$default(this, 0, 0, 3, null);
        boolean z3 = ~z2 ? 1 : 0;
        if (this.f6965o.isRunning()) {
            this.f6965o.cancel();
        }
        ArrayList arrayList = new ArrayList();
        arrayList.addAll(cn.m.H0(k9.a.B(this)));
        if (arrayList.size() > 1) {
            nm.k.w0(arrayList, new a0(10));
        }
        ArrayList arrayList2 = new ArrayList();
        int size = arrayList.size();
        int i6 = 0;
        int i10 = 0;
        ?? r11 = z3;
        while (i6 < size) {
            Object obj = arrayList.get(i6);
            k.l(obj, "childrenClone[i]");
            View view = (View) obj;
            ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
            k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
            if (i10 != ((CellLayout.LayoutParams) layoutParams).getCellX() && r11 == 0) {
                i10++;
                r11 = 1;
            }
            arrayList2.add(o(view, new Point(i10, 0), new l0(0, 0)));
            i6++;
            i10++;
            r11 = r11;
        }
        this.f6965o.getChildAnimations().clear();
        AnimatorSet animatorSet = new AnimatorSet();
        this.f6965o = animatorSet;
        animatorSet.playTogether(arrayList2);
        animatorSet.start();
    }

    public final void B(a aVar) {
        w(this, aVar, 2);
        this.f6967q = true;
        HotseatViewModel hotseatViewModel = this.f6964n;
        if (hotseatViewModel != null) {
            HotseatViewModel.j0(hotseatViewModel, false, false, null, false, null, false, 63);
        } else {
            k.Z("viewModel");
            throw null;
        }
    }

    public final void C() {
        l lVar;
        HotseatViewModel hotseatViewModel = this.f6964n;
        if (hotseatViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        m mVar = hotseatViewModel.f6987h0;
        if (mVar == null || (lVar = mVar.f11010h) == null) {
            return;
        }
        LogTagBuildersKt.info(this, "updatePaddingAndWidth cellX=" + getCellX());
        lVar.i(getCellX());
        getLayoutParams().width = (lVar.g() - ((Number) lVar.c().getValue()).intValue()) - ((Number) lVar.d().getValue()).intValue();
        HotseatViewModel hotseatViewModel2 = this.f6964n;
        if (hotseatViewModel2 != null) {
            hotseatViewModel2.Z.setValue(Integer.valueOf(getLayoutParams().width / getCellX()));
        } else {
            k.Z("viewModel");
            throw null;
        }
    }

    public final void D() {
        h0 h0Var = this.f6962l;
        if (h0Var == null) {
            k.Z("adapter");
            throw null;
        }
        for (i iVar : h0Var.f13317y) {
            View viewM = m(iVar);
            if (!iVar.isFolderItem() && (iVar.b() instanceof AppItem)) {
                IconView iconView = viewM instanceof IconView ? (IconView) viewM : null;
                IconItem iconItemB = iVar.b();
                k.k(iconItemB, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                boolean z2 = ((AppItem) iconItemB).getRunningTaskId() != -1;
                iVar.f10988h = z2;
                if (iconView != null) {
                    iconView.updateRunningCueVisibility(z2);
                }
            }
        }
    }

    public final void c(int i6, ArrayList arrayList, boolean z2, boolean z3) {
        HotseatViewModel hotseatViewModel = this.f6964n;
        if (hotseatViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        LogTagBuildersKt.info(this, "addToExistFolder result : " + hotseatViewModel.u(i6, arrayList, z2, z3));
    }

    public final void d(Point point) {
        if (getChildAt(point.x, point.y) != null) {
            return;
        }
        if (isRtl()) {
            point.x = (getCellX() - point.x) - 1;
        }
        DragOutlineProvider dragOutlineProvider = getDragOutlineProvider();
        Context context = getContext();
        k.l(context, "context");
        int cellWidth = getCellWidth();
        int cellHeight = getCellHeight();
        HotseatViewModel hotseatViewModel = this.f6964n;
        if (hotseatViewModel != null) {
            dragOutlineProvider.checkAndUpdateDragOutlinePosition(context, point, cellWidth, cellHeight, (112 & 16) != 0 ? 1 : 0, (112 & 32) != 0 ? 1 : 0, (112 & 64) != 0 ? false : hotseatViewModel.R());
        } else {
            k.Z("viewModel");
            throw null;
        }
    }

    public final boolean e(View view) {
        if (view != null) {
            HotseatViewModel hotseatViewModel = this.f6964n;
            if (hotseatViewModel == null) {
                k.Z("viewModel");
                throw null;
            }
            if (!hotseatViewModel.Q() || view.getVisibility() == 0) {
                return false;
            }
        }
        return true;
    }

    public final boolean f() {
        int cellY = getCellY();
        for (int i6 = 0; i6 < cellY; i6++) {
            int cellX = getCellX();
            for (int i10 = 0; i10 < cellX; i10++) {
                if (e(getChildAt(i10, i6))) {
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:24:0x0095  */
    /* JADX WARN: Code duplicated, block: B:26:0x0099  */
    /* JADX WARN: Code duplicated, block: B:28:0x00a5  */
    /* JADX WARN: Code duplicated, block: B:30:0x00a9  */
    /* JADX WARN: Code duplicated, block: B:37:0x00d4  */
    public final void g(View view) {
        HotseatViewModel hotseatViewModel;
        m mVar;
        IconStyle iconStyleCopy;
        IconStyle iconStyle;
        IconStyle iconStyle2;
        IconStyle iconStyle3;
        DragOutlineProvider dragOutlineProvider = getDragOutlineProvider();
        Context context = getContext();
        k.l(context, "context");
        int cellWidth = getCellWidth();
        int cellHeight = getCellHeight();
        boolean z2 = false;
        m0 m0Var = new m0(0, this);
        Resources resources = getContext().getResources();
        k.l(resources, "context.resources");
        if (getChildCount() != 0) {
            hotseatViewModel = this.f6964n;
            if (hotseatViewModel != null) {
                k.Z("viewModel");
                throw null;
            }
            mVar = (m) hotseatViewModel.K().getValue();
            if (mVar != null) {
                iconStyleCopy = mVar.f11011i;
                iconStyle = iconStyleCopy;
            } else {
                iconStyle = null;
            }
        } else {
            IconView iconView = view instanceof IconView ? (IconView) view : null;
            if (iconView != null && (iconStyle3 = iconView.getIconStyle()) != null && iconStyle3.getOrientation() == 1) {
                z2 = true;
            }
            if (z2) {
                HotseatViewModel hotseatViewModel2 = this.f6964n;
                if (hotseatViewModel2 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                m mVar2 = (m) hotseatViewModel2.K().getValue();
                if (mVar2 == null || (iconStyle2 = mVar2.f11011i) == null) {
                    iconStyle = null;
                } else {
                    iconStyleCopy = iconStyle2.copy((32766 & 1) != 0 ? iconStyle2.iconSize : 0, (32766 & 2) != 0 ? iconStyle2.hideLabel : false, (32766 & 4) != 0 ? iconStyle2.orientation : 0, (32766 & 8) != 0 ? iconStyle2.maxLine : 0, (32766 & 16) != 0 ? iconStyle2.textColor : 0, (32766 & 32) != 0 ? iconStyle2.drawablePadding : 0, (32766 & 64) != 0 ? iconStyle2.textSize : 0.0f, (32766 & 128) != 0 ? iconStyle2.hideBadge : false, (32766 & 256) != 0 ? iconStyle2.shadowRadius : 0.0f, (32766 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? iconStyle2.shadowDx : 0.0f, (32766 & 1024) != 0 ? iconStyle2.shadowDy : 0.0f, (32766 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? iconStyle2.shadowColor : 0, (32766 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? iconStyle2.iconPadding : null, (32766 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? iconStyle2.adjustIconSize : false, (32766 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? iconStyle2.applyThemeLabel : false);
                    iconStyle = iconStyleCopy;
                }
            } else {
                hotseatViewModel = this.f6964n;
                if (hotseatViewModel != null) {
                    k.Z("viewModel");
                    throw null;
                }
                mVar = (m) hotseatViewModel.K().getValue();
                if (mVar != null) {
                    iconStyleCopy = mVar.f11011i;
                    iconStyle = iconStyleCopy;
                } else {
                    iconStyle = null;
                }
            }
        }
        OutlineStyleProvider outlineStyleProvider = new OutlineStyleProvider(resources, iconStyle, false, 0, 0, null, 0, false, 252, null);
        HotseatViewModel hotseatViewModel3 = this.f6964n;
        if (hotseatViewModel3 != null) {
            dragOutlineProvider.createDragOutline(context, view, cellWidth, cellHeight, m0Var, outlineStyleProvider, hotseatViewModel3.R());
        } else {
            k.Z("viewModel");
            throw null;
        }
    }

    public final SharedFlow<n> getDataUpdateEnd() {
        return this.f6969s;
    }

    public final DragAnnouncer getDragAnnouncer() {
        return this.f6970t;
    }

    public final boolean getDragging() {
        HoneyPot honeyPot = this.f6963m;
        if (honeyPot == null) {
            k.Z("parentHoney");
            throw null;
        }
        Honey parent = honeyPot.getParent();
        HoneyScreen honeyScreen = parent instanceof HoneyScreen ? (HoneyScreen) parent : null;
        return k.d(honeyScreen != null ? honeyScreen.getCurrentHoneyState() : null, HomeScreen.Drag.INSTANCE);
    }

    public final boolean getDropAnimationRunning() {
        return this.f6960j;
    }

    public final Point getEmptyCellPosition() {
        int cellY = getCellY();
        for (int i6 = 0; i6 < cellY; i6++) {
            int cellX = getCellX();
            for (int i10 = 0; i10 < cellX; i10++) {
                if (e(getChildAt(i10, i6))) {
                    return new Point(i10, i6);
                }
            }
        }
        return new Point(-1, -1);
    }

    public final FolderStyle getFolderStyle() {
        return this.f6959i;
    }

    public final Point getGetIconPadding() {
        IconStyle iconStyle;
        Point iconPadding;
        HotseatViewModel hotseatViewModel = this.f6964n;
        if (hotseatViewModel != null) {
            m mVar = (m) hotseatViewModel.K().getValue();
            return (mVar == null || (iconStyle = mVar.f11011i) == null || (iconPadding = iconStyle.getIconPadding()) == null) ? new Point() : iconPadding;
        }
        k.Z("viewModel");
        throw null;
    }

    public final int getGetIconSize() {
        IconStyle iconStyle;
        HotseatViewModel hotseatViewModel = this.f6964n;
        if (hotseatViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        m mVar = (m) hotseatViewModel.K().getValue();
        if (mVar == null || (iconStyle = mVar.f11011i) == null) {
            return 150;
        }
        return iconStyle.getIconSize();
    }

    public final int getHotseatMaxCount() {
        HotseatViewModel hotseatViewModel = this.f6964n;
        if (hotseatViewModel != null) {
            return hotseatViewModel.L();
        }
        k.Z("viewModel");
        throw null;
    }

    public final boolean getIsMoveMode() {
        return false;
    }

    public final int getStart() {
        return isRtl() ? getRight() : getLeft();
    }

    @Override // com.honeyspace.ui.common.CellLayout, android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6958h;
    }

    public final void h(ArrayList arrayList) {
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            Honey honeyJ = j(((Number) it.next()).intValue());
            if (honeyJ != null) {
                HoneyPot honeyPot = this.f6963m;
                if (honeyPot == null) {
                    k.Z("parentHoney");
                    throw null;
                }
                HoneyPot.removeHoney$default(honeyPot, honeyJ, false, 2, null);
            }
        }
        HotseatViewModel hotseatViewModel = this.f6964n;
        if (hotseatViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        LogTagBuildersKt.info(hotseatViewModel, "dropItems " + arrayList);
        Iterator it2 = arrayList.iterator();
        while (it2.hasNext()) {
            int iIntValue = ((Number) it2.next()).intValue();
            ArrayList arrayList2 = hotseatViewModel.P;
            ArrayList arrayList3 = new ArrayList();
            for (Object obj : arrayList2) {
                if (((i) obj).b().getId() == iIntValue) {
                    arrayList3.add(obj);
                }
            }
            Iterator it3 = arrayList3.iterator();
            while (it3.hasNext()) {
                arrayList2.remove((i) it3.next());
            }
        }
        HotseatViewModel.j0(hotseatViewModel, true, false, null, false, null, true, 14);
    }

    public final int i() {
        Object next;
        Iterator it = k9.a.B(this).iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((View) next).getTag() instanceof d));
        View view = (View) next;
        if (view == null) {
            return -1;
        }
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        CellLayout.LayoutParams layoutParams2 = layoutParams instanceof CellLayout.LayoutParams ? (CellLayout.LayoutParams) layoutParams : null;
        if (layoutParams2 != null) {
            return layoutParams2.getCellX();
        }
        return -1;
    }

    @Override // com.honeyspace.ui.common.CellLayout
    public final void initAccessibilityMoveOperator(IconView iconView) {
        k.m(iconView, "iconView");
        AccessibilityUtils accessibilityUtils = getAccessibilityUtils();
        HotseatViewModel hotseatViewModel = this.f6964n;
        if (hotseatViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        h0 h0Var = this.f6962l;
        if (h0Var != null) {
            setAccessibilityMoveOperator(new hc.k(iconView, accessibilityUtils, this, hotseatViewModel, h0Var.f13303j));
        } else {
            k.Z("adapter");
            throw null;
        }
    }

    public final Honey j(int i6) {
        HoneyPot honeyPot = this.f6963m;
        Object obj = null;
        if (honeyPot == null) {
            k.Z("parentHoney");
            throw null;
        }
        for (Object obj2 : honeyPot.getHoneys()) {
            HoneyData data = ((Honey) obj2).getData();
            boolean z2 = false;
            if (data != null && data.getId() == i6) {
                z2 = true;
            }
            if (z2) {
                obj = obj2;
                break;
            }
        }
        return (Honey) obj;
    }

    public final l0 k(l0 l0Var) {
        return new l0(l0Var.f13387a - getContainerPadding().f13387a, l0Var.f13388b - getContainerPadding().f13388b);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final ArrayList l(int i6, View view, IconItem iconItem) {
        k.m(view, "view");
        ArrayList arrayListC = uh.a.c(new DragItem(view, iconItem, new Point(i6, 0), null, 0, 24, null));
        HotseatViewModel hotseatViewModel = this.f6964n;
        if (hotseatViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        MultiSelectMode multiSelectMode = (MultiSelectMode) hotseatViewModel.Q.getValue();
        if (multiSelectMode != null && multiSelectMode.getVisibility()) {
            MultiSelectPanel multiSelectPanel = getMultiSelectPanel();
            if (multiSelectPanel != null) {
                ((DragItem) arrayListC.get(0)).setFromType(multiSelectPanel.getSelectedItemsFromType().get(Integer.valueOf(((DragItem) arrayListC.get(0)).getItem().getId())));
            }
            int id2 = iconItem.getId();
            MultiSelectPanel multiSelectPanel2 = getMultiSelectPanel();
            if (multiSelectPanel2 != null) {
                ArrayList<BaseItem> selectedItems = multiSelectPanel2.getSelectedItems();
                ArrayList<BaseItem> arrayList = new ArrayList();
                for (Object obj : selectedItems) {
                    if (((BaseItem) obj).getId() != id2) {
                        arrayList.add(obj);
                    }
                }
                for (BaseItem baseItem : arrayList) {
                    IconView itemView = multiSelectPanel2.getItemView(baseItem);
                    if (itemView == null) {
                        throw new IllegalStateException("selected view is null".toString());
                    }
                    if (!(itemView.getTag() instanceof d)) {
                        arrayListC.add(new DragItem(itemView, baseItem, null, multiSelectPanel2.getSelectedItemsFromType().get(Integer.valueOf(baseItem.getId())), 0, 20, null));
                    }
                }
            }
        }
        return arrayListC;
    }

    public final View m(i iVar) {
        Object obj;
        Object next;
        i iVar2;
        IconItem iconItemB;
        k.m(iVar, "hotseatItem");
        Iterator it = k9.a.B(this).iterator();
        do {
            obj = null;
            if (it.hasNext()) {
                next = it.next();
                Object tag = ((View) next).getTag();
                iVar2 = tag instanceof i ? (i) tag : null;
            }
            return (View) obj;
        } while (!((iVar2 == null || (iconItemB = iVar2.b()) == null || iconItemB.getId() != iVar.b().getId()) ? false : true));
        obj = next;
        return (View) obj;
    }

    public final FolderIconView n(int i6) {
        Object next;
        f fVar = new f(cn.m.z0(cn.m.z0(k9.a.B(this), fa.d.f10852y), fa.d.f10853z));
        while (fVar.hasNext()) {
            next = fVar.next();
            FolderIconView folderIconView = (FolderIconView) next;
            k.k(folderIconView, "null cannot be cast to non-null type com.honeyspace.sdk.transition.SearchableView");
            if (folderIconView.getItemId() == i6) {
                return (FolderIconView) next;
            }
        }
        next = null;
        return (FolderIconView) next;
    }

    public final ValueAnimator o(final View view, Point point, l0 l0Var) {
        int cellWidth;
        Rect rect = new Rect();
        view.getDrawingRect(rect);
        ViewParent parent = view.getParent();
        ViewGroup viewGroup = parent instanceof ViewGroup ? (ViewGroup) parent : null;
        if (viewGroup != null) {
            viewGroup.offsetDescendantRectToMyCoords(view, rect);
        }
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
        final CellLayout.LayoutParams layoutParams2 = (CellLayout.LayoutParams) layoutParams;
        final int i6 = ((ViewGroup.MarginLayoutParams) layoutParams2).width;
        q(point.x, view, point.y);
        int i10 = point.x;
        int i11 = point.y;
        final Point point2 = new Point();
        if (isRtl()) {
            cellWidth = ((getCellX() - i10) - 1) * getCellWidth();
        } else {
            cellWidth = getCellWidth() * i10;
        }
        point2.x = cellWidth;
        if (getChildCount() == 1 && getCellX() == 1) {
            IconView iconView = (IconView) view;
            if (iconView.getIconStyle().getOrientation() == 1) {
                point2.x = ((getWidth() - iconView.iconSize()) / 2) - iconView.getIconStyle().getIconPadding().x;
            }
        }
        point2.y = getCellHeight() * i11;
        final int i12 = rect.isEmpty() ? point2.x : rect.left + l0Var.f13387a;
        final int i13 = rect.isEmpty() ? point2.y : rect.top;
        final int cellWidth2 = getCellWidth();
        int i14 = point2.x;
        int i15 = point2.y;
        StringBuilder sbS = e.s("move Point(", i12, ", ", i13, ") -> Point(");
        i4.e.u(sbS, i14, ", ", i15, "), changeWidth ");
        i4.e.u(sbS, i6, " -> ", cellWidth2, ", diffPadding=");
        sbS.append(l0Var);
        LogTagBuildersKt.debug(this, sbS.toString());
        layoutParams2.setLockedToGrid(false);
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(230L);
        valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: hc.j0
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                int i16 = HotseatCellLayout.w;
                CellLayout.LayoutParams layoutParams3 = layoutParams2;
                gi.k.m(layoutParams3, "$lp");
                Point point3 = point2;
                gi.k.m(point3, "$target");
                View view2 = view;
                gi.k.m(view2, "$view");
                gi.k.m(valueAnimator, "it");
                Object animatedValue = valueAnimator.getAnimatedValue();
                gi.k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
                float fFloatValue = ((Float) animatedValue).floatValue();
                float f10 = 1 - fFloatValue;
                layoutParams3.setX((int) ((point3.x * fFloatValue) + (i12 * f10)));
                layoutParams3.setY((int) ((point3.y * fFloatValue) + (i13 * f10)));
                ((ViewGroup.MarginLayoutParams) layoutParams3).width = (int) ((fFloatValue * cellWidth2) + (f10 * i6));
                view2.layout(layoutParams3.getX(), layoutParams3.getY(), layoutParams3.getX() + ((ViewGroup.MarginLayoutParams) layoutParams3).width, layoutParams3.getY() + ((ViewGroup.MarginLayoutParams) layoutParams3).height);
            }
        });
        valueAnimatorOfFloat.addListener(new s(9, layoutParams2));
        return valueAnimatorOfFloat;
    }

    @Override // com.honeyspace.ui.common.CellLayout, android.view.View
    public final void onDraw(Canvas canvas) {
        k.m(canvas, "canvas");
        super.onDraw(canvas);
        if (this.f6971u) {
            this.f6971u = false;
            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new p0(this, null), 3, null);
        }
    }

    @Override // android.view.ViewGroup
    public final boolean onInterceptHoverEvent(MotionEvent motionEvent) {
        if (getAccessibilityUtils().isMoveMode()) {
            return true;
        }
        return super.onInterceptHoverEvent(motionEvent);
    }

    @Override // com.honeyspace.ui.common.CellLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        super.onLayout(z2, i6, i10, i11, i12);
        f fVar = new f(cn.m.z0(k9.a.B(this), fa.d.A));
        while (fVar.hasNext()) {
            setCenterAlign((IconView) fVar.next());
        }
    }

    @Override // android.view.ViewGroup
    public final boolean onRequestFocusInDescendants(int i6, Rect rect) {
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:111:0x0184  */
    /* JADX WARN: Code duplicated, block: B:17:0x0039  */
    /* JADX WARN: Code duplicated, block: B:19:0x003d  */
    public final void p(int i6) {
        HotseatViewModel hotseatViewModel;
        int iL;
        Object next;
        LogTagBuildersKt.debug(this, "makeEmptyCell() called with: position = " + i6);
        HotseatViewModel hotseatViewModel2 = this.f6964n;
        if (hotseatViewModel2 == null) {
            k.Z("viewModel");
            throw null;
        }
        if (hotseatViewModel2.D()) {
            HotseatViewModel hotseatViewModel3 = this.f6964n;
            if (hotseatViewModel3 == null) {
                k.Z("viewModel");
                throw null;
            }
            if (hotseatViewModel3.P()) {
                HotseatViewModel hotseatViewModel4 = this.f6964n;
                if (hotseatViewModel4 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                iL = hotseatViewModel4.E();
            } else {
                hotseatViewModel = this.f6964n;
                if (hotseatViewModel != null) {
                    k.Z("viewModel");
                    throw null;
                }
                iL = hotseatViewModel.L();
            }
        } else {
            hotseatViewModel = this.f6964n;
            if (hotseatViewModel != null) {
                k.Z("viewModel");
                throw null;
            }
            iL = hotseatViewModel.L();
        }
        setCellX(Math.min(iL, getCellX() + 1));
        setCellY(1);
        HotseatViewModel hotseatViewModel5 = this.f6964n;
        if (hotseatViewModel5 == null) {
            k.Z("viewModel");
            throw null;
        }
        setOccupied(new GridOccupancy(hotseatViewModel5.L(), getCellY()));
        HotseatViewModel hotseatViewModel6 = this.f6964n;
        if (hotseatViewModel6 == null) {
            k.Z("viewModel");
            throw null;
        }
        if (!hotseatViewModel6.X || hotseatViewModel6.Q()) {
            HotseatViewModel hotseatViewModel7 = this.f6964n;
            if (hotseatViewModel7 == null) {
                k.Z("viewModel");
                throw null;
            }
            if (hotseatViewModel7.Q()) {
                h0 h0Var = this.f6962l;
                if (h0Var == null) {
                    k.Z("adapter");
                    throw null;
                }
                HotseatViewModel hotseatViewModel8 = this.f6964n;
                if (hotseatViewModel8 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                h0.t(h0Var, this, hotseatViewModel8.P.size() + 1);
            } else {
                C();
            }
            CellLayout.calculateCellSize$default(this, getLayoutParams().width, 0, 2, null);
        } else {
            CellLayout.calculateCellSize$default(this, 0, 0, 3, null);
        }
        ArrayList<View> arrayList = new ArrayList();
        nm.l.y0(arrayList, k9.a.B(this));
        nm.k.w0(arrayList, new a0(8));
        for (View view : arrayList) {
            ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
            CellLayout.LayoutParams layoutParams2 = layoutParams instanceof CellLayout.LayoutParams ? (CellLayout.LayoutParams) layoutParams : null;
            if (layoutParams2 != null) {
                int i10 = layoutParams2.getCellX() >= i6 ? 1 : 0;
                HotseatViewModel hotseatViewModel9 = this.f6964n;
                if (hotseatViewModel9 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                if (hotseatViewModel9.D()) {
                    HotseatViewModel hotseatViewModel10 = this.f6964n;
                    if (hotseatViewModel10 == null) {
                        k.Z("viewModel");
                        throw null;
                    }
                    if (hotseatViewModel10.P()) {
                        HotseatViewModel hotseatViewModel11 = this.f6964n;
                        if (hotseatViewModel11 == null) {
                            k.Z("viewModel");
                            throw null;
                        }
                        if (!hotseatViewModel11.X) {
                            int childCount = getChildCount();
                            HotseatViewModel hotseatViewModel12 = this.f6964n;
                            if (hotseatViewModel12 == null) {
                                k.Z("viewModel");
                                throw null;
                            }
                            if (childCount >= hotseatViewModel12.E()) {
                                HotseatViewModel hotseatViewModel13 = this.f6964n;
                                if (hotseatViewModel13 == null) {
                                    k.Z("viewModel");
                                    throw null;
                                }
                                Iterator it = hotseatViewModel13.P.iterator();
                                do {
                                    if (!it.hasNext()) {
                                        next = null;
                                        break;
                                    }
                                    next = it.next();
                                } while (!(((i) next) instanceof d));
                                i iVar = (i) next;
                                if (iVar != null) {
                                    int cellX = layoutParams2.getCellX();
                                    HotseatViewModel hotseatViewModel14 = this.f6964n;
                                    if (hotseatViewModel14 == null) {
                                        k.Z("viewModel");
                                        throw null;
                                    }
                                    if (cellX == hotseatViewModel14.P.indexOf(iVar) - 1) {
                                        i10 = 2;
                                    }
                                    if (view.getTag() instanceof d) {
                                        i10 = 0;
                                    }
                                }
                            }
                        }
                    }
                }
                q(layoutParams2.getCellX() + i10, view, layoutParams2.getCellY());
            }
        }
    }

    public final void q(int i6, View view, int i10) {
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
        CellLayout.LayoutParams layoutParams2 = (CellLayout.LayoutParams) layoutParams;
        StringBuilder sbS = e.s("moveItem() (x=", layoutParams2.getCellX(), ",y=", layoutParams2.getCellY(), ") to (x=");
        i4.e.u(sbS, i6, ",y=", i10, ") :: ");
        sbS.append(view);
        LogTagBuildersKt.debug(this, sbS.toString());
        getOccupied().markCells(layoutParams2.getCellX(), layoutParams2.getCellY(), layoutParams2.getCellHSpan(), layoutParams2.getCellVSpan(), false);
        getOccupied().markCells(i6, i10, layoutParams2.getCellHSpan(), layoutParams2.getCellVSpan(), true);
        layoutParams2.setCellX(i6);
        layoutParams2.setCellY(i10);
    }

    /* JADX WARN: Code duplicated, block: B:140:0x031b  */
    public final void r(boolean z2, boolean z3) {
        Object next;
        boolean z9;
        Object next2;
        if (z2 || this.f6967q) {
            this.f6967q = false;
            h0 h0Var = this.f6962l;
            if (h0Var == null) {
                k.Z("adapter");
                throw null;
            }
            ArrayList<i> arrayList = h0Var.f13317y;
            HotseatViewModel hotseatViewModel = this.f6964n;
            if (hotseatViewModel == null) {
                k.Z("viewModel");
                throw null;
            }
            LogTagBuildersKt.debug(this, "notifyDataChanged " + arrayList + ", isTaskbarChild : " + hotseatViewModel.X);
            if (this.f6965o.isRunning()) {
                this.f6965o.cancel();
            }
            ArrayList<k0> arrayList2 = new ArrayList();
            for (View view : k9.a.B(this)) {
                Object tag = view.getTag();
                i iVar = tag instanceof i ? (i) tag : null;
                if (iVar != null) {
                    Iterator it = arrayList.iterator();
                    do {
                        if (!it.hasNext()) {
                            next2 = null;
                            break;
                        }
                        next2 = it.next();
                    } while (!(iVar.b().getId() == ((i) next2).b().getId()));
                    if (((i) next2) == null) {
                        arrayList2.add(new k0(view, iVar, -1, -1));
                    }
                }
            }
            ArrayList<k0> arrayList3 = new ArrayList();
            for (i iVar2 : arrayList) {
                if (m(iVar2) == null) {
                    h0 h0Var2 = this.f6962l;
                    if (h0Var2 == null) {
                        k.Z("adapter");
                        throw null;
                    }
                    View viewC = h0Var2.c(iVar2);
                    if (viewC != null) {
                        CellLayout.LayoutParams layoutParams = new CellLayout.LayoutParams(iVar2.c(), 0, 1, 1, null, null, false, 112, null);
                        layoutParams.setup(getCellWidth(), getCellHeight(), getCellX(), isRtl());
                        viewC.setLayoutParams(layoutParams);
                        arrayList3.add(new k0(viewC, iVar2, iVar2.c(), 0));
                    }
                }
            }
            if ((!arrayList2.isEmpty()) || (!arrayList3.isEmpty()) || arrayList.size() != getCellX()) {
                int size = arrayList.size();
                setCellX(size < 1 ? 1 : size);
                setCellY(1);
                setOccupied(new GridOccupancy(getCellX(), getCellY()));
                HotseatViewModel hotseatViewModel2 = this.f6964n;
                if (hotseatViewModel2 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                boolean zIsCoverState = hotseatViewModel2.X ? hotseatViewModel2.A.isCoverState(true) : hotseatViewModel2.P();
                HotseatViewModel hotseatViewModel3 = this.f6964n;
                if (hotseatViewModel3 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                if (hotseatViewModel3.D() && zIsCoverState) {
                    HotseatViewModel hotseatViewModel4 = this.f6964n;
                    if (hotseatViewModel4 == null) {
                        k.Z("viewModel");
                        throw null;
                    }
                    if (hotseatViewModel4.E() < size) {
                        HotseatViewModel hotseatViewModel5 = this.f6964n;
                        if (hotseatViewModel5 == null) {
                            k.Z("viewModel");
                            throw null;
                        }
                        setCellX(hotseatViewModel5.E());
                    }
                }
                CellLayout.calculateCellSize$default(this, 0, 0, 3, null);
            } else {
                getOccupied().clear();
            }
            l0 l0Var = new l0(0, 0);
            HotseatViewModel hotseatViewModel6 = this.f6964n;
            if (hotseatViewModel6 == null) {
                k.Z("viewModel");
                throw null;
            }
            int i6 = 2;
            if (!hotseatViewModel6.X) {
                l0Var = getContainerPadding();
                C();
                CellLayout.calculateCellSize$default(this, getLayoutParams().width, 0, 2, null);
            } else if (!arrayList3.isEmpty()) {
                HotseatViewModel hotseatViewModel7 = this.f6964n;
                if (hotseatViewModel7 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                if (hotseatViewModel7.Q() && k.d(((k0) arrayList3.get(0)).f13363b.b().getDrag().getValue(), Boolean.TRUE)) {
                    ((k0) arrayList3.get(0)).f13362a.setVisibility(4);
                }
            }
            l0 l0VarK = k(l0Var);
            ArrayList arrayList4 = new ArrayList();
            for (i iVar3 : arrayList) {
                View viewM = m(iVar3);
                if (viewM != null) {
                    if (k.d(iVar3.b().getDrag().getValue(), Boolean.TRUE)) {
                        ViewGroup.LayoutParams layoutParams2 = viewM.getLayoutParams();
                        k.k(layoutParams2, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
                        ((CellLayout.LayoutParams) layoutParams2).setCellX(iVar3.c());
                        ViewGroup.LayoutParams layoutParams3 = viewM.getLayoutParams();
                        k.k(layoutParams3, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
                        ((CellLayout.LayoutParams) layoutParams3).setCellY(0);
                        ViewGroup.LayoutParams layoutParams4 = viewM.getLayoutParams();
                        k.k(layoutParams4, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
                        ((CellLayout.LayoutParams) layoutParams4).setup(getCellWidth(), getCellHeight(), getCellX(), isRtl());
                    } else {
                        viewM.setVisibility(0);
                        if (z3) {
                            arrayList4.add(o(viewM, new Point(iVar3.c(), 0), l0VarK));
                        } else {
                            q(iVar3.c(), viewM, 0);
                            layoutChild(viewM);
                        }
                    }
                }
            }
            LogTagBuildersKt.debug(this, "removed : " + arrayList2);
            for (k0 k0Var : arrayList2) {
                Honey honeyJ = j(k0Var.f13363b.b().getId());
                if (honeyJ != null) {
                    HoneyPot honeyPot = this.f6963m;
                    if (honeyPot == null) {
                        k.Z("parentHoney");
                        throw null;
                    }
                    HoneyPot.removeHoney$default(honeyPot, honeyJ, false, 2, null);
                }
                removeView(k0Var.f13362a);
            }
            LogTagBuildersKt.debug(this, "Inserted : " + arrayList3);
            for (k0 k0Var2 : arrayList3) {
                CellLayout.addItem$default(this, k0Var2.f13362a, k0Var2.f13364c, k0Var2.f13365d, 0, 0, 24, null);
                HotseatViewModel hotseatViewModel8 = this.f6964n;
                if (hotseatViewModel8 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                if (hotseatViewModel8.X && hotseatViewModel8.S() && (k0Var2.f13363b instanceof g)) {
                    HotseatViewModel hotseatViewModel9 = this.f6964n;
                    if (hotseatViewModel9 == null) {
                        k.Z("viewModel");
                        throw null;
                    }
                    if (hotseatViewModel9.Q()) {
                        z9 = false;
                    } else {
                        z9 = true;
                    }
                } else {
                    z9 = false;
                }
                if (z9 && this.f6957e) {
                    AnimatorSet animatorSet = new AnimatorSet();
                    float f10 = -getHeight();
                    View view2 = k0Var2.f13362a;
                    ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(view2, (Property<View, Float>) View.ALPHA, 0.0f, 1.0f);
                    objectAnimatorOfFloat.setDuration(500L);
                    ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(view2, (Property<View, Float>) View.TRANSLATION_Y, f10, 0.0f);
                    objectAnimatorOfFloat2.setDuration(800L);
                    animatorSet.addListener(new r0(this, f10, view2));
                    animatorSet.addListener(new o0(this, i6));
                    animatorSet.playSequentially(objectAnimatorOfFloat, objectAnimatorOfFloat2);
                    animatorSet.start();
                }
            }
            for (View view3 : k9.a.B(this)) {
                Object tag2 = view3.getTag();
                i iVar4 = tag2 instanceof i ? (i) tag2 : null;
                if (iVar4 != null) {
                    Iterator it2 = arrayList.iterator();
                    do {
                        if (!it2.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it2.next();
                    } while (!(((i) next).b().getId() == iVar4.b().getId()));
                    i iVar5 = (i) next;
                    if (iVar5 != null) {
                        view3.setTag(iVar5);
                        h0 h0Var3 = this.f6962l;
                        if (h0Var3 == null) {
                            k.Z("adapter");
                            throw null;
                        }
                        h0Var3.a(view3, iVar5);
                    } else {
                        continue;
                    }
                }
            }
            if (arrayList4.isEmpty()) {
                u(false);
            } else {
                this.f6965o.getChildAnimations().clear();
                AnimatorSet animatorSet2 = new AnimatorSet();
                this.f6965o = animatorSet2;
                animatorSet2.playTogether(arrayList4);
                animatorSet2.addListener(new o0(this, 0));
                animatorSet2.start();
            }
            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new n0(this, null), 3, null);
        }
    }

    public final void setAdapter(h0 h0Var) {
        k.m(h0Var, "adapter");
        this.f6962l = h0Var;
    }

    public final void setDragAnnouncer(DragAnnouncer dragAnnouncer) {
        this.f6970t = dragAnnouncer;
    }

    public final void setDropAnimationRunning(boolean z2) {
        this.f6960j = z2;
    }

    @Override // android.view.View
    public void setEnabled(boolean z2) {
        super.setEnabled(z2);
        Iterator it = k9.a.B(this).iterator();
        while (it.hasNext()) {
            ((View) it.next()).setEnabled(z2);
        }
    }

    public final void setFolderStyle(FolderStyle folderStyle) {
        this.f6959i = folderStyle;
    }

    public final void setParentHoney(HoneyPot honeyPot) {
        k.m(honeyPot, "parentHoney");
        this.f6963m = honeyPot;
    }

    public final void setTaskbarController(TaskbarController taskbarController) {
        k.m(taskbarController, "controller");
        this.f6961k = taskbarController;
    }

    public final void setUpShortcutFolderDropRunnable(um.e eVar) {
        k.m(eVar, "runnable");
        HotseatViewModel hotseatViewModel = this.f6964n;
        if (hotseatViewModel != null) {
            hotseatViewModel.f7007r0 = eVar;
        } else {
            k.Z("viewModel");
            throw null;
        }
    }

    public final void setViewCreated(boolean z2) {
        this.f6957e = z2;
    }

    public final void setViewModel(HotseatViewModel hotseatViewModel) {
        k.m(hotseatViewModel, "viewModel");
        this.f6964n = hotseatViewModel;
    }

    public final void t(ArrayList arrayList, boolean z2) {
        boolean z3;
        Object next;
        IconItem iconItemB;
        k.m(arrayList, "dragItems");
        HotseatViewModel hotseatViewModel = this.f6964n;
        if (hotseatViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        ArrayList arrayList2 = hotseatViewModel.P;
        ArrayList arrayList3 = new ArrayList();
        Iterator it = arrayList2.iterator();
        while (true) {
            z3 = false;
            if (!it.hasNext()) {
                break;
            }
            Object next2 = it.next();
            Boolean value = ((i) next2).b().getDrag().getValue();
            if (value != null ? value.booleanValue() : false) {
                arrayList3.add(next2);
            }
        }
        Iterator it2 = arrayList3.iterator();
        while (it2.hasNext()) {
            ((i) it2.next()).b().getDrag().setValue(Boolean.FALSE);
        }
        Iterator it3 = arrayList.iterator();
        while (it3.hasNext()) {
            BaseItem baseItem = (BaseItem) it3.next();
            ArrayList arrayList4 = new ArrayList();
            for (Object obj : arrayList2) {
                if (((i) obj).b().getId() != -1) {
                    arrayList4.add(obj);
                }
            }
            Iterator it4 = arrayList4.iterator();
            do {
                if (!it4.hasNext()) {
                    next = null;
                    break;
                }
                next = it4.next();
            } while (!(((i) next).b().getId() == baseItem.getId()));
            i iVar = (i) next;
            MutableLiveData<Boolean> drag = (iVar == null || (iconItemB = iVar.b()) == null) ? null : iconItemB.getDrag();
            if (drag != null) {
                drag.setValue(Boolean.valueOf(z2));
            }
        }
        if (z2 && !arrayList.isEmpty()) {
            Iterator it5 = arrayList.iterator();
            while (it5.hasNext()) {
                if (((BaseItem) it5.next()) instanceof FolderItem) {
                    z3 = true;
                    break;
                }
            }
        }
        hotseatViewModel.f7001o0 = z3;
    }

    public final void u(boolean z2) {
        HotseatViewModel hotseatViewModel = this.f6964n;
        if (hotseatViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel), null, null, new s0(hotseatViewModel, null), 3, null);
        z();
        if ((getDragging() || this.f6960j) ? false : true) {
            y(z2);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r11v2, types: [android.view.View] */
    /* JADX WARN: Type inference failed for: r13v23 */
    /* JADX WARN: Type inference failed for: r13v4 */
    /* JADX WARN: Type inference failed for: r13v5 */
    /* JADX WARN: Type inference failed for: r17v0, types: [android.view.ViewGroup, com.honeyspace.common.log.LogTag, com.honeyspace.ui.common.CellLayout, com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout] */
    public final void v(int i6) {
        MutableLiveData<Boolean> drag;
        DragAnnouncer dragAnnouncer;
        l0 containerPadding = getContainerPadding();
        if (!f()) {
            int childCount = getChildCount();
            HotseatViewModel hotseatViewModel = this.f6964n;
            if (hotseatViewModel == null) {
                k.Z("viewModel");
                throw null;
            }
            if (childCount < hotseatViewModel.L()) {
                p(i6);
            }
        }
        Point emptyCellPosition = getEmptyCellPosition();
        if (emptyCellPosition.x < 0 || emptyCellPosition.y < 0) {
            LogTagBuildersKt.info((LogTag) this, "There is no empty space. Illegal access");
            return;
        }
        LogTagBuildersKt.info((LogTag) this, "realtimeReorderAnimStart() position = " + i6 + ", emptyCell = " + emptyCellPosition);
        int i10 = 1;
        int i11 = 0;
        if (getAccessibilityUtils().isScreenReaderEnabled() && (dragAnnouncer = this.f6970t) != null) {
            dragAnnouncer.announce(0, true);
        }
        ArrayList arrayList = new ArrayList();
        nm.l.y0(arrayList, k9.a.B(this));
        HotseatViewModel hotseatViewModel2 = this.f6964n;
        if (hotseatViewModel2 == null) {
            k.Z("viewModel");
            throw null;
        }
        if (hotseatViewModel2.D()) {
            HotseatViewModel hotseatViewModel3 = this.f6964n;
            if (hotseatViewModel3 == null) {
                k.Z("viewModel");
                throw null;
            }
            setOccupied(new GridOccupancy(hotseatViewModel3.L(), getCellY()));
        } else {
            setOccupied(new GridOccupancy(getCellX(), getCellY()));
        }
        if (this.f6965o.isRunning()) {
            this.f6965o.cancel();
        }
        ArrayList arrayList2 = new ArrayList();
        int i12 = i();
        int i13 = 0;
        for (Object obj : arrayList) {
            int i14 = i13 + 1;
            if (i13 < 0) {
                uh.a.k0();
                throw null;
            }
            ?? r11 = (View) obj;
            ViewGroup.LayoutParams layoutParams = r11.getLayoutParams();
            CellLayout.LayoutParams layoutParams2 = layoutParams instanceof CellLayout.LayoutParams ? (CellLayout.LayoutParams) layoutParams : null;
            if (layoutParams2 != null) {
                IconItem iconItem = r11 instanceof IconItem ? (IconItem) r11 : null;
                if (((iconItem == null || (drag = iconItem.getDrag()) == null) ? i11 : k.d(drag.getValue(), Boolean.FALSE)) != 0) {
                    r11.setVisibility(i11);
                }
                if (!nm.m.D0(new an.a(emptyCellPosition.x, i6, -1), Integer.valueOf(layoutParams2.getCellX())) || layoutParams2.getCellX() + 1 >= getCellX() || layoutParams2.getCellX() == i12) {
                    int i15 = emptyCellPosition.x;
                    int cellX = layoutParams2.getCellX();
                    if (!(i15 <= cellX && cellX <= i6) || layoutParams2.getCellX() - 1 < 0 || layoutParams2.getCellX() == i12) {
                        arrayList2.add(o(r11, new Point(layoutParams2.getCellX(), layoutParams2.getCellY()), k(containerPadding)));
                    } else {
                        arrayList2.add(o(r11, new Point(layoutParams2.getCellX() - (layoutParams2.getCellX() - 1 != i12 ? 1 : 2), layoutParams2.getCellY()), k(containerPadding)));
                    }
                } else {
                    arrayList2.add(o(r11, new Point(layoutParams2.getCellX() + (layoutParams2.getCellX() + 1 != i12 ? 1 : 2), layoutParams2.getCellY()), k(containerPadding)));
                }
            }
            i13 = i14;
            i11 = 0;
        }
        this.f6965o.getChildAnimations().clear();
        AnimatorSet animatorSet = new AnimatorSet();
        this.f6965o = animatorSet;
        animatorSet.playTogether(arrayList2);
        animatorSet.addListener(new o0(this, i10));
        animatorSet.start();
    }

    public final void x(View view) {
        Object next;
        k.m(view, "view");
        HoneyPot honeyPot = this.f6963m;
        if (honeyPot == null) {
            k.Z("parentHoney");
            throw null;
        }
        Iterator<T> it = honeyPot.getHoneys().iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!k.d(((Honey) next).getView(), view));
        Honey honey = (Honey) next;
        if (honey != null) {
            HoneyPot honeyPot2 = this.f6963m;
            if (honeyPot2 != null) {
                HoneyPot.removeHoney$default(honeyPot2, honey, false, 2, null);
            } else {
                k.Z("parentHoney");
                throw null;
            }
        }
    }

    public final void y(boolean z2) {
        AnimatorSet animatorSet;
        HotseatViewModel hotseatViewModel = this.f6964n;
        if (hotseatViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        if (hotseatViewModel.X) {
            return;
        }
        Iterator it = cn.m.E0(cn.m.z0(cn.m.E0(k9.a.B(this), fa.d.C), fa.d.B), fa.d.D).iterator();
        do {
            int i6 = 1;
            if (!it.hasNext()) {
                AnimatorSet animatorSet2 = this.f6966p;
                if ((animatorSet2 != null && animatorSet2.isRunning()) && (animatorSet = this.f6966p) != null) {
                    animatorSet.cancel();
                }
                HotseatViewModel hotseatViewModel2 = this.f6964n;
                if (hotseatViewModel2 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                m mVar = (m) hotseatViewModel2.K().getValue();
                if (mVar != null) {
                    z zVar = new z();
                    zVar.f16619e = mVar.a(new Point(getCellX(), getCellY()));
                    IconView iconView = (IconView) cn.m.D0(cn.m.z0(k9.a.B(this), fa.d.F));
                    if (iconView != null) {
                        zVar.f16619e = iconView.getAdjustedIconStyle((IconStyle) zVar.f16619e);
                    }
                    IconStyle iconStyle = (IconStyle) zVar.f16619e;
                    IconStyle iconStyleCopy = iconStyle.copy((32766 & 1) != 0 ? iconStyle.iconSize : (int) (iconStyle.getIconSize() * this.f6972v), (32766 & 2) != 0 ? iconStyle.hideLabel : false, (32766 & 4) != 0 ? iconStyle.orientation : 0, (32766 & 8) != 0 ? iconStyle.maxLine : 0, (32766 & 16) != 0 ? iconStyle.textColor : 0, (32766 & 32) != 0 ? iconStyle.drawablePadding : 0, (32766 & 64) != 0 ? iconStyle.textSize : 0.0f, (32766 & 128) != 0 ? iconStyle.hideBadge : false, (32766 & 256) != 0 ? iconStyle.shadowRadius : 0.0f, (32766 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? iconStyle.shadowDx : 0.0f, (32766 & 1024) != 0 ? iconStyle.shadowDy : 0.0f, (32766 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? iconStyle.shadowColor : 0, (32766 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? iconStyle.iconPadding : null, (32766 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? iconStyle.adjustIconSize : false, (32766 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? iconStyle.applyThemeLabel : false);
                    zVar.f16619e = iconStyleCopy;
                    int iconSize = iconStyleCopy.getIconSize();
                    LogTagBuildersKt.info(this, "scaleIconSize() change icon size to " + iconSize + ", animate=" + z2);
                    q0 q0Var = new q0(mVar, zVar, this, iconSize);
                    if (!z2) {
                        q0Var.mo181invoke();
                        return;
                    }
                    this.f6966p = new AnimatorSet();
                    f fVar = new f(cn.m.z0(k9.a.B(this), fa.d.G));
                    while (fVar.hasNext()) {
                        IconView iconView2 = (IconView) fVar.next();
                        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(1.0f, iconSize / iconView2.iconSize());
                        if (iconView2.getIconStyle().getOrientation() == 1) {
                            iconView2.setPivotX(0.0f);
                        }
                        valueAnimatorOfFloat.addUpdateListener(new c(iconView2, i6));
                        AnimatorSet animatorSet3 = this.f6966p;
                        if (animatorSet3 != null) {
                            animatorSet3.playTogether(valueAnimatorOfFloat);
                        }
                    }
                    v vVar = new v();
                    AnimatorSet animatorSet4 = this.f6966p;
                    if (animatorSet4 != null) {
                        animatorSet4.addListener(new j(5, vVar, this));
                    }
                    AnimatorSet animatorSet5 = this.f6966p;
                    if (animatorSet5 != null) {
                        animatorSet5.addListener(new h(vVar, q0Var, 4, this));
                    }
                    AnimatorSet animatorSet6 = this.f6966p;
                    if (animatorSet6 != null) {
                        animatorSet6.start();
                        return;
                    }
                    return;
                }
                return;
            }
        } while (((FolderItem) it.next()).getChildren().size() > 1);
        LogTagBuildersKt.info(this, "scaleIconSize() skip scale animation because folder is removing");
    }

    public final void z() {
        HotseatViewModel hotseatViewModel = this.f6964n;
        if (hotseatViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        if (hotseatViewModel.D()) {
            HotseatViewModel hotseatViewModel2 = this.f6964n;
            if (hotseatViewModel2 == null) {
                k.Z("viewModel");
                throw null;
            }
            if (hotseatViewModel2.P()) {
                HotseatViewModel hotseatViewModel3 = this.f6964n;
                if (hotseatViewModel3 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                if (hotseatViewModel3.X) {
                    return;
                }
                for (View view : k9.a.B(this)) {
                    ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
                    k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
                    int cellX = ((CellLayout.LayoutParams) layoutParams).getCellX();
                    HotseatViewModel hotseatViewModel4 = this.f6964n;
                    if (hotseatViewModel4 == null) {
                        k.Z("viewModel");
                        throw null;
                    }
                    if (hotseatViewModel4.E() <= cellX) {
                        view.setVisibility(4);
                    }
                }
            }
        }
    }
}
