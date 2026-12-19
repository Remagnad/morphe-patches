package com.honeyspace.ui.common.pageindicator;

import android.animation.LayoutTransition;
import android.content.Context;
import android.icu.number.NumberFormatter;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import com.honeyspace.common.di.ViewDispatcherProviderKt;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.common.utils.whitebg.WhiteBgColorUpdater;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.trace.TraceUtils;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Locale;
import java.util.WeakHashMap;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.MainCoroutineDispatcher;
import kotlinx.coroutines.flow.FlowKt;
import mm.d;
import mm.n;
import nm.m;
import uh.a;
import um.e;
import x6.i;
import x6.l;
import x6.o;
import y0.n0;
import y0.y0;

/* JADX INFO: loaded from: classes2.dex */
public final class PageIndicatorView extends FrameLayout implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final int FLEXIBLE_GAP_THRESHOLD = 15;
    private static final int MAXIMUM_VISIBLE_SIZE;
    private static final int MAXIMUM_VISIBLE_SIZE_FOR_PHONE = 24;
    private static final int MAXIMUM_VISIBLE_SIZE_FOR_TABLET = 28;
    private static final long PANEL_ANIMATION_TIME_MS = 600;
    private static final float STACKED_WIDGET_REDUCE_SIZE_RATIO = 0.59f;
    public static final int STATE_ADD_WIDGET = 5;
    public static final int STATE_APPS = 2;
    public static final int STATE_APPS_EDGE_FOLDER = 9;
    public static final int STATE_EDIT_STACKED_WIDGET = 7;
    public static final int STATE_FOLDER = 3;
    public static final int STATE_HOME = 0;
    public static final int STATE_HOME_DRAG = 11;
    public static final int STATE_HOME_EDIT = 1;
    public static final int STATE_INVALID = -1;
    public static final int STATE_OVERLAY_APPS = 8;
    public static final int STATE_POPUP_FOLDER = 10;
    public static final int STATE_STACKED_WIDGET = 6;
    public static final int STATE_WIDGET = 4;
    public static final int TYPE_DEFAULT = 0;
    public static final int TYPE_HOME = 1;
    public static final int TYPE_MINUS_ONE = 3;
    public static final int TYPE_PLUS = 2;
    private static final int VISIBLE_PAGE_SIZE_FOR_MIRRORING = 2;
    private final d coverSyncHelper$delegate;
    private int currentIndex;
    private boolean existMinusOnePage;
    private boolean existPlusPage;
    private ArrayList<Integer> groupingArray;
    private int homeIndex;
    private final LayoutInflater layoutInflater;
    private boolean loading;
    private final d markerClickListener$delegate;
    private boolean markerClicked;
    private int markerCount;
    private final int markerGap;
    private int markerIconSize;
    private final ArrayList<PageIndicatorMarker> markersWithoutCustom;
    private boolean minusOnePageEnable;
    private final PageIndicatorMarker minusOnePageMarker;
    private ImageView pageIndicatorBorderView;
    private LinearLayout pageIndicatorView;
    private final PageIndicatorMarker plusPageMarker;
    private final d settingsDataSource$delegate;
    private int state;
    private final String tag;
    public FastRecyclerViewModel viewModel;
    private final d whiteBgColorUpdater$delegate;
    private final d windowBounds$delegate;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public interface MarkerClickListener {
        void onMarkerClick(int i6);
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.pageindicator.PageIndicatorView$getCloseJob$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.pageindicator.PageIndicatorView$getCloseJob$1", f = "PageIndicatorView.kt", i = {0}, l = {648, 650}, m = "invokeSuspend", n = {"$this$launch"}, s = {"L$0"})
    public static final class C02841 extends SuspendLambda implements e {
        final /* synthetic */ o $pageNumPopup;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX INFO: renamed from: com.honeyspace.ui.common.pageindicator.PageIndicatorView$getCloseJob$1$1, reason: invalid class name and collision with other inner class name */
        @DebugMetadata(c = "com.honeyspace.ui.common.pageindicator.PageIndicatorView$getCloseJob$1$1", f = "PageIndicatorView.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class C00581 extends SuspendLambda implements e {
            final /* synthetic */ o $pageNumPopup;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C00581(o oVar, Continuation<? super C00581> continuation) {
                super(2, continuation);
                this.$pageNumPopup = oVar;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new C00581(this.$pageNumPopup, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
                this.$pageNumPopup.a(3);
                return n.f17980a;
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((C00581) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02841(o oVar, Continuation<? super C02841> continuation) {
            super(2, continuation);
            this.$pageNumPopup = oVar;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            C02841 c02841 = new C02841(this.$pageNumPopup, continuation);
            c02841.L$0 = obj;
            return c02841;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            CoroutineScope coroutineScope;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 != 0) {
                if (i6 == 1) {
                    coroutineScope = (CoroutineScope) this.L$0;
                    a.l0(obj);
                } else {
                    if (i6 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    a.l0(obj);
                }
                return n.f17980a;
            }
            a.l0(obj);
            coroutineScope = (CoroutineScope) this.L$0;
            this.L$0 = coroutineScope;
            this.label = 1;
            if (DelayKt.delay(PageIndicatorView.PANEL_ANIMATION_TIME_MS, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            if (CoroutineScopeKt.isActive(coroutineScope)) {
                MainCoroutineDispatcher main = Dispatchers.getMain();
                C00581 c00581 = new C00581(this.$pageNumPopup, null);
                this.L$0 = null;
                this.label = 2;
                if (BuildersKt.withContext(main, c00581, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02841) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.pageindicator.PageIndicatorView$onAttachedToWindow$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.pageindicator.PageIndicatorView$onAttachedToWindow$1", f = "PageIndicatorView.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02851 extends SuspendLambda implements e {
        /* synthetic */ boolean Z$0;
        int label;

        public C02851(Continuation<? super C02851> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            C02851 c02851 = PageIndicatorView.this.new C02851(continuation);
            c02851.Z$0 = ((Boolean) obj).booleanValue();
            return c02851;
        }

        @Override // um.e
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            return invoke(((Boolean) obj).booleanValue(), (Continuation<? super n>) obj2);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            boolean z2 = this.Z$0;
            PageIndicatorView pageIndicatorView = PageIndicatorView.this;
            LogTagBuildersKt.info(pageIndicatorView, "change -1 page setting value " + z2 + " " + pageIndicatorView + ". state : " + pageIndicatorView.getState());
            PageIndicatorView.this.minusOnePageEnable = z2;
            PageIndicatorView pageIndicatorView2 = PageIndicatorView.this;
            pageIndicatorView2.updateState(pageIndicatorView2.getState());
            return n.f17980a;
        }

        public final Object invoke(boolean z2, Continuation<? super n> continuation) {
            return ((C02851) create(Boolean.valueOf(z2), continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.pageindicator.PageIndicatorView$onAttachedToWindow$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.pageindicator.PageIndicatorView$onAttachedToWindow$2", f = "PageIndicatorView.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        /* synthetic */ boolean Z$0;
        int label;

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = PageIndicatorView.this.new AnonymousClass2(continuation);
            anonymousClass2.Z$0 = ((Boolean) obj).booleanValue();
            return anonymousClass2;
        }

        @Override // um.e
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            return invoke(((Boolean) obj).booleanValue(), (Continuation<? super n>) obj2);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            boolean z2 = this.Z$0;
            LogTagBuildersKt.info(PageIndicatorView.this, "get white bg flag darkFont=" + z2);
            PageIndicatorView.this.onWhiteBgChanged();
            return n.f17980a;
        }

        public final Object invoke(boolean z2, Continuation<? super n> continuation) {
            return ((AnonymousClass2) create(Boolean.valueOf(z2), continuation)).invokeSuspend(n.f17980a);
        }
    }

    static {
        MAXIMUM_VISIBLE_SIZE = ModelFeature.Companion.isTabletModel() ? 28 : 24;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public PageIndicatorView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.tag = "PageIndicatorView";
        this.markersWithoutCustom = new ArrayList<>();
        this.state = -1;
        this.loading = true;
        this.currentIndex = -1;
        this.markerIconSize = 50;
        this.coverSyncHelper$delegate = k.G(new PageIndicatorView$coverSyncHelper$2(context));
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context.getApplicationContext());
        this.layoutInflater = layoutInflaterFrom;
        View viewInflate = layoutInflaterFrom.inflate(R.layout.page_indicator_linear_layout, (ViewGroup) this, false);
        k.k(viewInflate, "null cannot be cast to non-null type android.widget.LinearLayout");
        this.pageIndicatorView = (LinearLayout) viewInflate;
        this.minusOnePageMarker = generateMarker(3);
        this.plusPageMarker = generateMarker(2);
        this.markerClickListener$delegate = k.G(new PageIndicatorView$markerClickListener$2(this));
        this.windowBounds$delegate = k.G(new PageIndicatorView$windowBounds$2(context));
        this.settingsDataSource$delegate = k.G(new PageIndicatorView$settingsDataSource$2(context));
        this.whiteBgColorUpdater$delegate = k.G(new PageIndicatorView$whiteBgColorUpdater$2(context));
        this.groupingArray = new ArrayList<>(MAXIMUM_VISIBLE_SIZE + 1);
        this.markerIconSize = calculatorMarkerSize();
        addPageIndicatorView();
    }

    private final void addMarkerView(PageIndicatorMarker pageIndicatorMarker, int i6, int i10) {
        int i11;
        int i12 = this.state;
        if (i12 == 0 || i12 == 1 || i12 == 11) {
            int iIntValue = getViewModel().getPageCount().getValue().intValue();
            if (this.existPlusPage) {
                i10--;
                iIntValue--;
            }
            if (this.existMinusOnePage) {
                StringBuilder sbS = android.support.v4.media.e.s("index : ", i6, ", pageCount : ", iIntValue, ", markerSize : ");
                sbS.append(i10);
                LogTagBuildersKt.info(this, sbS.toString());
                i6--;
                iIntValue--;
                i10--;
            }
            i11 = iIntValue;
            i10 = i10;
        } else {
            i11 = i10;
        }
        pageIndicatorMarker.changeColorForBg(this.state);
        if (isGrouping()) {
            int size = this.groupingArray.size();
            int i13 = 0;
            for (int i14 = 0; i14 < size; i14++) {
                Integer num = this.groupingArray.get(i14);
                k.l(num, "groupingArray[idx]");
                int iIntValue2 = num.intValue();
                if (i14 == i6) {
                    i6 = i13;
                    break;
                }
                i13 += iIntValue2;
            }
        }
        pageIndicatorMarker.updateContentDescription(i6 + 1, i11);
        ViewGroup.LayoutParams layoutParams = pageIndicatorMarker.getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
        LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) layoutParams;
        layoutParams2.height = getMarkerIconSize();
        layoutParams2.width = getMarkerIconSize() + getFlexibleGap(i10);
        pageIndicatorMarker.setLayoutParams(layoutParams2);
        pageIndicatorMarker.setMarkerSize(getMarkerIconSize());
        pageIndicatorMarker.setSoundEffectsEnabled(false);
        ViewExtensionKt.removeFromParent(pageIndicatorMarker);
        this.pageIndicatorView.addView(pageIndicatorMarker);
    }

    private final void addPageIndicatorBorderView() {
        if (this.pageIndicatorBorderView != null) {
            return;
        }
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(getContext().getApplicationContext());
        k.l(layoutInflaterFrom, "layoutInflater");
        ImageView imageViewInflatePageIndicatorBorderView = inflatePageIndicatorBorderView(layoutInflaterFrom);
        this.pageIndicatorBorderView = imageViewInflatePageIndicatorBorderView;
        if (imageViewInflatePageIndicatorBorderView != null) {
            imageViewInflatePageIndicatorBorderView.setForegroundGravity(17);
        }
        addView(this.pageIndicatorBorderView);
        setPageIndicatorBorderVisibility(0);
    }

    private final void addPageIndicatorView() {
        this.pageIndicatorView.setGravity(1);
        addView(this.pageIndicatorView);
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0023  */
    private final int calculatorMarkerSize() {
        int i6;
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isTabletModel()) {
            i6 = R.fraction.page_indicator_dot_size_sw_ratio_tablet;
        } else if (companion.isFoldModel()) {
            Context context = getContext();
            k.l(context, "context");
            if (ContextExtensionKt.isMainDisplay(context)) {
                i6 = R.fraction.page_indicator_dot_size_sw_ratio_fold;
            } else {
                i6 = R.fraction.page_indicator_dot_size_sw_ratio;
            }
        } else {
            i6 = R.fraction.page_indicator_dot_size_sw_ratio;
        }
        return (int) getContext().getResources().getFraction(i6, getWindowBounds().getWidth(), 1);
    }

    private final void disableLayoutTransitions() {
        LayoutTransition layoutTransition = this.pageIndicatorView.getLayoutTransition();
        if (layoutTransition == null) {
            layoutTransition = new LayoutTransition();
        }
        layoutTransition.disableTransitionType(2);
        layoutTransition.disableTransitionType(3);
        layoutTransition.disableTransitionType(0);
        layoutTransition.disableTransitionType(1);
        this.pageIndicatorView.setLayoutTransition(layoutTransition);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void drawLayoutWithMarkers() {
        for (int childCount = this.pageIndicatorView.getChildCount() - 1; -1 < childCount; childCount--) {
            if (this.pageIndicatorView.getChildAt(childCount) instanceof PageIndicatorMarker) {
                View childAt = this.pageIndicatorView.getChildAt(childCount);
                k.k(childAt, "null cannot be cast to non-null type com.honeyspace.ui.common.pageindicator.PageIndicatorMarker");
                this.pageIndicatorView.removeView((PageIndicatorMarker) childAt);
            }
        }
        ArrayList<PageIndicatorMarker> markers = getMarkers();
        boolean zNeedFakeMinusOnePageMarker = needFakeMinusOnePageMarker();
        int size = markers.size();
        if (zNeedFakeMinusOnePageMarker) {
            size++;
        }
        if (size <= 1) {
            requestLayout();
            return;
        }
        if (zNeedFakeMinusOnePageMarker) {
            this.minusOnePageMarker.inactivate(false);
            LogTagBuildersKt.info(this, "add minusOnePageMarker");
            addMarkerView(this.minusOnePageMarker, -1, markers.size());
        }
        int size2 = markers.size();
        for (int i6 = 0; i6 < size2; i6++) {
            PageIndicatorMarker pageIndicatorMarker = markers.get(i6);
            k.l(pageIndicatorMarker, "markers[idx]");
            addMarkerView(pageIndicatorMarker, i6, markers.size());
        }
        requestLayout();
    }

    private final void enableLayoutTransitions() {
        n nVar;
        LayoutTransition layoutTransition = this.pageIndicatorView.getLayoutTransition();
        if (layoutTransition != null) {
            nVar = n.f17980a;
        } else {
            layoutTransition = null;
            nVar = null;
        }
        if (nVar == null) {
            layoutTransition = new LayoutTransition();
        }
        if (layoutTransition == null) {
            k.Z("transition");
            throw null;
        }
        layoutTransition.enableTransitionType(2);
        layoutTransition.enableTransitionType(3);
        layoutTransition.enableTransitionType(0);
        layoutTransition.enableTransitionType(1);
        setLayoutTransition(layoutTransition);
    }

    private final PageIndicatorMarker generateMarker(int i6) {
        View viewInflate = LayoutInflater.from(getContext()).inflate(R.layout.page_indicator_marker, (ViewGroup) this.pageIndicatorView, false);
        k.k(viewInflate, "null cannot be cast to non-null type com.honeyspace.ui.common.pageindicator.PageIndicatorMarker");
        PageIndicatorMarker pageIndicatorMarker = (PageIndicatorMarker) viewInflate;
        pageIndicatorMarker.setType(i6);
        pageIndicatorMarker.setRefreshPageIndicatorBorderCallback(new PageIndicatorMarker.PageIndicatorBorderUpdater() { // from class: com.honeyspace.ui.common.pageindicator.PageIndicatorView.generateMarker.1
            @Override // com.honeyspace.ui.common.pageindicator.PageIndicatorMarker.PageIndicatorBorderUpdater
            public void refreshPageIndicatorBorder() {
                if (PageIndicatorView.this.getSupportPageIndicatorBorder()) {
                    PageIndicatorView pageIndicatorView = PageIndicatorView.this;
                    pageIndicatorView.setActiveMarkerForMirroring(pageIndicatorView.currentIndex, false);
                }
            }
        });
        pageIndicatorMarker.setOnClickListener(new e2.a(13, this));
        return pageIndicatorMarker;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void generateMarker$lambda$0(PageIndicatorView pageIndicatorView, View view) {
        k.m(pageIndicatorView, "this$0");
        k.m(view, "view");
        if (view.getAlpha() >= 1.0f && !QuickOptionUtil.Companion.isShowQuickOption()) {
            ArrayList<PageIndicatorMarker> markers = pageIndicatorView.getMarkers();
            if (pageIndicatorView.state == 0 && m.K0(markers, view) == -1 && k.d(view, pageIndicatorView.minusOnePageMarker)) {
                pageIndicatorView.getMarkerClickListener().onMarkerClick(-1);
                return;
            }
            if (pageIndicatorView.state == 11 && m.K0(markers, view) == -1 && k.d(view, pageIndicatorView.minusOnePageMarker)) {
                return;
            }
            if (k.d(view, pageIndicatorView.minusOnePageMarker)) {
                pageIndicatorView.getMarkerClickListener().onMarkerClick(0);
                return;
            }
            if (k.d(view, pageIndicatorView.plusPageMarker)) {
                pageIndicatorView.getMarkerClickListener().onMarkerClick(pageIndicatorView.markerCount + 1);
                return;
            }
            if (!pageIndicatorView.isGrouping()) {
                int clickedIndexForMirroring = pageIndicatorView.getClickedIndexForMirroring(m.K0(markers, view));
                LogTagBuildersKt.info(pageIndicatorView, "click event index : " + clickedIndexForMirroring + ", " + pageIndicatorView);
                pageIndicatorView.getMarkerClickListener().onMarkerClick(clickedIndexForMirroring);
                return;
            }
            int clickedIndexForMirroring2 = pageIndicatorView.getClickedIndexForMirroring(m.K0(markers, view));
            int size = pageIndicatorView.groupingArray.size();
            int i6 = 0;
            for (int i10 = 0; i10 < size; i10++) {
                Integer num = pageIndicatorView.groupingArray.get(i10);
                k.l(num, "groupingArray[idx]");
                int iIntValue = num.intValue();
                if (i10 == clickedIndexForMirroring2) {
                    pageIndicatorView.showPageNumber(pageIndicatorView.state == 1 ? i6 : i6 + 1);
                    clickedIndexForMirroring2 = i6;
                    break;
                }
                i6 += iIntValue;
            }
            pageIndicatorView.getMarkerClickListener().onMarkerClick(clickedIndexForMirroring2);
        }
    }

    private final int getClickedIndexForMirroring(int i6) {
        if (getSupportPageIndicatorBorder()) {
            return (isEvenPageInMinusOnePage(i6) || isOddPageInNotMinusOnePage(i6)) ? i6 - 1 : i6;
        }
        return i6;
    }

    private final Job getCloseJob(o oVar) {
        return BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new C02841(oVar, null), 3, null);
    }

    private final CoverSyncHelper getCoverSyncHelper() {
        return (CoverSyncHelper) this.coverSyncHelper$delegate.getValue();
    }

    private final int getFlexibleGap(int i6) {
        return i6 > 15 ? ((this.markerGap * 14) - ((i6 - 15) * getMarkerIconSize())) / (i6 - 1) : this.markerGap;
    }

    private final int getGroupSizeForMirroring(int i6, int i10) {
        Integer num;
        if (i6 % 2 == 0) {
            num = this.groupingArray.get(this.existMinusOnePage ? i6 - 2 : i6 + 1);
        } else {
            ArrayList<Integer> arrayList = this.groupingArray;
            if (!this.existMinusOnePage) {
                i6--;
            }
            num = arrayList.get(i6);
        }
        k.l(num, "if (idx % VISIBLE_PAGE_S…x else idx - 1]\n        }");
        return num.intValue() + i10;
    }

    private final boolean getIsPreview() {
        return getViewModel().isPreview().getValue().booleanValue();
    }

    private final int getMarginStart(int i6, boolean z2, int i10) {
        if (!z2) {
            i10 = 0;
        }
        return i6 - i10;
    }

    private final MarkerClickListener getMarkerClickListener() {
        return (MarkerClickListener) this.markerClickListener$delegate.getValue();
    }

    /* JADX WARN: Code duplicated, block: B:13:0x001f  */
    /* JADX WARN: Code duplicated, block: B:14:0x0037  */
    private final int getMarkerIconSize() {
        float fraction;
        int i6 = this.state;
        if (i6 == 0) {
            if (ModelFeature.Companion.isTabletModel()) {
                return this.markerIconSize;
            }
            fraction = getContext().getResources().getFraction(R.fraction.page_indicator_dot_size_sw_ratio_tablet_home, getWindowBounds().getWidth(), 1);
        } else if (i6 != 6) {
            if (i6 != 11) {
                return this.markerIconSize;
            }
            if (ModelFeature.Companion.isTabletModel()) {
                return this.markerIconSize;
            }
            fraction = getContext().getResources().getFraction(R.fraction.page_indicator_dot_size_sw_ratio_tablet_home, getWindowBounds().getWidth(), 1);
        } else {
            fraction = this.markerIconSize * STACKED_WIDGET_REDUCE_SIZE_RATIO;
        }
        return (int) fraction;
    }

    private final int getMarkerIndexForMirroring(int i6, int i10, int i11) {
        return (isEvenPageInMinusOnePage(i10) || isOddPageInNotMinusOnePage(i10)) ? i6 + i11 : i6;
    }

    private final ArrayList<PageIndicatorMarker> getMarkers() {
        ArrayList<PageIndicatorMarker> arrayList = new ArrayList<>();
        if (this.existMinusOnePage) {
            LogTagBuildersKt.info(this, "getMarkers existMinusOnePage");
            arrayList.add(this.minusOnePageMarker);
        }
        arrayList.addAll(this.markersWithoutCustom);
        if (this.existPlusPage) {
            LogTagBuildersKt.info(this, "add plus page marker");
            arrayList.add(this.plusPageMarker);
        }
        return arrayList;
    }

    private final boolean getNeedHomeMarker() {
        int i6 = this.state;
        return i6 == 0 || i6 == 1 || i6 == 11;
    }

    private final mm.f getNextMarker(ArrayList<PageIndicatorMarker> arrayList, int i6) {
        int i10;
        int i11 = i6 + 1;
        if (i11 < arrayList.size()) {
            return new mm.f(arrayList.get(i11), Boolean.FALSE);
        }
        return (i6 != arrayList.size() + (-1) || (i10 = i6 + (-1)) < 0) ? new mm.f(null, Boolean.FALSE) : new mm.f(arrayList.get(i10), Boolean.TRUE);
    }

    private final int getNextMarkerIndex(ArrayList<PageIndicatorMarker> arrayList, int i6) {
        int i10;
        int i11 = i6 + 1;
        if (i11 < arrayList.size()) {
            return i11;
        }
        if (i6 != arrayList.size() - 1 || (i10 = i6 - 1) < 0) {
            return -1;
        }
        return i10;
    }

    private final int getNextMarkerWidth(PageIndicatorMarker pageIndicatorMarker, int i6) {
        if (pageIndicatorMarker == null) {
            return 0;
        }
        return pageIndicatorMarker.getWidth() <= 0 ? i6 : pageIndicatorMarker.getWidth();
    }

    private final CommonSettingsDataSource getSettingsDataSource() {
        return (CommonSettingsDataSource) this.settingsDataSource$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean getSupportPageIndicatorBorder() {
        if (!ModelFeature.Companion.isFoldModel() || !getCoverSyncHelper().isCoverMainSyncEnabled()) {
            return false;
        }
        Context context = getContext();
        k.l(context, "context");
        if (!ContextExtensionKt.isMainDisplay(context)) {
            return false;
        }
        int i6 = this.state;
        return i6 == 0 || i6 == 1 || i6 == 2 || i6 == 8 || i6 == 11;
    }

    private final WhiteBgColorUpdater getWhiteBgColorUpdater() {
        return (WhiteBgColorUpdater) this.whiteBgColorUpdater$delegate.getValue();
    }

    private final WindowBounds getWindowBounds() {
        return (WindowBounds) this.windowBounds$delegate.getValue();
    }

    private final ImageView inflatePageIndicatorBorderView(LayoutInflater layoutInflater) {
        View viewInflate = layoutInflater.inflate(this.state != 8 ? R.layout.page_indicator_border : R.layout.page_indicator_border_for_overlay_apps, (ViewGroup) this, false);
        k.k(viewInflate, "null cannot be cast to non-null type android.widget.ImageView");
        return (ImageView) viewInflate;
    }

    private final boolean isEvenPageInMinusOnePage(int i6) {
        return this.existMinusOnePage && i6 % 2 == 0;
    }

    private final boolean isFolderState() {
        int i6 = this.state;
        return i6 == 10 || i6 == 3;
    }

    private final boolean isGrouping() {
        return this.markersWithoutCustom.size() >= MAXIMUM_VISIBLE_SIZE;
    }

    private final boolean isOddPageInNotMinusOnePage(int i6) {
        return !this.existMinusOnePage && i6 % 2 == 1;
    }

    private final boolean needArabicDigits(Locale locale) {
        String language = locale.getLanguage();
        return k.d(language, "ar") || k.d(language, "fa");
    }

    private final boolean needFakeMinusOnePageMarker() {
        int i6;
        LogTagBuildersKt.info(this, "needFakeZeroPageMarker state : " + this.state + ", minusOnePageEnable : " + this.minusOnePageEnable);
        return this.minusOnePageEnable && ((i6 = this.state) == 0 || i6 == 11);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onWhiteBgChanged() {
        ArrayList<PageIndicatorMarker> markers = getMarkers();
        PageIndicatorMarker pageIndicatorMarker = this.minusOnePageMarker;
        if (pageIndicatorMarker != null && !markers.contains(pageIndicatorMarker)) {
            this.minusOnePageMarker.changeColorForBg(this.state);
        }
        Iterator<T> it = markers.iterator();
        while (it.hasNext()) {
            ((PageIndicatorMarker) it.next()).changeColorForBg(this.state);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void setActiveMarkerForMirroring(int i6, boolean z2) {
        ArrayList<PageIndicatorMarker> markers = getMarkers();
        int iUpdateActiveStatusInGrouping = isGrouping() ? updateActiveStatusInGrouping(i6, z2, markers) : updateActiveStatus(i6, z2, markers);
        try {
            if (iUpdateActiveStatusInGrouping == -1) {
                LogTagBuildersKt.info(this, "setActiveMarkerForMirroring() idx is invalid");
                return;
            }
            PageIndicatorMarker pageIndicatorMarker = markers.get(iUpdateActiveStatusInGrouping);
            k.l(pageIndicatorMarker, "markers[idx]");
            PageIndicatorMarker pageIndicatorMarker2 = pageIndicatorMarker;
            mm.f nextMarker = getNextMarker(markers, iUpdateActiveStatusInGrouping);
            if (z2) {
                invalidate();
                this.currentIndex = i6;
            }
            updatePageIndicatorBorder(pageIndicatorMarker2, nextMarker);
        } catch (IndexOutOfBoundsException unused) {
            LogTagBuildersKt.info(this, "setActiveMarkerForMirroring() IndexOutOfBoundsException is occur");
        }
    }

    private final void setPageIndicatorBorderVisibility(int i6) {
        ImageView imageView = this.pageIndicatorBorderView;
        if (imageView == null) {
            LogTagBuildersKt.info(this, "pageIndicatorBorderView is null");
        } else {
            if (imageView == null) {
                return;
            }
            imageView.setVisibility(i6);
        }
    }

    private final void showPageNumber(int i6) {
        i iVar;
        String strValueOf = String.valueOf(i6);
        Locale locale = getContext().getResources().getConfiguration().getLocales().get(0);
        k.l(locale, "context.resources.configuration.locales.get(0)");
        if (needArabicDigits(locale)) {
            strValueOf = NumberFormatter.withLocale(locale).format(Integer.valueOf(i6)).toString();
            k.l(strValueOf, "withLocale(locale).format(number).toString()");
        }
        o oVarG = o.g(this.state == 8 ? new j.f(getContext(), R.style.Theme_AppCompat_DayNight) : getContext(), this.pageIndicatorView, strValueOf);
        LinearLayout linearLayout = this.pageIndicatorView;
        i iVar2 = oVarG.f25204f;
        if (iVar2 != null) {
            iVar2.a();
        }
        if (linearLayout == null) {
            iVar = null;
        } else {
            i iVar3 = new i(oVarG, linearLayout);
            WeakHashMap weakHashMap = y0.f25901a;
            if (n0.b(linearLayout)) {
                linearLayout.getViewTreeObserver().addOnGlobalLayoutListener(iVar3);
            }
            linearLayout.addOnAttachStateChangeListener(iVar3);
            iVar = iVar3;
        }
        oVarG.f25204f = iVar;
        l lVar = oVarG.f25201c;
        k.l(lVar, "pageNumPopup.view");
        ViewGroup.LayoutParams layoutParams = lVar.getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
        layoutParams2.gravity = 81;
        lVar.setLayoutParams(layoutParams2);
        oVarG.h();
        getCloseJob(oVarG);
    }

    private final int updateActiveStatus(int i6, boolean z2, ArrayList<PageIndicatorMarker> arrayList) {
        int size = arrayList.size();
        int nextMarkerIndex = getNextMarkerIndex(arrayList, i6);
        int i10 = -1;
        for (int i11 = 0; i11 < size; i11++) {
            PageIndicatorMarker pageIndicatorMarker = arrayList.get(i11);
            k.l(pageIndicatorMarker, "markers[idx]");
            PageIndicatorMarker pageIndicatorMarker2 = pageIndicatorMarker;
            if (i11 == i6) {
                if (z2) {
                    pageIndicatorMarker2.activate(true);
                }
                i10 = i11;
            } else if (i11 == nextMarkerIndex) {
                if (z2) {
                    pageIndicatorMarker2.activate(true);
                }
            } else if (z2) {
                pageIndicatorMarker2.inactivate(true);
            }
        }
        return i10;
    }

    private final int updateActiveStatusInGrouping(int i6, boolean z2, ArrayList<PageIndicatorMarker> arrayList) {
        int size = arrayList.size();
        int i10 = -1;
        boolean z3 = false;
        int markerIndexForMirroring = 0;
        for (int i11 = 0; i11 < size; i11++) {
            PageIndicatorMarker pageIndicatorMarker = arrayList.get(i11);
            k.l(pageIndicatorMarker, "markers[idx]");
            PageIndicatorMarker pageIndicatorMarker2 = pageIndicatorMarker;
            if (k.d(pageIndicatorMarker2, this.minusOnePageMarker)) {
                if (i6 == 0) {
                    if (z2) {
                        pageIndicatorMarker2.activate(true);
                    }
                    i10 = i11;
                    z3 = true;
                } else if (z2) {
                    pageIndicatorMarker2.inactivate(true);
                }
            } else if (!k.d(pageIndicatorMarker2, this.plusPageMarker)) {
                Integer num = this.groupingArray.get(this.existMinusOnePage ? i11 - 1 : i11);
                k.l(num, "groupingArray[if (existM…nePage) idx - 1 else idx]");
                int groupSizeForMirroring = getGroupSizeForMirroring(i11, num.intValue());
                if (!z3 && i6 - markerIndexForMirroring < groupSizeForMirroring) {
                    if (z2) {
                        pageIndicatorMarker2.activate(true);
                    }
                    i10 = i11;
                    z3 = true;
                } else if (z2) {
                    pageIndicatorMarker2.inactivate(true);
                }
                markerIndexForMirroring = getMarkerIndexForMirroring(markerIndexForMirroring, i11, groupSizeForMirroring);
            } else if (i6 == this.markerCount) {
                if (z2) {
                    pageIndicatorMarker2.activate(true);
                }
                i10 = i11;
                z3 = true;
            } else if (z2) {
                pageIndicatorMarker2.inactivate(true);
            }
        }
        return i10;
    }

    private final void updateBorder(int i6, int i10, int i11, int i12, boolean z2) {
        ImageView imageView = this.pageIndicatorBorderView;
        ViewGroup.LayoutParams layoutParams = imageView != null ? imageView.getLayoutParams() : null;
        k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
        int i13 = getLayoutParams().height;
        if (getResources().getConfiguration().getLayoutDirection() == 1) {
            i6 = (getWidth() - i6) - i10;
        }
        int i14 = i10 + i12;
        int marginStart = getMarginStart(i6, z2, i12);
        if (layoutParams2.width == i14 && layoutParams2.height == i11 && layoutParams2.getMarginStart() == marginStart) {
            return;
        }
        layoutParams2.setMarginStart(marginStart);
        layoutParams2.width = i14;
        layoutParams2.height = i11;
        layoutParams2.topMargin = (i13 - i11) / 2;
        ImageView imageView2 = this.pageIndicatorBorderView;
        if (imageView2 == null) {
            return;
        }
        imageView2.setLayoutParams(layoutParams2);
    }

    private final void updateBorderPositionAndArea(int i6, int i10, int i11, int i12, boolean z2) {
        if (i6 <= 0 || i10 <= 0 || i11 <= 0) {
            return;
        }
        updateBorder(i6, i10, i11, i12, z2);
    }

    private final void updatePageIndicatorBorder(PageIndicatorMarker pageIndicatorMarker, mm.f fVar) {
        if (this.pageIndicatorBorderView == null || pageIndicatorMarker == null) {
            return;
        }
        int width = pageIndicatorMarker.getWidth();
        updateBorderPositionAndArea(pageIndicatorMarker.getLeft(), width, pageIndicatorMarker.getHeight(), getNextMarkerWidth((PageIndicatorMarker) fVar.f17966e, width), ((Boolean) fVar.f17967h).booleanValue());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void updateState$lambda$6(int i6, PageIndicatorView pageIndicatorView) {
        k.m(pageIndicatorView, "this$0");
        TraceUtils.INSTANCE.setTag(android.support.v4.media.e.l("PageIndicator updateState ", i6), new PageIndicatorView$updateState$1$1(pageIndicatorView));
    }

    public final void addPageIndicatorBorder() {
        if (!getSupportPageIndicatorBorder() || getIsPreview()) {
            return;
        }
        addPageIndicatorBorderView();
    }

    public final void changeMarkerColor(boolean z2) {
        Iterator<T> it = getMarkers().iterator();
        while (it.hasNext()) {
            ((PageIndicatorMarker) it.next()).changeColor(z2);
        }
    }

    public final int getCurrentPageValue() {
        return getViewModel().getCurrentPage().getValue().intValue();
    }

    public final boolean getLoading() {
        return this.loading;
    }

    public final int getState() {
        return this.state;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final FastRecyclerViewModel getViewModel() {
        FastRecyclerViewModel fastRecyclerViewModel = this.viewModel;
        if (fastRecyclerViewModel != null) {
            return fastRecyclerViewModel;
        }
        k.Z("viewModel");
        throw null;
    }

    public final void hideCustomMarker(int i6) {
        if (i6 == 2) {
            this.existPlusPage = false;
        } else {
            if (i6 != 3) {
                return;
            }
            this.existMinusOnePage = false;
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.state != 2 && !isFolderState()) {
            FlowKt.launchIn(FlowKt.flowOn(FlowKt.onEach(getSettingsDataSource().getMediaPage(), new C02851(null)), ViewDispatcherProviderKt.getDefaultDispatcher(this)), ViewExtensionKt.getViewScope(this));
        }
        FlowKt.launchIn(FlowKt.onEach(getWhiteBgColorUpdater().getDarkFont(), new AnonymousClass2(null)), ViewExtensionKt.getViewScope(this));
    }

    public final void setActiveMarker(int i6) {
        LogTagBuildersKt.info(this, "setActiveMarker : " + i6);
        if (getSupportPageIndicatorBorder()) {
            setActiveMarkerForMirroring(i6, true);
            return;
        }
        ArrayList<PageIndicatorMarker> markers = getMarkers();
        LogTagBuildersKt.info(this, "markers.size = " + markers.size());
        boolean z2 = !this.loading && this.currentIndex >= 0 && i6 >= 0;
        if (isGrouping()) {
            int size = markers.size();
            boolean z3 = false;
            int i10 = 0;
            for (int i11 = 0; i11 < size; i11++) {
                PageIndicatorMarker pageIndicatorMarker = markers.get(i11);
                k.l(pageIndicatorMarker, "markers[idx]");
                PageIndicatorMarker pageIndicatorMarker2 = pageIndicatorMarker;
                if (k.d(pageIndicatorMarker2, this.minusOnePageMarker)) {
                    if (i6 == 0) {
                        pageIndicatorMarker2.activate(z2);
                        z3 = true;
                    } else {
                        pageIndicatorMarker2.inactivate(z2);
                    }
                } else if (!k.d(pageIndicatorMarker2, this.plusPageMarker)) {
                    Integer num = this.groupingArray.get(this.existMinusOnePage ? i11 - 1 : i11);
                    k.l(num, "groupingArray[if (existM…nePage) idx - 1 else idx]");
                    int iIntValue = num.intValue();
                    if (z3 || ((!this.existMinusOnePage || i6 - i10 > iIntValue) && i6 - i10 >= iIntValue)) {
                        pageIndicatorMarker2.inactivate(z2);
                    } else {
                        pageIndicatorMarker2.activate(z2);
                        z3 = true;
                    }
                    i10 += iIntValue;
                } else if (i6 == this.markerCount + 1) {
                    pageIndicatorMarker2.activate(z2);
                    z3 = true;
                } else {
                    pageIndicatorMarker2.inactivate(z2);
                }
            }
        } else {
            int size2 = markers.size();
            for (int i12 = 0; i12 < size2; i12++) {
                PageIndicatorMarker pageIndicatorMarker3 = markers.get(i12);
                k.l(pageIndicatorMarker3, "markers[index]");
                PageIndicatorMarker pageIndicatorMarker4 = pageIndicatorMarker3;
                if (i12 == i6) {
                    pageIndicatorMarker4.activate(z2);
                    if (this.markerClicked) {
                        announceForAccessibility(pageIndicatorMarker4.getContentDescription());
                        this.markerClicked = false;
                    }
                } else {
                    pageIndicatorMarker4.inactivate(z2);
                }
            }
        }
        this.currentIndex = i6;
        invalidate();
    }

    public final void setHomeMarker(int i6) {
        this.homeIndex = i6;
        if (getNeedHomeMarker()) {
            LogTagBuildersKt.info(this, "setHomeMarker index : " + i6);
            if (!isGrouping()) {
                if (i6 < 0 || i6 >= this.markersWithoutCustom.size()) {
                    return;
                }
                for (PageIndicatorMarker pageIndicatorMarker : this.markersWithoutCustom) {
                    if (pageIndicatorMarker.getType() == 1) {
                        pageIndicatorMarker.setType(0);
                    }
                }
                LogTagBuildersKt.info(this, "setHomeMarker homeIndex : " + i6);
                this.markersWithoutCustom.get(i6).setType(1);
                return;
            }
            int size = this.markersWithoutCustom.size();
            boolean z2 = false;
            int i10 = 0;
            for (int i11 = 0; i11 < size; i11++) {
                PageIndicatorMarker pageIndicatorMarker2 = this.markersWithoutCustom.get(i11);
                k.l(pageIndicatorMarker2, "markersWithoutCustom[idx]");
                PageIndicatorMarker pageIndicatorMarker3 = pageIndicatorMarker2;
                Integer num = this.groupingArray.get(i11);
                k.l(num, "groupingArray[idx]");
                int iIntValue = num.intValue();
                if (!z2 && i6 - i10 < iIntValue) {
                    pageIndicatorMarker3.setType(1);
                    z2 = true;
                } else if (pageIndicatorMarker3.getType() == 1) {
                    pageIndicatorMarker3.setType(0);
                }
                i10 += iIntValue;
            }
        }
    }

    public final void setLoading(boolean z2) {
        this.loading = z2;
    }

    public final void setMarkersCount(int i6) {
        setMarkersCount(i6, !this.loading);
    }

    public final void setState(int i6) {
        this.state = i6;
    }

    public final void setViewModel(FastRecyclerViewModel fastRecyclerViewModel) {
        k.m(fastRecyclerViewModel, "<set-?>");
        this.viewModel = fastRecyclerViewModel;
    }

    public final void showCustomMarker(int i6) {
        if (i6 == 2) {
            this.existPlusPage = true;
            LogTagBuildersKt.info(this, "plusPageMarker : " + this.plusPageMarker);
            return;
        }
        if (i6 != 3) {
            return;
        }
        this.existMinusOnePage = true;
        LogTagBuildersKt.info(this, "minusOnePageMarker : " + this.minusOnePageMarker);
    }

    public final void updateActiveMarker(int i6) {
        if (i6 != 0) {
            setActiveMarker(this.currentIndex);
        }
    }

    public final void updatePlusPageView() {
        setMarkersCount(this.markerCount + 1);
        setActiveMarker(this.markerCount - 1);
    }

    public final void updateState(int i6) {
        LogTagBuildersKt.info(this, "this.state : " + this.state + ", state : " + i6);
        this.state = i6;
        if (isFolderState() || i6 == -1) {
            return;
        }
        post(new q0.n(i6, this));
    }

    private final void setMarkersCount(int i6, boolean z2) {
        LogTagBuildersKt.info(this, "setMarkersCount : " + i6 + ", isAnimated : " + z2 + ", existPlusPage : " + this.existPlusPage);
        if (this.existMinusOnePage) {
            i6--;
        }
        if (this.existPlusPage) {
            i6--;
        }
        if (i6 < 0) {
            return;
        }
        while (i6 > this.markersWithoutCustom.size() && MAXIMUM_VISIBLE_SIZE > this.markersWithoutCustom.size()) {
            if (this.state == 0 && this.markersWithoutCustom.size() == this.homeIndex) {
                this.markersWithoutCustom.add(generateMarker(1));
            } else {
                this.markersWithoutCustom.add(generateMarker(0));
            }
        }
        if (this.markersWithoutCustom.size() > i6) {
            ArrayList<PageIndicatorMarker> arrayList = this.markersWithoutCustom;
            arrayList.subList(i6, arrayList.size()).clear();
        }
        this.groupingArray.clear();
        if (isGrouping()) {
            int i10 = MAXIMUM_VISIBLE_SIZE + 1;
            for (int i11 = 0; i11 < i10; i11++) {
                this.groupingArray.add(0);
            }
            for (int i12 = 0; i12 < i6; i12++) {
                ArrayList<Integer> arrayList2 = this.groupingArray;
                int i13 = MAXIMUM_VISIBLE_SIZE;
                arrayList2.set((i13 - (i12 % i13)) - 1, Integer.valueOf(arrayList2.get((i13 - (i12 % i13)) - 1).intValue() + 1));
            }
        }
        if (z2) {
            enableLayoutTransitions();
            drawLayoutWithMarkers();
            disableLayoutTransitions();
        } else {
            drawLayoutWithMarkers();
        }
        this.markerCount = i6;
        if (ModelFeature.Companion.isFoldModel() && getCoverSyncHelper().isCoverMainSyncEnabled()) {
            Context context = getContext();
            k.l(context, "context");
            if (ContextExtensionKt.isCoverDisplay(context) || ((this.markerCount < 2 && this.state == 8) || (!needFakeMinusOnePageMarker() && this.markerCount < 2 && this.state == 0))) {
                setPageIndicatorBorderVisibility(4);
            } else {
                setPageIndicatorBorderVisibility(0);
            }
        }
    }
}
