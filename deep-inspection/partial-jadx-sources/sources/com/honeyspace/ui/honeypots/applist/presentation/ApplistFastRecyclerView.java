package com.honeyspace.ui.honeypots.applist.presentation;

import android.content.Context;
import android.graphics.Insets;
import android.graphics.Point;
import android.support.v4.media.e;
import android.util.AttributeSet;
import android.view.DragEvent;
import android.view.MotionEvent;
import android.view.View;
import androidx.recyclerview.widget.t2;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.ui.common.AnnounceResources;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.PortraitPagedViewHandler;
import com.honeyspace.ui.common.PortraitPagedViewHandlerWithInset;
import com.honeyspace.ui.common.drag.DragAnimationOperator;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import ga.a;
import gi.k;
import ha.n;
import ha.q;
import java.util.concurrent.CancellationException;
import javax.inject.Inject;
import ka.a0;
import ka.b0;
import ka.c0;
import ka.d;
import ka.g;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public class ApplistFastRecyclerView extends FastRecyclerView implements View.OnDragListener {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final /* synthetic */ int f6612q = 0;

    @Inject
    public CoverSyncHelper coverSyncHelper;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f6613e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f6614h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ApplistViewModel f6615i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f6616j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f6617k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f6618l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f6619m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Job f6620n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f6621o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f6622p;

    @Inject
    public PreferenceDataSource preferenceDataSource;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ApplistFastRecyclerView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6613e = "ApplistFastRecyclerView";
        this.f6614h = getTag();
        this.f6618l = -1;
        this.f6619m = "apps_sync_on_guide";
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final int getAppsPageSpacing() {
        ApplistViewModel applistViewModel = this.f6615i;
        if (applistViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        Integer num = (Integer) applistViewModel.K1.getValue();
        if (num == null) {
            num = 0;
        }
        return num.intValue();
    }

    private final boolean getNeedToShowPageIndicator() {
        return getSupportWorkTabLandscape() && getPageCount() > 1 && !this.f6621o;
    }

    private final int getStatusBarHeight() {
        WindowBounds windowBoundsC;
        Insets insets;
        ApplistViewModel applistViewModel = this.f6615i;
        if (applistViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        q qVar = applistViewModel.A;
        if (qVar == null || (windowBoundsC = qVar.c()) == null || (insets = windowBoundsC.getInsets()) == null) {
            return 0;
        }
        return insets.top;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x002c  */
    /* JADX WARN: Code duplicated, block: B:15:0x0034  */
    /* JADX WARN: Code duplicated, block: B:17:0x0038  */
    /* JADX WARN: Code duplicated, block: B:19:0x0048 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:20:0x004a  */
    /* JADX WARN: Multi-variable type inference failed */
    private final boolean getSupportWorkTabLandscape() {
        ApplistViewModel applistViewModel;
        Context context;
        ApplistViewModel applistViewModel2 = this.f6615i;
        if (applistViewModel2 == null) {
            k.Z("viewModel");
            throw null;
        }
        if (!((Boolean) applistViewModel2.N0.getValue()).booleanValue()) {
            ApplistViewModel applistViewModel3 = this.f6615i;
            if (applistViewModel3 == null) {
                k.Z("viewModel");
                throw null;
            }
            if (((Boolean) applistViewModel3.K0.getValue()).booleanValue()) {
                if (!ModelFeature.Companion.isTabletModel()) {
                    applistViewModel = this.f6615i;
                    if (applistViewModel != null) {
                        k.Z("viewModel");
                        throw null;
                    }
                    context = getContext();
                    k.l(context, "context");
                    if (applistViewModel.K(context) == 2) {
                        return true;
                    }
                }
            }
        } else if (!ModelFeature.Companion.isTabletModel()) {
            applistViewModel = this.f6615i;
            if (applistViewModel != null) {
                k.Z("viewModel");
                throw null;
            }
            context = getContext();
            k.l(context, "context");
            if (applistViewModel.K(context) == 2) {
                return true;
            }
        }
        return false;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void announcePageInfo(boolean z2, boolean z3) {
        Context context = getContext();
        k.l(context, "context");
        announceForAccessibility(new AnnounceResources(context).getPageInfo(getFrViewModel().getCurrentPage().getValue().intValue() + 1, getFrViewModel().getPageCount().getValue().intValue(), z2 ? 1 : -1, -1));
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public final d getViewHolder(int i6) {
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = getAdapter();
        if ((adapter != null ? adapter.getViewHolder(i6) : null) == null) {
            return null;
        }
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter2 = getAdapter();
        t2 viewHolder = adapter2 != null ? adapter2.getViewHolder(i6) : null;
        k.k(viewHolder, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.applist.presentation.AppListFastRecyclerViewAdapter.CellLayoutHolder");
        return (d) viewHolder;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final PortraitPagedViewHandler createPortraitPagedViewHandler() {
        return new PortraitPagedViewHandlerWithInset();
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void createSyncOnGuide() {
        super.createSyncOnGuide();
        ApplistViewModel applistViewModel = this.f6615i;
        if (applistViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        if (k.d(applistViewModel.f6695v0, AppScreen.Normal.INSTANCE)) {
            changeSyncOnGuideVisibility(0);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final t2 createViewHolder(int i6, boolean z2) {
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = getAdapter();
        t2 t2VarCreateViewHolder = adapter != null ? adapter.createViewHolder(this, 0) : null;
        k.k(t2VarCreateViewHolder, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.applist.presentation.AppListFastRecyclerViewAdapter.CellLayoutHolder");
        d dVar = (d) t2VarCreateViewHolder;
        addView(dVar.f16242e.getRoot(), i6);
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter2 = getAdapter();
        if (adapter2 != null) {
            adapter2.addPage(dVar, i6);
        }
        a aVar = dVar.f16242e;
        aVar.f12086e.setBackgroundAlpha(this.f6617k, false);
        ApplistViewModel applistViewModel = this.f6615i;
        if (applistViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        MultiSelectMode multiSelectMode = (MultiSelectMode) applistViewModel.f0.getValue();
        if (multiSelectMode != null && multiSelectMode.getVisibility()) {
            aVar.f12086e.setAlpha(isVisibleScreen(i6) ? 1.0f : 0.0f);
        }
        return dVar;
    }

    public final void d(float f10, boolean z2) {
        a aVar;
        ApplistCellLayout applistCellLayout;
        this.f6617k = f10;
        int pageCount = getPageCount();
        for (int i6 = 0; i6 < pageCount; i6++) {
            d viewHolder = getViewHolder(i6);
            if (viewHolder != null && (aVar = viewHolder.f16242e) != null && (applistCellLayout = aVar.f12086e) != null) {
                CellLayout.setBackgroundAlpha$default(applistCellLayout, (z2 && isVisibleScreen(i6)) ? 0.0f : f10, false, 2, null);
            }
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView, android.view.ViewGroup, android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        Integer numValueOf = motionEvent != null ? Integer.valueOf(motionEvent.getAction()) : null;
        if (numValueOf != null && numValueOf.intValue() == 1) {
            this.f6622p = false;
        } else if (numValueOf != null && numValueOf.intValue() == 2) {
            if (QuickOptionUtil.Companion.isShowQuickOption()) {
                this.f6621o = true;
            }
        } else if (numValueOf != null && numValueOf.intValue() == 0) {
            this.f6621o = false;
            if (getNeedToShowPageIndicator() && isScrolling()) {
                this.f6622p = true;
                Job job = this.f6620n;
                if (job != null) {
                    Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                }
            }
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public boolean getAllowExtraTranslationX() {
        return false;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public int getAvailableHeightForSyncOnGuide() {
        ApplistViewModel applistViewModel = this.f6615i;
        Integer numValueOf = null;
        if (applistViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        q qVar = applistViewModel.A;
        if (qVar != null) {
            n nVar = qVar.f12997p;
            if (nVar != null) {
                numValueOf = Integer.valueOf(((nVar.f12958c - nVar.d()) - nVar.b()) - getStatusBarHeight());
            }
            if (numValueOf != null) {
                return numValueOf.intValue();
            }
        }
        return 0;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public int getAvailableWidthForSyncOnGuide() {
        n nVar;
        ApplistViewModel applistViewModel = this.f6615i;
        if (applistViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        q qVar = applistViewModel.A;
        if (qVar == null || (nVar = qVar.f12997p) == null) {
            return 0;
        }
        return nVar.f12957b;
    }

    public final CoverSyncHelper getCoverSyncHelper() {
        CoverSyncHelper coverSyncHelper = this.coverSyncHelper;
        if (coverSyncHelper != null) {
            return coverSyncHelper;
        }
        k.Z("coverSyncHelper");
        throw null;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final CellLayout getCurrentCellLayout(int i6) {
        a aVar;
        d viewHolder = getViewHolder(i6);
        if (viewHolder == null || (aVar = viewHolder.f16242e) == null) {
            return null;
        }
        return aVar.f12086e;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public String getFrViewTag() {
        return this.f6614h;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public int getPageSpacingForSyncOnGuide() {
        return getAppsPageSpacing();
    }

    public final PreferenceDataSource getPreferenceDataSource() {
        PreferenceDataSource preferenceDataSource = this.preferenceDataSource;
        if (preferenceDataSource != null) {
            return preferenceDataSource;
        }
        k.Z("preferenceDataSource");
        throw null;
    }

    public final Job getShowPageIndicatorJob() {
        return this.f6620n;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public boolean getSupportLoopPage() {
        ApplistViewModel applistViewModel;
        if (getPreferenceDataSource().getHomeUp().getPageLooping().getValue().getEnabled() && (applistViewModel = this.f6615i) != null) {
            if (applistViewModel == null) {
                k.Z("viewModel");
                throw null;
            }
            if (k.d(applistViewModel.f6695v0, AppScreen.Normal.INSTANCE)) {
                ApplistViewModel applistViewModel2 = this.f6615i;
                if (applistViewModel2 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                if (!applistViewModel2.f6693u0) {
                    return true;
                }
            }
        }
        return false;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public String getSyncOnGuideCountKey() {
        return this.f6619m;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView, android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6613e;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public int getTopMarginForSyncOnGuide() {
        n nVar;
        ApplistViewModel applistViewModel = this.f6615i;
        if (applistViewModel != null) {
            q qVar = applistViewModel.A;
            return ((qVar == null || (nVar = qVar.f12997p) == null) ? 0 : nVar.d()) + getStatusBarHeight();
        }
        k.Z("viewModel");
        throw null;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void insertNavigatePageEventLog(boolean z2) {
        SALogging saLogging = getSaLogging();
        Context context = getContext();
        k.l(context, "context");
        ApplistViewModel applistViewModel = this.f6615i;
        if (applistViewModel != null) {
            SALogging.insertEventLog$default(saLogging, context, k.d(applistViewModel.f6695v0, AppScreen.Select.INSTANCE) ? SALogging.Constants.Screen.APPS_SELECT_MODE : SALogging.Constants.Screen.APPS_PAGE, SALogging.Constants.Event.NAVIGATE_PAGE, z2 ? 1L : 0L, null, null, 48, null);
        } else {
            k.Z("viewModel");
            throw null;
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final boolean isGridState() {
        ApplistViewModel applistViewModel = this.f6615i;
        if (applistViewModel != null) {
            return k.d(applistViewModel.f6695v0, AppScreen.Grid.INSTANCE);
        }
        k.Z("viewModel");
        throw null;
    }

    @Override // android.view.ViewGroup
    public final void measureChild(View view, int i6, int i10) {
        super.measureChild(view, i6, i10);
        setLayout();
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final boolean needToResetTranslationX() {
        ApplistViewModel applistViewModel = this.f6615i;
        if (applistViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        if (!k.d(applistViewModel.f6695v0, AppScreen.Normal.INSTANCE)) {
            return false;
        }
        View childAt = getChildAt(0);
        return !k.c(childAt != null ? Float.valueOf(childAt.getTranslationX()) : null, 0.0f);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final boolean needToSyncOnGuide(Context context) {
        k.m(context, "context");
        ApplistViewModel applistViewModel = this.f6615i;
        if (applistViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        if (applistViewModel.f6664k1) {
            return false;
        }
        return super.needToSyncOnGuide(context);
    }

    @Override // android.view.View.OnDragListener
    public final boolean onDrag(View view, DragEvent dragEvent) {
        int i6;
        View childAt;
        View view2;
        DragAnimationOperator dragAnimationOperator;
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter;
        int currentPage;
        int pageCount;
        Integer numValueOf = dragEvent != null ? Integer.valueOf(dragEvent.getAction()) : null;
        if (numValueOf != null && numValueOf.intValue() == 1) {
            Object localState = dragEvent.getLocalState();
            if (localState != null) {
                if (localState instanceof DragInfo) {
                    DragInfo dragInfo = (DragInfo) localState;
                    if (dragInfo.from(HoneyType.APPLIST) || dragInfo.from(AppScreen.OpenFolder.INSTANCE)) {
                        LogTagBuildersKt.info(this, "ACTION_DRAG_STARTED");
                        ApplistViewModel applistViewModel = this.f6615i;
                        if (applistViewModel == null) {
                            k.Z("viewModel");
                            throw null;
                        }
                        if (applistViewModel.F()) {
                            this.f6616j = true;
                            getFrViewModel().updateEmptyPage(true, false);
                            bindEmptyViewHolder(-1);
                        } else {
                            this.f6618l = getCurrentPage();
                        }
                        showHintPages(true);
                        setDragging(true);
                        d(1.0f, true);
                        return true;
                    }
                }
                LogTagBuildersKt.errorInfo(this, "not valid type");
                return false;
            }
        } else {
            if ((numValueOf != null && numValueOf.intValue() == 2) || (numValueOf != null && numValueOf.intValue() == 3)) {
                if (!isDragging() || (adapter = getAdapter()) == null) {
                    return true;
                }
                if (getCoverSyncHelper().isCoverSyncedDisplay()) {
                    currentPage = getCurrentPage();
                    if (dragEvent.getX() >= getWidth() / 2 && (currentPage = currentPage + 1) > (pageCount = (-1) + getPageCount())) {
                        currentPage = pageCount;
                    }
                } else {
                    currentPage = getCurrentPage();
                }
                t2 viewHolder = adapter.getViewHolder(currentPage);
                if (viewHolder == null) {
                    return true;
                }
                ApplistCellLayout applistCellLayout = ((d) viewHolder).f16242e.f12086e;
                int[] iArr = new int[2];
                applistCellLayout.getLocationOnScreen(iArr);
                int[] iArr2 = new int[2];
                getLocationOnScreen(iArr2);
                applistCellLayout.onDrag(dragEvent, new Point(iArr[0] - iArr2[0], iArr[1] - iArr2[1]));
                return true;
            }
            if (numValueOf != null && numValueOf.intValue() == 5) {
                if (!getSupportWorkTabLandscape()) {
                    return true;
                }
                Job job = this.f6620n;
                if (job != null) {
                    Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                }
                ApplistViewModel applistViewModel2 = this.f6615i;
                if (applistViewModel2 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                if (k.d(applistViewModel2.R0.getValue(), Boolean.FALSE)) {
                    ApplistViewModel applistViewModel3 = this.f6615i;
                    if (applistViewModel3 == null) {
                        k.Z("viewModel");
                        throw null;
                    }
                    applistViewModel3.y0();
                }
                this.f6620n = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new c0(this, null), 3, null);
                return true;
            }
            if (numValueOf != null && numValueOf.intValue() == 6) {
                return true;
            }
            if (numValueOf != null && numValueOf.intValue() == 4) {
                LogTagBuildersKt.info(this, "ACTION_DRAG_ENDED");
                hideHintPages(true);
                setDragging(false);
                FastRecyclerView.FastRecyclerViewAdapter<t2> adapter2 = getAdapter();
                k.k(adapter2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.applist.presentation.AppListFastRecyclerViewAdapter");
                ka.q qVar = (ka.q) adapter2;
                Object localState2 = dragEvent.getLocalState();
                k.k(localState2, "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo");
                DragInfo dragInfo2 = (DragInfo) localState2;
                ApplistViewModel applistViewModel4 = qVar.f16329h;
                qVar.t(ApplistViewModel.L(applistViewModel4.N()));
                boolean z2 = applistViewModel4.z() || qVar.f16330i.getHoneyScreenManager().getCurrentHoneyScreen() != HoneyScreen.Name.APPS;
                LogTagBuildersKt.info(qVar, "endDrag: " + z2 + " " + applistViewModel4.f6678p0);
                if (applistViewModel4.f6678p0 != 1 && z2) {
                    if ((!dragInfo2.getDragItems().isEmpty()) && (view2 = dragInfo2.getDragItems().get(0).getView()) != null && (dragAnimationOperator = DragAnimationOperator.Companion.getDragAnimationOperator(view2)) != null) {
                        dragAnimationOperator.finish();
                    }
                    BuildersKt__Builders_commonKt.launch$default(qVar.f16333l, null, null, new g(dragInfo2, qVar, null), 3, null);
                }
                applistViewModel4.f6678p0 = 0;
                View childAt2 = getChildAt(getPageCount() - 1);
                ApplistCellLayoutContainer applistCellLayoutContainer = childAt2 instanceof ApplistCellLayoutContainer ? (ApplistCellLayoutContainer) childAt2 : null;
                if (applistCellLayoutContainer != null && (childAt = applistCellLayoutContainer.getChildAt(0)) != null) {
                    this.f6616j = false;
                    if (((CellLayout) childAt).getChildCount() == 0) {
                        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter3 = getAdapter();
                        if (adapter3 != null) {
                            adapter3.removePage(getPageCount() - 1);
                        }
                        removeView(applistCellLayoutContainer);
                        LogTagBuildersKt.info(this, "removeExtraEmptyPage getNextPage() =" + getNextPage() + ", pageCount =" + getPageCount());
                        getFrViewModel().updateEmptyPage(false, false);
                    } else {
                        getFrViewModel().updateEmptyPage(false, true);
                        updateSyncOnGuideAfterPagedAdded();
                    }
                    int nextPage = getNextPage();
                    if (getVisibleCount() > 1 && getPageCount() % getVisibleCount() == 0 && getNextPage() % getVisibleCount() != 0) {
                        nextPage = (getNextPage() / getVisibleCount()) * getVisibleCount();
                    }
                    StringBuilder sbS = e.s("adjustCurrentPage() getNextPage: ", getNextPage(), ", pageCount: ", getPageCount(), ", toPage: ");
                    sbS.append(nextPage);
                    LogTagBuildersKt.info(this, sbS.toString());
                    if (isRtl() || getNextPage() >= getPageCount() || getNextPage() != nextPage) {
                        setCurrentPage(nextPage);
                    }
                }
                d(0.0f, true);
                updateSyncOnGuideCount();
                if (isScrolledInDragState()) {
                    SALogging saLogging = getSaLogging();
                    Context context = getContext();
                    k.l(context, "context");
                    SALogging.insertEventLog$default(saLogging, context, SALogging.Constants.Screen.APPS_PAGE, SALogging.Constants.Event.APP_TWO_HAND_DRAG_AND_DROP, 0L, "2", null, 40, null);
                }
                ApplistViewModel applistViewModel5 = this.f6615i;
                if (applistViewModel5 == null) {
                    k.Z("viewModel");
                    throw null;
                }
                if (!applistViewModel5.F() && (i6 = this.f6618l) != -1) {
                    snapToPage(i6);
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
        if (!getNeedToShowPageIndicator() || this.f6622p) {
            return;
        }
        Job job = this.f6620n;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.f6620n = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new a0(this, null), 3, null);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void onStartPageScrolling() {
        super.onStartPageScrolling();
        if (getNeedToShowPageIndicator()) {
            this.f6622p = false;
            Job job = this.f6620n;
            if (job != null) {
                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
            }
            ApplistViewModel applistViewModel = this.f6615i;
            if (applistViewModel != null) {
                applistViewModel.y0();
            } else {
                k.Z("viewModel");
                throw null;
            }
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void postResetOverScroll() {
        cancelOverScrollEndJob();
        ApplistViewModel applistViewModel = this.f6615i;
        if (applistViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        if (k.d(applistViewModel.f6695v0, AppScreen.Grid.INSTANCE)) {
            return;
        }
        setOverScrollEndJob(BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new b0(this, null), 3, null));
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView, android.view.ViewGroup, android.view.ViewManager
    public final void removeView(View view) {
        int iIndexOfChild = indexOfChild(view);
        if (this.f6616j && iIndexOfChild == getChildCount() - 1) {
            getFrViewModel().updateEmptyPage(false, false);
            this.f6616j = false;
        }
        super.removeView(view);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView, android.view.ViewGroup
    public final void removeViewAt(int i6) {
        if (this.f6616j && i6 == getChildCount() - 1) {
            getFrViewModel().updateEmptyPage(false, false);
            this.f6616j = false;
        }
        super.removeViewAt(i6);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void setChildLayoutInMultiCellLayout(View view, int i6, int i10, int i11, int i12, int i13) {
        k.m(view, "view");
        int width = (((getWidth() - getPaddingLeft()) - getPaddingRight()) - ((getVisibleCount() - 1) * getPaddingLeft())) / getVisibleCount();
        view.layout(((((getVisibleCount() + i11) - 1) / getVisibleCount()) * getPaddingLeft()) + (i10 * width) + getPaddingLeft() + i6, getPaddingTop() + i12 + getInsets().top, ((((getVisibleCount() + i11) - 1) / getVisibleCount()) * getPaddingLeft()) + ((i10 + 1) * width) + getPaddingLeft() + i6, (i13 - getPaddingBottom()) - getInsets().bottom);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void setChildLayoutInSingleCellLayout(View view, int i6, int i10, int i11, int i12, int i13) {
        k.m(view, "view");
        int width = i6 * ((getWidth() - getPaddingLeft()) - getPaddingRight());
        view.layout(getPaddingLeft() + i10 + width + getInsets().left, getPaddingTop() + i11 + getInsets().top, ((i12 - getPaddingRight()) + width) - getInsets().right, (i13 - getPaddingBottom()) - getInsets().bottom);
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
            measureChildren(View.MeasureSpec.makeMeasureSpec((((size - getInsets().left) - getInsets().right) / getVisibleCount()) + (getSupportCoverSyncPage() ? getPaddingLeft() / getVisibleCount() : 0), 1073741824), View.MeasureSpec.makeMeasureSpec((size2 - getInsets().top) - getInsets().bottom, 1073741824));
            setMeasuredDimension(size, size2);
        }
    }

    public final void setCoverSyncHelper(CoverSyncHelper coverSyncHelper) {
        k.m(coverSyncHelper, "<set-?>");
        this.coverSyncHelper = coverSyncHelper;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void setLayout() {
        setPageSpacing(getAppsPageSpacing());
    }

    public final void setPreferenceDataSource(PreferenceDataSource preferenceDataSource) {
        k.m(preferenceDataSource, "<set-?>");
        this.preferenceDataSource = preferenceDataSource;
    }

    public final void setShowPageIndicatorJob(Job job) {
        this.f6620n = job;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public void setSupportLoopPage(boolean z2) {
    }

    public final void setup(ApplistViewModel applistViewModel) {
        k.m(applistViewModel, "viewModel");
        this.f6615i = applistViewModel;
        setOnDragListener(this);
    }

    @Override // android.view.View
    public final String toString() {
        return super.toString() + " - visibility:" + getVisibility() + ", alpha:" + getAlpha();
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void updateCellLayoutAlphaInSelectMode(boolean z2) {
        a aVar;
        LogTagBuildersKt.info(this, "updateCellLayoutAlphaInSelectMode() pageCount: " + getPageCount());
        int pageCount = getPageCount();
        for (int i6 = 0; i6 < pageCount; i6++) {
            d viewHolder = getViewHolder(i6);
            ApplistCellLayout applistCellLayout = (viewHolder == null || (aVar = viewHolder.f16242e) == null) ? null : aVar.f12086e;
            if (applistCellLayout != null) {
                applistCellLayout.setAlpha((z2 || isVisibleScreen(i6)) ? 1.0f : 0.0f);
            }
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void updateDragPageBackgroundAlpha(int i6, int i10) {
        d viewHolder = getViewHolder(i6);
        if (viewHolder != null) {
            ApplistCellLayout applistCellLayout = viewHolder.f16242e.f12086e;
            k.l(applistCellLayout, "it.binding.cellLayout");
            CellLayout.setBackgroundAlpha$default(applistCellLayout, 1.0f, false, 2, null);
        }
        d viewHolder2 = getViewHolder(i10);
        if (viewHolder2 != null) {
            ApplistCellLayout applistCellLayout2 = viewHolder2.f16242e.f12086e;
            k.l(applistCellLayout2, "it.binding.cellLayout");
            CellLayout.setBackgroundAlpha$default(applistCellLayout2, 0.0f, false, 2, null);
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void updateScrollingInDragState() {
        ApplistViewModel applistViewModel = this.f6615i;
        if (applistViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        if (k.d(applistViewModel.f6695v0, AppScreen.Drag.INSTANCE)) {
            setScrolledInDragState(true);
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void updateCellLayoutAlphaInSelectMode(int i6, int i10) {
        a aVar;
        StringBuilder sbS = e.s("updateCellLayoutAlphaInSelectMode() pageCount: ", getPageCount(), ", from: ", i6, ", to: ");
        sbS.append(i10);
        LogTagBuildersKt.info(this, sbS.toString());
        int pageCount = getPageCount();
        int i11 = 0;
        while (i11 < pageCount) {
            d viewHolder = getViewHolder(i11);
            ApplistCellLayout applistCellLayout = (viewHolder == null || (aVar = viewHolder.f16242e) == null) ? null : aVar.f12086e;
            if (applistCellLayout != null) {
                applistCellLayout.setAlpha(i11 <= Math.max(i6, i10) && Math.min(i6, i10) <= i11 ? 1.0f : 0.0f);
            }
            i11++;
        }
    }
}
