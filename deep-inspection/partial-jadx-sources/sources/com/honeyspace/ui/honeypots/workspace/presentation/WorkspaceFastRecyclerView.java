package com.honeyspace.ui.honeypots.workspace.presentation;

import an.b;
import an.c;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.appwidget.AppWidgetProviderInfo;
import android.content.Context;
import android.graphics.Point;
import android.graphics.PointF;
import android.graphics.Rect;
import android.support.v4.media.e;
import android.util.AttributeSet;
import android.view.DragEvent;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import androidx.recyclerview.widget.t2;
import cn.f;
import cn.m;
import cn.n;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.FolderMode;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.source.entity.PendingItem;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.AnnounceResources;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.PortraitPagedViewHandler;
import com.honeyspace.ui.common.PortraitPagedViewHandlerWithInset;
import com.honeyspace.ui.common.Scrollable;
import com.honeyspace.ui.common.d;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import com.honeyspace.ui.common.pagereorder.PageReorder;
import com.honeyspace.ui.common.util.FastRecyclerViewAnimUtil;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostView;
import com.honeyspace.ui.common.widget.HoneyAppWidgetProviderInfo;
import com.honeyspace.ui.common.widget.ScrollableTouchCatchableView;
import com.honeyspace.ui.common.widget.SpannableView;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import com.sec.android.app.launcher.R;
import gi.k;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.NoSuchElementException;
import javax.inject.Inject;
import jc.c0;
import jf.q;
import k9.a;
import kf.l;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Dispatchers;
import lf.h0;
import lf.r;
import lf.s;
import mm.j;
import of.a1;
import of.b1;
import of.c1;
import of.d1;
import of.e1;
import of.f1;
import of.g1;
import of.i1;
import of.j1;
import of.k1;
import of.l1;
import of.n1;
import of.n2;
import of.p1;
import of.q1;
import of.r1;
import of.t0;

/* JADX INFO: loaded from: classes2.dex */
public final class WorkspaceFastRecyclerView extends FastRecyclerView implements View.OnDragListener, ScrollableTouchCatchableView {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final /* synthetic */ int f7525r = 0;

    @Inject
    public AccessibilityUtils accessibilityUtils;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f7526e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f7527h;

    @Inject
    public HoneyScreenManager honeyScreenManager;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final f1 f7528i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final e1 f7529j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public WorkspaceViewModel f7530k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f7531l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final j f7532m;

    @Inject
    public MinusOnePageUtils minusOnePageUtils;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final j f7533n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f7534o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ArrayList f7535p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final String f7536q;

    @Inject
    public WidgetSizeUtil widgetSizeUtil;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public WorkspaceFastRecyclerView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f7526e = "WorkspaceFastRecyclerView";
        this.f7527h = getTag();
        this.f7528i = f1.f19045o;
        this.f7529j = new e1(3, this);
        this.f7532m = k.G(new j1(1, this));
        this.f7533n = k.G(new j1(0, this));
        this.f7534o = true;
        this.f7535p = new ArrayList();
        this.f7536q = "home_sync_on_guide";
    }

    public static ValueAnimator g() {
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setInterpolator(FastRecyclerViewAnimUtil.INSTANCE.getSINE_IN_OUT_60());
        valueAnimatorOfFloat.setDuration(267L);
        return valueAnimatorOfFloat;
    }

    private final int getCellLayoutCount() {
        return m.w0(m.z0(a.B(this), new e1(1, this)));
    }

    private final HoneyState getChangedState() {
        return getViewModel().N();
    }

    private final HoneyState getCurrentState() {
        return getViewModel().N1;
    }

    private final PageReorder getPageReorder() {
        return (PageReorder) this.f7533n.getValue();
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final int getPageSpacingInWorkspace() {
        return ((Number) getViewModel().f7626w0.getValue()).intValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final WorkspaceFastRecyclerViewModel getWorkspaceFRVModel() {
        return (WorkspaceFastRecyclerViewModel) this.f7532m.getValue();
    }

    public static boolean l(View view) {
        WorkspaceCellLayoutContainer workspaceCellLayoutContainer = view instanceof WorkspaceCellLayoutContainer ? (WorkspaceCellLayoutContainer) view : null;
        return (workspaceCellLayoutContainer != null ? workspaceCellLayoutContainer.getCellType() : null) == of.a.CELL_LAYOUT;
    }

    private final void setCellLayoutBackgroundAlpha(float f10) {
        int pageCount = getPageCount();
        for (int i6 = 0; i6 < pageCount; i6++) {
            n1 viewHolder = getViewHolder(i6);
            if (viewHolder != null && (viewHolder instanceof r1)) {
                WorkspaceCellLayout workspaceCellLayout = ((r1) viewHolder).f19245h.f16511h;
                if (getCurrentPage() != i6) {
                    workspaceCellLayout.l();
                }
                k.l(workspaceCellLayout, "setCellLayoutBackgroundAlpha$lambda$50$lambda$49");
                CellLayout.setBackgroundAlpha$default(workspaceCellLayout, isVisibleScreen(i6) ? 0.0f : f10, false, 2, null);
            }
        }
    }

    private final void setUpWidgetsForWallpaperPreviewInTargetPage(int i6) {
        View childAt = getChildAt(i6);
        WorkspaceCellLayoutContainer workspaceCellLayoutContainer = childAt instanceof WorkspaceCellLayoutContainer ? (WorkspaceCellLayoutContainer) childAt : null;
        if (workspaceCellLayoutContainer != null) {
            f fVar = new f(m.z0(a.B(workspaceCellLayoutContainer), f1.f19047q));
            while (fVar.hasNext()) {
                WorkspaceCellLayout workspaceCellLayout = (WorkspaceCellLayout) fVar.next();
                workspaceCellLayout.getClass();
                f fVar2 = new f(m.z0(a.B(workspaceCellLayout), c0.G));
                while (fVar2.hasNext()) {
                    SpannableView spannableView = (SpannableView) fVar2.next();
                    if (spannableView instanceof HoneyAppWidgetHostView) {
                        ((HoneyAppWidgetHostView) spannableView).setUpForWallpaperPreview();
                    } else {
                        spannableView.setUpChildrenWidgetsForWallpaperPreview();
                    }
                }
            }
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void addEmptyViewHolder(int i6) {
        LogTagBuildersKt.info(this, "addEmptyViewHolder, addRank? " + i6);
        WorkspaceCellLayoutContainer workspaceCellLayoutContainerH = h(of.a.PLUS_PAGE);
        if (workspaceCellLayoutContainerH == null) {
            bindEmptyViewHolder(i6);
            WorkspaceFastRecyclerViewModel workspaceFRVModel = getWorkspaceFRVModel();
            pf.k kVar = workspaceFRVModel.saLoggingHelper;
            if (kVar != null) {
                pf.k.e(kVar, SALogging.Constants.Screen.HOME_PAGE_EDIT, SALogging.Constants.Event.EDIT_ADD_PAGE, ((Number) workspaceFRVModel.f7552u.getValue()).intValue(), null, null, 24);
                return;
            } else {
                k.Z("saLoggingHelper");
                throw null;
            }
        }
        final int iIndexOfChild = indexOfChild(workspaceCellLayoutContainerH);
        float left = workspaceCellLayoutContainerH.getLeft() - getChildAt(iIndexOfChild - 1).getLeft();
        float translationX = workspaceCellLayoutContainerH.getTranslationX();
        final float alpha = workspaceCellLayoutContainerH.getAlpha();
        final float scale = ViewExtensionKt.getScale(workspaceCellLayoutContainerH);
        AnimatorSet animatorSet = new AnimatorSet();
        ValueAnimator valueAnimatorG = g();
        valueAnimatorG.addUpdateListener(new com.honeyspace.ui.common.pagereorder.a(workspaceCellLayoutContainerH, translationX, left, valueAnimatorG));
        valueAnimatorG.addListener(new c1(workspaceCellLayoutContainerH, translationX, left));
        final ValueAnimator valueAnimatorG2 = g();
        valueAnimatorG2.setStartDelay(133L);
        valueAnimatorG2.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: of.y0
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                int i10 = WorkspaceFastRecyclerView.f7525r;
                WorkspaceFastRecyclerView workspaceFastRecyclerView = this.f19385e;
                gi.k.m(workspaceFastRecyclerView, "this$0");
                gi.k.m(valueAnimator, "it");
                View childAt = workspaceFastRecyclerView.getChildAt(iIndexOfChild);
                if (childAt != null) {
                    ValueAnimator valueAnimator2 = valueAnimatorG2;
                    childAt.setAlpha(valueAnimator2.getAnimatedFraction() * alpha);
                    float f10 = scale;
                    ViewExtensionKt.setScale(childAt, (valueAnimator2.getAnimatedFraction() * f10 * 0.19999999f) + (0.8f * f10));
                }
            }
        });
        valueAnimatorG2.addListener(new d1(this, i6, iIndexOfChild, scale));
        animatorSet.playTogether(valueAnimatorG, valueAnimatorG2);
        animatorSet.addListener(new b1(this, i6, iIndexOfChild));
        animatorSet.addListener(new a1(i6, this));
        animatorSet.start();
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void announcePageInfo(boolean z2, boolean z3) {
        MinusOneEditPage minusOneEditPage;
        int iIntValue = ((Number) getWorkspaceFRVModel().f7551t.getValue()).intValue() + 1;
        int iIntValue2 = ((Number) getWorkspaceFRVModel().f7552u.getValue()).intValue();
        if (iIntValue <= 0) {
            WorkspaceCellLayoutContainer workspaceCellLayoutContainerH = h(of.a.MINUS_ONE_EDIT_PAGE);
            announceForAccessibility((workspaceCellLayoutContainerH == null || (minusOneEditPage = (MinusOneEditPage) m.C0(m.z0(a.H(workspaceCellLayoutContainerH), f1.f19038h))) == null) ? null : minusOneEditPage.getContentDescription());
        } else {
            Context context = getContext();
            k.l(context, "context");
            announceForAccessibility(new AnnounceResources(context).getPageInfo(iIntValue, iIntValue2, z2 ? 0 : -1, z3 ? getWorkspaceFRVModel().getDefaultRank().getValue().intValue() : -1));
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x000f  */
    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void checkPlusCelllayoutHolderAndSendEvent(int i6) {
        boolean z2;
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = getAdapter();
        if (adapter != null) {
            z2 = adapter.isPlusCelllayoutHolderView(i6);
        }
        if (z2) {
            AccessibilityEvent accessibilityEvent = new AccessibilityEvent(AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON);
            accessibilityEvent.getText().add(0, getContext().getResources().getString(R.string.add_page));
            WorkspaceCellLayoutContainer workspaceCellLayoutContainerH = h(of.a.PLUS_PAGE);
            if (workspaceCellLayoutContainerH != null) {
                workspaceCellLayoutContainerH.sendAccessibilityEventUnchecked(accessibilityEvent);
            }
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final PortraitPagedViewHandler createPortraitPagedViewHandler() {
        return new PortraitPagedViewHandlerWithInset();
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void createSyncOnGuide() {
        super.createSyncOnGuide();
        if (k.d(getChangedState(), HomeScreen.Normal.INSTANCE)) {
            changeSyncOnGuideVisibility(0);
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final t2 createViewHolder(int i6, boolean z2) {
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = getAdapter();
        int i10 = 0;
        t2 t2VarCreateViewHolder = adapter != null ? adapter.createViewHolder(this, 0) : null;
        k.k(t2VarCreateViewHolder, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerViewAdapter.WorkspaceCellLayoutHolder");
        r1 r1Var = (r1) t2VarCreateViewHolder;
        if (getAccessibilityUtils().isAccessibilityEnabled() && this.f7530k != null && k.d(getViewModel().N(), HomeScreen.Edit.INSTANCE)) {
            r1Var.f19186e.setImportantForAccessibility(1);
        }
        int iS = ((q) getWorkspaceFRVModel().f7539h).s(i6, this.f7530k != null && getViewModel().X1);
        StringBuilder sbS = e.s("createViewHolder, rank = ", i6, ", pageId = ", iS, ", needToUpdate? ");
        sbS.append(z2);
        LogTagBuildersKt.info(this, sbS.toString());
        Integer numValueOf = Integer.valueOf(iS);
        kf.k kVar = r1Var.f19245h;
        ((l) kVar).f16516m = numValueOf;
        if (z2) {
            View root = kVar.getRoot();
            if (k.d(getChangedState(), HomeScreen.Edit.INSTANCE) && getMinusOnePageUtils().supportMinusOnePage()) {
                i10 = 1;
            }
            super.addView(root, i10 + i6);
        } else {
            addView(kVar.getRoot());
        }
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter2 = getAdapter();
        if (adapter2 != null) {
            adapter2.addPage(r1Var, i6);
        }
        return r1Var;
    }

    public final void d(int i6) {
        View childAt = getChildAt(i6);
        if (childAt instanceof WorkspaceCellLayoutContainer) {
            WorkspaceCellLayoutContainer workspaceCellLayoutContainer = (WorkspaceCellLayoutContainer) childAt;
            int i10 = 0;
            c cVarX0 = k9.c.X0(0, workspaceCellLayoutContainer.getChildCount());
            ArrayList arrayList = new ArrayList(n.u0(cVarX0, 10));
            b it = cVarX0.iterator();
            while (it.f538i) {
                arrayList.add(workspaceCellLayoutContainer.getChildAt(it.a()));
            }
            ArrayList arrayList2 = new ArrayList();
            for (Object obj : arrayList) {
                if (obj instanceof WorkspaceCellLayout) {
                    arrayList2.add(obj);
                }
            }
            Iterator it2 = arrayList2.iterator();
            while (it2.hasNext()) {
                f fVar = new f(m.z0(a.B((WorkspaceCellLayout) it2.next()), new e1(i10, this)));
                while (fVar.hasNext()) {
                    View view = (View) fVar.next();
                    Rect rect = new Rect();
                    view.getGlobalVisibleRect(rect);
                    this.f7535p.add(rect);
                }
            }
        }
    }

    public final boolean e(int i6, PointF pointF) {
        int i10;
        n1 viewHolder = getViewHolder(i6);
        if (viewHolder == null || !(viewHolder instanceof r1)) {
            return true;
        }
        WorkspaceCellLayout workspaceCellLayout = ((r1) viewHolder).f19245h.f16511h;
        int[] iArr = new int[2];
        workspaceCellLayout.getLocationOnScreen(iArr);
        Point point = new Point(((int) pointF.x) - iArr[0], ((int) pointF.y) - iArr[1]);
        int width = workspaceCellLayout.getWidth();
        int i11 = point.x;
        if ((i11 >= 0 && i11 <= width) && (i10 = point.y) >= 0) {
            Point pointFindCellCoordinate = workspaceCellLayout.findCellCoordinate(i11, i10);
            return workspaceCellLayout.getChildAt(pointFindCellCoordinate.x, pointFindCellCoordinate.y) == null;
        }
        if (!isCoverSyncedDisplay() || point.x <= workspaceCellLayout.getWidth()) {
            return true;
        }
        return e(i6 + 1, new PointF(point));
    }

    public final boolean f(of.a aVar) {
        boolean z2;
        f fVar = new f(m.z0(a.B(this), f1.f19041k));
        do {
            z2 = false;
            if (!fVar.hasNext()) {
                return false;
            }
            if (((WorkspaceCellLayoutContainer) fVar.next()).getCellType() == aVar) {
                z2 = true;
            }
        } while (!z2);
        return true;
    }

    public final AccessibilityUtils getAccessibilityUtils() {
        AccessibilityUtils accessibilityUtils = this.accessibilityUtils;
        if (accessibilityUtils != null) {
            return accessibilityUtils;
        }
        k.Z("accessibilityUtils");
        throw null;
    }

    public final HashMap<Integer, HoneyAppWidgetProviderInfo> getAllWidgetInfo() {
        HashMap<Integer, HoneyAppWidgetProviderInfo> map = new HashMap<>();
        int cellLayoutCount = getCellLayoutCount();
        for (int i6 = 0; i6 < cellLayoutCount; i6++) {
            View childAt = getChildAt(i6);
            WorkspaceCellLayoutContainer workspaceCellLayoutContainer = childAt instanceof WorkspaceCellLayoutContainer ? (WorkspaceCellLayoutContainer) childAt : null;
            if (workspaceCellLayoutContainer != null) {
                f fVar = new f(m.z0(a.B(workspaceCellLayoutContainer), f1.f19042l));
                while (fVar.hasNext()) {
                    f fVar2 = new f(m.z0(a.B((WorkspaceCellLayout) fVar.next()), f1.f19043m));
                    while (fVar2.hasNext()) {
                        HoneyAppWidgetHostView honeyAppWidgetHostView = (HoneyAppWidgetHostView) fVar2.next();
                        AppWidgetProviderInfo appWidgetInfo = honeyAppWidgetHostView.getAppWidgetInfo();
                        HoneyAppWidgetProviderInfo honeyAppWidgetProviderInfo = appWidgetInfo instanceof HoneyAppWidgetProviderInfo ? (HoneyAppWidgetProviderInfo) appWidgetInfo : null;
                        if (honeyAppWidgetProviderInfo != null) {
                            map.put(Integer.valueOf(honeyAppWidgetHostView.getAppWidgetId()), honeyAppWidgetProviderInfo);
                        }
                    }
                }
            }
        }
        return map;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public boolean getAllowExtraTranslationX() {
        return false;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public int getAvailableHeightForSyncOnGuide() {
        r rVar;
        s sVar = getViewModel().X;
        if (sVar == null || (rVar = sVar.f17049m) == null) {
            return 0;
        }
        return ((Number) rVar.f17021k.getValue()).intValue();
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public int getAvailableWidthForSyncOnGuide() {
        r rVar;
        s sVar = getViewModel().X;
        if (sVar == null || (rVar = sVar.f17049m) == null) {
            return 0;
        }
        return rVar.Q();
    }

    @Override // com.honeyspace.ui.common.widget.ScrollableTouchCatchableView
    public HoneyState getChangedHoneyState() {
        return getChangedState();
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final CellLayout getCurrentCellLayout(int i6) {
        n1 viewHolder = getViewHolder(i6);
        if (viewHolder != null) {
            return ((r1) viewHolder).f19245h.f16511h;
        }
        return null;
    }

    public final boolean getEnableLoopPage() {
        return this.f7531l;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public String getFrViewTag() {
        return this.f7527h;
    }

    public final HoneyScreenManager getHoneyScreenManager() {
        HoneyScreenManager honeyScreenManager = this.honeyScreenManager;
        if (honeyScreenManager != null) {
            return honeyScreenManager;
        }
        k.Z("honeyScreenManager");
        throw null;
    }

    public final MinusOnePageUtils getMinusOnePageUtils() {
        MinusOnePageUtils minusOnePageUtils = this.minusOnePageUtils;
        if (minusOnePageUtils != null) {
            return minusOnePageUtils;
        }
        k.Z("minusOnePageUtils");
        throw null;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public int getPageSpacingForSyncOnGuide() {
        return getPageSpacingInWorkspace();
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public boolean getSupportLoopPage() {
        return this.f7531l && this.f7530k != null && k.d(getViewModel().N(), HomeScreen.Normal.INSTANCE) && !getViewModel().L1;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public String getSyncOnGuideCountKey() {
        return this.f7536q;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView, android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f7526e;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public int getTopMarginForSyncOnGuide() {
        return getPaddingTop();
    }

    public final WorkspaceViewModel getViewModel() {
        WorkspaceViewModel workspaceViewModel = this.f7530k;
        if (workspaceViewModel != null) {
            return workspaceViewModel;
        }
        k.Z("viewModel");
        throw null;
    }

    public final WidgetSizeUtil getWidgetSizeUtil() {
        WidgetSizeUtil widgetSizeUtil = this.widgetSizeUtil;
        if (widgetSizeUtil != null) {
            return widgetSizeUtil;
        }
        k.Z("widgetSizeUtil");
        throw null;
    }

    public final WorkspaceCellLayoutContainer h(of.a aVar) {
        Object next;
        f fVar = new f(m.z0(a.B(this), f1.f19044n));
        while (fVar.hasNext()) {
            next = fVar.next();
            if (((WorkspaceCellLayoutContainer) next).getCellType() == aVar) {
                return (WorkspaceCellLayoutContainer) next;
            }
        }
        next = null;
        return (WorkspaceCellLayoutContainer) next;
    }

    public final View i(int i6) {
        return (View) m.y0(m.z0(a.B(this), new e1(2, this)), i6);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void insertNavigatePageEventLog(boolean z2) {
        SALogging saLogging = getSaLogging();
        Context context = getContext();
        k.l(context, "context");
        SALogging.insertEventLog$default(saLogging, context, SALogging.Constants.Screen.HOME_PAGE, SALogging.Constants.Event.NAVIGATE_PAGE, z2 ? 1L : 0L, null, null, 48, null);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final boolean isCandidatePage(int i6) {
        return n(i6) % getVisibleCount() == 0;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final boolean isScrollCandidatePage(int i6) {
        return i6 == 0 || n(i6) == getCellLayoutCount() - getVisibleCount() || super.isScrollCandidatePage(i6);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final um.c isValidCellLayoutRank() {
        return this.f7529j;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final um.c isValidToDrawChild() {
        return this.f7528i;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    /* JADX INFO: renamed from: j, reason: merged with bridge method [inline-methods] */
    public final n1 getViewHolder(int i6) {
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = getAdapter();
        t2 viewHolder = adapter != null ? adapter.getViewHolder(i6) : null;
        if (viewHolder instanceof n1) {
            return (n1) viewHolder;
        }
        return null;
    }

    public final void k() {
        if (k.d(getChangedState(), HomeScreen.Normal.INSTANCE)) {
            int iIntValue = getWorkspaceFRVModel().getDefaultRank().getValue().intValue();
            Integer numValueOf = Integer.valueOf(iIntValue);
            if (!isCandidatePage(numValueOf.intValue())) {
                numValueOf = null;
            }
            int iMax = Math.max(0, numValueOf != null ? numValueOf.intValue() : iIntValue - 1);
            if (getNextPage() != iMax) {
                snapToPage(iMax);
            }
        }
    }

    public final boolean m(DragEvent dragEvent, int[] iArr) {
        int currentPage;
        t2 viewHolder;
        Integer numValueOf = dragEvent != null ? Integer.valueOf(dragEvent.getAction()) : null;
        if ((((numValueOf != null && numValueOf.intValue() == 2) || (numValueOf != null && numValueOf.intValue() == 3)) || (numValueOf != null && numValueOf.intValue() == 5)) || (numValueOf != null && numValueOf.intValue() == 6)) {
            if (!getSupportCoverSyncPage() || dragEvent.getX() <= getWidth() / 2) {
                currentPage = getCurrentPage();
            } else {
                currentPage = getCurrentPage() + 1;
                int pageCount = getPageCount() - 1;
                if (currentPage > pageCount) {
                    currentPage = pageCount;
                }
            }
            FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = getAdapter();
            if (adapter != null && (viewHolder = adapter.getViewHolder(currentPage)) != null) {
                return ((r1) viewHolder).f19245h.f16511h.z(dragEvent, iArr);
            }
        }
        return false;
    }

    @Override // android.view.ViewGroup
    public final void measureChild(View view, int i6, int i10) {
        super.measureChild(view, i6, i10);
        setLayout();
    }

    public final int n(int i6) {
        View childAt = getChildAt(i6);
        if ((childAt != null && l(childAt) ? this : null) != null) {
            return m.w0(m.A0(a.B(this), new k1(i6, this))) - 1;
        }
        return -1;
    }

    public final void o() {
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = getAdapter();
        n2 n2Var = adapter instanceof n2 ? (n2) adapter : null;
        if (n2Var != null) {
            ArrayList arrayList = n2Var.A;
            ArrayList<h0> arrayList2 = new ArrayList();
            for (Object obj : arrayList) {
                if (obj instanceof h0) {
                    arrayList2.add(obj);
                }
            }
            for (h0 h0Var : arrayList2) {
                kf.k kVarQ = n2Var.q(h0Var.f16955r);
                WorkspaceCellLayout workspaceCellLayout = kVarQ != null ? kVarQ.f16511h : null;
                if (workspaceCellLayout != null) {
                    View childWithId = workspaceCellLayout.getChildWithId(h0Var.f16950m);
                    HoneyAppWidgetHostView honeyAppWidgetHostView = childWithId instanceof HoneyAppWidgetHostView ? (HoneyAppWidgetHostView) childWithId : null;
                    AppWidgetProviderInfo appWidgetInfo = honeyAppWidgetHostView != null ? honeyAppWidgetHostView.getAppWidgetInfo() : null;
                    HoneyAppWidgetProviderInfo honeyAppWidgetProviderInfo = appWidgetInfo instanceof HoneyAppWidgetProviderInfo ? (HoneyAppWidgetProviderInfo) appWidgetInfo : null;
                    workspaceCellLayout.removeItem(h0Var.f16956s, h0Var.f16957t, h0Var.f16953p, h0Var.f16954q);
                    n2.f(n2Var, workspaceCellLayout, h0Var, null, honeyAppWidgetProviderInfo, 4);
                }
            }
        }
        int cellLayoutCount = getCellLayoutCount();
        for (int i6 = 0; i6 < cellLayoutCount; i6++) {
            View childAt = getChildAt(i6);
            WorkspaceCellLayoutContainer workspaceCellLayoutContainer = childAt instanceof WorkspaceCellLayoutContainer ? (WorkspaceCellLayoutContainer) childAt : null;
            if (workspaceCellLayoutContainer != null) {
                f fVar = new f(m.z0(a.B(workspaceCellLayoutContainer), f1.f19046p));
                while (fVar.hasNext()) {
                    WorkspaceCellLayout workspaceCellLayout2 = (WorkspaceCellLayout) fVar.next();
                    workspaceCellLayout2.getClass();
                    f fVar2 = new f(m.z0(a.B(workspaceCellLayout2), c0.F));
                    while (fVar2.hasNext()) {
                        ((SpannableView) fVar2.next()).reinflateChildrenWidgets();
                    }
                }
            }
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void observePageMoved(HoneyPot honeyPot) {
        k.m(honeyPot, "parentHoney");
        getWorkspaceFRVModel().getMovePage().observe(honeyPot, new d(28, new i1(this)));
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView, android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        getWorkspaceFRVModel().setState(0);
        setOnDragListener(this);
    }

    @Override // android.view.View.OnDragListener
    public final boolean onDrag(View view, DragEvent dragEvent) {
        Integer num;
        kf.k kVar;
        Integer num2;
        int iIntValue;
        Integer num3;
        Integer numValueOf = dragEvent != null ? Integer.valueOf(dragEvent.getAction()) : null;
        boolean z2 = false;
        if (numValueOf != null && numValueOf.intValue() == 1) {
            if (((Boolean) getViewModel().O1.mo181invoke()).booleanValue() || ((Boolean) getViewModel().P1.mo181invoke()).booleanValue()) {
                return false;
            }
            getViewModel().z("drag start");
            if (getViewModel().O().isInterestingData(dragEvent, HoneyType.WORKSPACE)) {
                LogTagBuildersKt.info(this, "addExtraEmptyPage pageCount= " + getPageCount());
                this.f7534o = true;
                getWorkspaceFRVModel().updateEmptyPage(true, false);
                bindEmptyViewHolder(-1);
                showHintPages(true);
                setDragging(true);
                setCellLayoutBackgroundAlpha(1.0f);
                return true;
            }
        } else {
            if (numValueOf != null && numValueOf.intValue() == 2) {
                return true;
            }
            if (numValueOf != null && numValueOf.intValue() == 3) {
                int[] iArr = new int[2];
                getLocationOnScreen(iArr);
                return m(dragEvent, iArr);
            }
            if (numValueOf != null && numValueOf.intValue() == 5) {
                return true;
            }
            if (numValueOf != null && numValueOf.intValue() == 6) {
                return true;
            }
            if (numValueOf != null && numValueOf.intValue() == 4) {
                LogTagBuildersKt.info(this, "ACTION_DRAG_ENDED");
                hideHintPages(true);
                setDragging(false);
                n1 viewHolder = getViewHolder(getPageCount() - 1);
                if (viewHolder != null && (viewHolder instanceof r1)) {
                    View view2 = viewHolder.f19186e;
                    WorkspaceCellLayoutContainer workspaceCellLayoutContainer = view2 instanceof WorkspaceCellLayoutContainer ? (WorkspaceCellLayoutContainer) view2 : null;
                    if (workspaceCellLayoutContainer != null) {
                        int childCount = workspaceCellLayoutContainer.getChildCount();
                        int i6 = 0;
                        while (i6 < childCount) {
                            View childAt = workspaceCellLayoutContainer.getChildAt(i6);
                            k.l(childAt, "getChildAt(index)");
                            if (childAt instanceof CellLayout) {
                                PendingItem pendingItem = getViewModel().f7605o1;
                                Integer numValueOf2 = pendingItem != null ? Integer.valueOf(pendingItem.getPageId()) : null;
                                boolean z3 = (numValueOf2 == null || (iIntValue = numValueOf2.intValue()) <= 0 || (num3 = ((r1) viewHolder).f19245h.f16516m) == null || iIntValue != num3.intValue()) ? z2 : true;
                                CellLayout cellLayout = (CellLayout) childAt;
                                if (cellLayout.getChildCount() != 0 || z3 || (num2 = (kVar = ((r1) viewHolder).f19245h).f16516m) == null || num2.intValue() != -1) {
                                    Integer numValueOf3 = Integer.valueOf(getViewModel().Y(getPageCount() - 1));
                                    kf.k kVar2 = ((r1) viewHolder).f19245h;
                                    ((l) kVar2).f16516m = numValueOf3;
                                    LogTagBuildersKt.info(this, "updateExtraEmptyPage pageId =" + kVar2.f16516m);
                                    updateSyncOnGuideAfterPagedAdded();
                                } else {
                                    FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = getAdapter();
                                    if (adapter != null) {
                                        adapter.removePage(getPageCount() - 1);
                                    }
                                    removeView(view2);
                                    this.f7534o = z2;
                                    int nextPage = getNextPage();
                                    int pageCount = getPageCount();
                                    Integer num4 = kVar.f16516m;
                                    StringBuilder sbS = e.s("removeExtraEmptyPage getNextPage() =", nextPage, ", pageCount =", pageCount, ", pageId=");
                                    sbS.append(num4);
                                    LogTagBuildersKt.info(this, sbS.toString());
                                    if (isRtl() || getNextPage() >= getPageCount()) {
                                        setCurrentPage(getNextPage());
                                    }
                                }
                                getWorkspaceFRVModel().updateEmptyPage(false, cellLayout.getChildCount() != 0 || z3 || (num = ((r1) viewHolder).f19245h.f16516m) == null || num.intValue() != -1);
                            }
                            i6++;
                            z2 = false;
                        }
                    }
                }
                setCellLayoutBackgroundAlpha(0.0f);
                HoneyState honeyStateN = getViewModel().N();
                if ((k.d(honeyStateN, HomeScreen.Drag.INSTANCE) || k.d(honeyStateN, HomeScreen.Select.INSTANCE)) && getHoneyScreenManager().getCurrentHoneyScreen() == HoneyScreen.Name.HOME) {
                    post(new com.honeyspace.ui.common.widget.a(17, this));
                }
                updateSyncOnGuideCount();
                if (isScrolledInDragState()) {
                    SALogging saLogging = getSaLogging();
                    Context context = getContext();
                    k.l(context, "context");
                    SALogging.insertEventLog$default(saLogging, context, SALogging.Constants.Screen.HOME_PAGE, SALogging.Constants.Event.APP_TWO_HAND_DRAG_AND_DROP, 0L, "1", null, 40, null);
                }
                setScrolledInDragState(false);
                return true;
            }
        }
        return false;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void onEndPageScrolling() {
        super.onEndPageScrolling();
        if (k.d(getChangedState(), HomeScreen.Normal.INSTANCE)) {
            View childAt = getChildAt(getCurrentPage());
            WorkspaceCellLayoutContainer workspaceCellLayoutContainer = childAt instanceof WorkspaceCellLayoutContainer ? (WorkspaceCellLayoutContainer) childAt : null;
            if (workspaceCellLayoutContainer != null) {
                c cVarX0 = k9.c.X0(0, workspaceCellLayoutContainer.getChildCount());
                ArrayList arrayList = new ArrayList(n.u0(cVarX0, 10));
                b it = cVarX0.iterator();
                while (it.f538i) {
                    arrayList.add(workspaceCellLayoutContainer.getChildAt(it.a()));
                }
                ArrayList arrayList2 = new ArrayList();
                for (Object obj : arrayList) {
                    if (obj instanceof WorkspaceCellLayout) {
                        arrayList2.add(obj);
                    }
                }
                Iterator it2 = arrayList2.iterator();
                while (it2.hasNext()) {
                    f fVar = new f(m.z0(a.B((WorkspaceCellLayout) it2.next()), f1.f19048r));
                    while (fVar.hasNext()) {
                        KeyEvent.Callback callback = (View) fVar.next();
                        Scrollable scrollable = callback instanceof Scrollable ? (Scrollable) callback : null;
                        if (scrollable != null) {
                            scrollable.showAndHideIndicator();
                        }
                    }
                }
            }
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView, android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (k.d(getChangedState(), HomeScreen.Grid.INSTANCE)) {
            super.onInterceptTouchEvent(motionEvent);
            return true;
        }
        if (isScrolling()) {
            LogTagBuildersKt.info(this, "block touch : scrolling");
            super.onInterceptTouchEvent(motionEvent);
            return true;
        }
        if (motionEvent != null) {
            int currentPage = getCurrentPage();
            int actionMasked = motionEvent.getActionMasked();
            ArrayList arrayList = this.f7535p;
            if (actionMasked == 0) {
                arrayList.clear();
                d(currentPage);
                if (getSupportCoverSyncPage()) {
                    d(currentPage + 1);
                }
            } else if (actionMasked == 1 || actionMasked == 3) {
                arrayList.clear();
            }
        }
        return super.onInterceptTouchEvent(motionEvent);
    }

    public final void p() {
        int currentPage = getCurrentPage();
        setUpWidgetsForWallpaperPreviewInTargetPage(currentPage);
        if (getSupportCoverSyncPage()) {
            setUpWidgetsForWallpaperPreviewInTargetPage(currentPage + 1);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void q(int i6) {
        c cVar;
        int pageCount = getPageCount();
        int nextPage = getNextPage();
        StringBuilder sbS = e.s("pageCount? ", pageCount, ", removeRank? ", i6, ", current? ");
        sbS.append(nextPage);
        LogTagBuildersKt.info(this, sbS.toString());
        boolean z2 = getPageCount() - 1 > ((Number) nm.m.O0(getWorkspaceFRVModel().getPageRangeCenterOnScreen())).intValue();
        int iIndexOfChild = indexOfChild(i(i6));
        View childAt = getChildAt(iIndexOfChild);
        float left = childAt.getLeft() - getChildAt((z2 ? 1 : -1) + iIndexOfChild).getLeft();
        c pageRangeCenterOnScreen = getWorkspaceFRVModel().getPageRangeCenterOnScreen();
        if (z2) {
            cVar = new c(iIndexOfChild + 1, ((Number) nm.m.O0(pageRangeCenterOnScreen)).intValue() + 1);
        } else {
            k.m(pageRangeCenterOnScreen, "<this>");
            b it = pageRangeCenterOnScreen.iterator();
            if (!it.f538i) {
                throw new NoSuchElementException();
            }
            Comparable comparable = (Comparable) it.next();
            while (it.f538i) {
                Comparable comparable2 = (Comparable) it.next();
                if (comparable.compareTo(comparable2) > 0) {
                    comparable = comparable2;
                }
            }
            cVar = new c(((Number) comparable).intValue() - 1, iIndexOfChild - 1);
        }
        AnimatorSet animatorSet = new AnimatorSet();
        animatorSet.setDuration(250L);
        ArrayList arrayList = new ArrayList(n.u0(cVar, 10));
        b it2 = cVar.iterator();
        while (it2.f538i) {
            View childAt2 = getChildAt(it2.a());
            k.l(childAt2, "getChildAt(it)");
            float translationX = childAt2.getTranslationX();
            ObjectAnimator objectAnimatorAnimateTranslationX = ViewExtensionKt.animateTranslationX(childAt2, left + translationX);
            objectAnimatorAnimateTranslationX.addListener(new g1(childAt2, translationX));
            arrayList.add(objectAnimatorAnimateTranslationX);
        }
        animatorSet.playTogether(arrayList);
        animatorSet.addListener(new r8.j(8, this, childAt));
        animatorSet.addListener(new l1(this, i6, z2, iIndexOfChild));
        animatorSet.start();
    }

    public final void r(HoneyState honeyState) {
        View viewQ;
        k.m(honeyState, "state");
        LogTagBuildersKt.info(this, "updateAccessibility, state=" + honeyState);
        if (k.d(honeyState, HomeScreen.Edit.INSTANCE)) {
            FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = getAdapter();
            if (adapter != null) {
                adapter.updatePageAccessibility(1);
            }
            FastRecyclerView.FastRecyclerViewAdapter<t2> adapter2 = getAdapter();
            if (adapter2 != null) {
                adapter2.updateItemAccessibility(4);
            }
            announceForAccessibility(getContext().getString(R.string.home_screen_edit_mode));
            announcePageInfo(false, false);
            n1 viewHolder = getViewHolder(((Number) getWorkspaceFRVModel().b().getValue()).intValue());
            if (viewHolder == null || (viewQ = viewHolder.q()) == null) {
                return;
            }
            viewQ.semRequestAccessibilityFocus();
            return;
        }
        if (k.d(honeyState, HomeScreen.Grid.INSTANCE)) {
            FastRecyclerView.FastRecyclerViewAdapter<t2> adapter3 = getAdapter();
            if (adapter3 != null) {
                adapter3.updatePageAccessibility(1);
            }
            FastRecyclerView.FastRecyclerViewAdapter<t2> adapter4 = getAdapter();
            if (adapter4 != null) {
                adapter4.updateItemAccessibility(4);
                return;
            }
            return;
        }
        if (honeyState instanceof FolderMode) {
            FastRecyclerView.FastRecyclerViewAdapter<t2> adapter5 = getAdapter();
            if (adapter5 != null) {
                adapter5.updatePageAccessibility(2);
            }
            FastRecyclerView.FastRecyclerViewAdapter<t2> adapter6 = getAdapter();
            if (adapter6 != null) {
                adapter6.updateItemAccessibility(4);
                return;
            }
            return;
        }
        if (k.d(honeyState, HomeScreen.Normal.INSTANCE)) {
            FastRecyclerView.FastRecyclerViewAdapter<t2> adapter7 = getAdapter();
            if (adapter7 != null) {
                adapter7.updatePageAccessibility(2);
            }
            FastRecyclerView.FastRecyclerViewAdapter<t2> adapter8 = getAdapter();
            if (adapter8 != null) {
                adapter8.updateItemAccessibility(1);
            }
            announcePageInfo(false, true);
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView, android.view.ViewGroup, android.view.ViewManager
    public final void removeView(View view) {
        int iIndexOfChild = indexOfChild(view);
        if (this.f7534o && iIndexOfChild == getChildCount() - 1) {
            this.f7534o = false;
        }
        super.removeView(view);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView, android.view.ViewGroup
    public final void removeViewAt(int i6) {
        if (this.f7534o && i6 == getChildCount() - 1) {
            this.f7534o = false;
        }
        super.removeViewAt(i6);
    }

    public final void s(boolean z2) {
        int cellLayoutCount = getCellLayoutCount();
        for (int i6 = 0; i6 < cellLayoutCount; i6++) {
            v(i6, z2);
        }
    }

    public final void setAccessibilityUtils(AccessibilityUtils accessibilityUtils) {
        k.m(accessibilityUtils, "<set-?>");
        this.accessibilityUtils = accessibilityUtils;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void setChildLayoutInSingleCellLayout(View view, int i6, int i10, int i11, int i12, int i13) {
        k.m(view, "view");
        int width = i6 * ((getWidth() - getPaddingLeft()) - getPaddingRight());
        view.layout(getPaddingLeft() + i10 + width + getInsets().left, getPaddingTop() + i11, ((i12 - getPaddingRight()) + width) - getInsets().right, i13 - getPaddingBottom());
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void setChildMeasure(int i6, int i10) {
        int mode = View.MeasureSpec.getMode(i6);
        int size = View.MeasureSpec.getSize(i6);
        int mode2 = View.MeasureSpec.getMode(i10);
        int size2 = View.MeasureSpec.getSize(i10);
        if (mode == 0 || mode2 == 0) {
            super.setChildMeasure(i6, i10);
        } else if (size <= 0 || size2 <= 0) {
            super.setChildMeasure(i6, i10);
        } else {
            measureChildren(View.MeasureSpec.makeMeasureSpec((((size - getInsets().left) - getInsets().right) / getVisibleCount()) + (getSupportCoverSyncPage() ? getPaddingLeft() / getVisibleCount() : 0), 1073741824), View.MeasureSpec.makeMeasureSpec(size2, 1073741824));
            setMeasuredDimension(size, size2);
        }
    }

    public final void setEnableLoopPage(boolean z2) {
        this.f7531l = z2;
    }

    public final void setHoneyScreenManager(HoneyScreenManager honeyScreenManager) {
        k.m(honeyScreenManager, "<set-?>");
        this.honeyScreenManager = honeyScreenManager;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void setLayout() {
        setPageSpacing(getPageSpacingInWorkspace());
        int pageCount = getPageCount();
        for (int i6 = 0; i6 < pageCount; i6++) {
            n1 viewHolder = getViewHolder(i6);
            if (viewHolder != null && (viewHolder instanceof r1)) {
                WorkspaceCellLayout workspaceCellLayout = ((r1) viewHolder).f19245h.f16511h;
                if (!(workspaceCellLayout.getTranslationX() == 0.0f)) {
                    workspaceCellLayout.setTranslationX(0.0f);
                }
            }
        }
    }

    public final void setMinusOnePageUtils(MinusOnePageUtils minusOnePageUtils) {
        k.m(minusOnePageUtils, "<set-?>");
        this.minusOnePageUtils = minusOnePageUtils;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public void setSupportLoopPage(boolean z2) {
    }

    public final void setUpPage(int i6) {
        getWorkspaceFRVModel().updateCurrentPage(i6);
    }

    public final void setViewModel(WorkspaceViewModel workspaceViewModel) {
        k.m(workspaceViewModel, "<set-?>");
        this.f7530k = workspaceViewModel;
    }

    public final void setWidgetSizeUtil(WidgetSizeUtil widgetSizeUtil) {
        k.m(widgetSizeUtil, "<set-?>");
        this.widgetSizeUtil = widgetSizeUtil;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void snapToPageForRemoveView(int i6) {
        if (k.d(getChangedState(), HomeScreen.Edit.INSTANCE)) {
            return;
        }
        super.snapToPageForRemoveView(i6);
    }

    public final void t() {
        int cellLayoutCount = getCellLayoutCount();
        for (int i6 = 0; i6 < cellLayoutCount; i6++) {
            if (i6 == getWorkspaceFRVModel().getCurrentPage().getValue().intValue() || (isCoverSyncedDisplay() && i6 == getWorkspaceFRVModel().getCurrentPage().getValue().intValue() + 1)) {
                View childAt = getChildAt(i6);
                WorkspaceCellLayoutContainer workspaceCellLayoutContainer = childAt instanceof WorkspaceCellLayoutContainer ? (WorkspaceCellLayoutContainer) childAt : null;
                if (workspaceCellLayoutContainer != null) {
                    f fVar = new f(m.z0(a.B(workspaceCellLayoutContainer), f1.f19049s));
                    while (fVar.hasNext()) {
                        ((WorkspaceCellLayout) fVar.next()).M();
                    }
                }
            }
        }
    }

    @Override // android.view.View
    public final String toString() {
        return super.toString() + " - visibility:" + getVisibility() + ", alpha:" + getAlpha();
    }

    public final void u(int i6) {
        of.a aVar = of.a.MINUS_ONE_EDIT_PAGE;
        of.a aVar2 = of.a.PLUS_PAGE;
        if (i6 != 0) {
            if (i6 != 8) {
                return;
            }
            if (f(aVar2)) {
                getWorkspaceFRVModel().updateEmptyPage(false, false);
                removeView(h(aVar2));
            }
            if (f(aVar)) {
                getWorkspaceFRVModel().updateMinusOnePage(false);
                removeView(h(aVar), true);
                return;
            }
            return;
        }
        if (!f(aVar2)) {
            getWorkspaceFRVModel().updateEmptyPage(true, false);
            FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = getAdapter();
            t2 t2VarCreateViewHolder = adapter != null ? adapter.createViewHolder(this, 1) : null;
            k.k(t2VarCreateViewHolder, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerViewAdapter.PlusCellLayoutHolder");
            addView(((q1) t2VarCreateViewHolder).f19186e);
        }
        if (f(aVar) || !getMinusOnePageUtils().supportMinusOnePage()) {
            return;
        }
        getWorkspaceFRVModel().updateMinusOnePage(true);
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter2 = getAdapter();
        t2 t2VarCreateViewHolder2 = adapter2 != null ? adapter2.createViewHolder(this, 2) : null;
        k.k(t2VarCreateViewHolder2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerViewAdapter.MinusOneEditPageHolder");
        addView(((p1) t2VarCreateViewHolder2).f19186e, 0, true);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void updateDragPageBackgroundAlpha(int i6, int i10) {
        n1 viewHolder = getViewHolder(i6);
        if (viewHolder != null && (viewHolder instanceof r1)) {
            WorkspaceCellLayout workspaceCellLayout = ((r1) viewHolder).f19245h.f16511h;
            k.l(workspaceCellLayout, "it.binding.wsCellLayout");
            CellLayout.setBackgroundAlpha$default(workspaceCellLayout, 1.0f, false, 2, null);
        }
        n1 viewHolder2 = getViewHolder(i10);
        if (viewHolder2 == null || !(viewHolder2 instanceof r1)) {
            return;
        }
        WorkspaceCellLayout workspaceCellLayout2 = ((r1) viewHolder2).f19245h.f16511h;
        k.l(workspaceCellLayout2, "it.binding.wsCellLayout");
        CellLayout.setBackgroundAlpha$default(workspaceCellLayout2, 0.0f, false, 2, null);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void updateIsBeingDraggedOnTouchDown(MotionEvent motionEvent) {
        boolean z2;
        k.m(motionEvent, "ev");
        float rawX = motionEvent.getRawX();
        float rawY = motionEvent.getRawY();
        ArrayList arrayList = this.f7535p;
        if (!(arrayList instanceof Collection) || !arrayList.isEmpty()) {
            Iterator it = arrayList.iterator();
            while (true) {
                if (!it.hasNext()) {
                    z2 = false;
                    break;
                } else if (((Rect) it.next()).contains((int) rawX, (int) rawY)) {
                    z2 = true;
                    break;
                }
            }
        } else {
            z2 = false;
            break;
        }
        if (z2) {
            LogTagBuildersKt.info(this, "Touching ScrollableHomeItem");
        }
        if (z2 && k.d(getChangedState(), HomeScreen.Normal.INSTANCE)) {
            return;
        }
        PageReorder pageReorder = getPageReorder();
        if (pageReorder != null && pageReorder.isStartedPageReordering()) {
            return;
        }
        super.updateIsBeingDraggedOnTouchDown(motionEvent);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void updateScrollingInDragState() {
        if (k.d(getViewModel().N(), HomeScreen.Drag.INSTANCE)) {
            setScrolledInDragState(true);
        }
    }

    public final void v(int i6, boolean z2) {
        View childAt = getChildAt(i6);
        WorkspaceCellLayoutContainer workspaceCellLayoutContainer = childAt instanceof WorkspaceCellLayoutContainer ? (WorkspaceCellLayoutContainer) childAt : null;
        if (workspaceCellLayoutContainer != null) {
            f fVar = new f(m.z0(a.B(workspaceCellLayoutContainer), f1.f19050t));
            while (fVar.hasNext()) {
                WorkspaceCellLayout workspaceCellLayout = (WorkspaceCellLayout) fVar.next();
                if (z2) {
                    workspaceCellLayout.getClass();
                    BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(workspaceCellLayout), Dispatchers.getDefault(), null, new t0(workspaceCellLayout, null), 2, null);
                } else {
                    workspaceCellLayout.L();
                }
            }
        }
    }
}
