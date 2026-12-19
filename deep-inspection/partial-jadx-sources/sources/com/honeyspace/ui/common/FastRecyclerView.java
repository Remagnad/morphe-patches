package com.honeyspace.ui.common;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.database.Observable;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.Trace;
import android.util.AttributeSet;
import android.view.Display;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.animation.AnimationUtils;
import android.view.animation.DecelerateInterpolator;
import androidx.recyclerview.widget.t2;
import com.honeyspace.common.boost.DvfsManager;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneyGeneratedComponentManagerEntryPoint;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceComponentEntryPoint;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.performance.JankWrapper;
import com.honeyspace.common.plugin.PluginContextWrapper;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.DeviceType;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.entity.ModelItemSupplier;
import com.honeyspace.sdk.transition.CloseTarget;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.model.LayoutStyle;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchAction;
import com.honeyspace.ui.common.util.FastRecyclerViewAnimUtil;
import com.honeyspace.ui.common.util.OverScroller;
import dagger.hilt.EntryPoints;
import gi.k;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.concurrent.CancellationException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.v;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.FlowKt;
import mm.n;
import nm.m;
import nm.t;

/* JADX INFO: loaded from: classes2.dex */
public class FastRecyclerView extends ViewGroup implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final int DEBUG_LOG_MAX_SIZE = 5000;
    public static final int DEFAULT_VISIBLE_CELL_LAYOUT_COUNT = 1;
    private static final int DIRECTION_LEFT = 1;
    private static final int DIRECTION_RIGHT = 2;
    public static final int INVALID_PAGE = -1;
    private static final int INVALID_POINTER = -1;
    public static final int MULTI_VISIBLE_CELL_LAYOUT_COUNT = 2;
    private static final int PAGE_SCROLL_MAX_DURATION_MS = 900;
    public static final long RESET_OVERSCROLL_DELAY_MS = 50;
    private static final boolean SCROLL_DEBUG = false;
    private static final int SCROLL_DELTA_MINUS = -1;
    private static final int SCROLL_DELTA_PLUS = 1;
    private static final float SIGNIFICANT_MOVE_THRESHOLD = 0.4f;
    private static final int SNAP_DURATION_NUMBER_FROM_GOOGLE = 5;
    public static final int SYNC_ON_GUIDE_COUNT = 3;
    private static final char TOUCH_LOG_CANCEL = 'C';
    private static final char TOUCH_LOG_DOWN = 'D';
    private static final char TOUCH_LOG_MOVE = 'M';
    private static final char TOUCH_LOG_SCROLL = 'S';
    private static final char TOUCH_LOG_UP = 'U';
    private static final String TRANSLATION_X = "translationX";
    private final mm.d accessibilityUtils$delegate;
    private FastRecyclerViewAdapter<t2> adapter;
    private final boolean allowExtraTranslationX;
    private final boolean allowOverScroll;
    private final int availableHeightForSyncOnGuide;
    private final int availableWidthForSyncOnGuide;
    private final HoneyGeneratedComponentManager<HoneySpaceComponent> componentManager;
    private final mm.d coverSyncHelper$delegate;
    private int currentPage;
    private final FastRecyclerViewDataObserver dataObserver;
    private boolean duringTranslationPageAnim;
    private final mm.d dvfsManager$delegate;
    private boolean firstLayout;
    private int flingThresholdVelocity;
    private FastRecyclerViewModel frViewModel;
    private final String frViewTag;
    private int[] hintPageExtraWidth;
    private final Context homeAppContext;
    private final HoneySpaceComponentEntryPoint honeySpaceComponentEntryPoint;
    private Rect insets;
    private boolean isDragging;
    private boolean isMultiSelectMode;
    private boolean isPageScrolling;
    private final boolean isRtl;
    private boolean isScrolledInDragState;
    private boolean isShowingHintPages;
    private boolean isTracingNow;
    private final um.c isValidCellLayoutRank;
    private final um.c isValidToDrawChild;
    private float lastMotionRemainder;
    private LayoutStyle layoutStyle;
    private int maxScroll;
    private final mm.d maximumVelocity$delegate;
    private int minFlingVelocity;
    private int minScroll;
    private int minSnapVelocity;
    private VelocityTracker moveVelocityTracker;
    private boolean needToUpdateScrollerX;
    private int nextPage;
    private um.a onCurrentPageCallback;
    private ArrayList<um.a> onTransitionEndCallbackCancellable;
    private final mm.d orientationHandler$delegate;
    private Job overScrollEndJob;
    private int[] pageScrolls;
    private int pageSpacing;
    private final int pageSpacingForSyncOnGuide;
    private final mm.d pagingTouchSlop$delegate;
    private final mm.d primaryTouchRecorder$delegate;
    private ObjectAnimator pullingPagesAnim;
    private final mm.d saLogging$delegate;
    private final HoneyScreenManager screenManager;
    private final StringBuffer scrollPosDebug;
    private final mm.d scroller$delegate;
    private boolean supportLoopPage;
    private boolean suppressLayout;
    private SyncOnGuide syncOnGuide;
    private final String syncOnGuideCountKey;
    private float totalMotion;
    private int touchPointerId;
    private final StringBuffer touchPosDebug;
    private final mm.d touchSlop$delegate;
    private final float touchSlopScale;
    private float translateAllPages;
    private float translatePagesOffset;
    private int unboundedScroll;
    private int visibleCount;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    public static abstract class FastRecyclerViewAdapter<T extends t2> implements LogTag {
        public UniversalSwitchAction universalSwitchAction;
        private final String tag = "FastRecyclerViewAdapter";
        private final FastRecyclerViewAdapterDataObservable observable = new FastRecyclerViewAdapterDataObservable();

        public static final class FastRecyclerViewAdapterDataObservable extends Observable<FastRecyclerViewAdapterDataObserver> {
            public final void notifyAddEmptyViewHolder(int i6) {
                ArrayList arrayList = ((Observable) this).mObservers;
                k.l(arrayList, "mObservers");
                Iterator it = m.Q0(arrayList).iterator();
                while (it.hasNext()) {
                    ((FastRecyclerViewAdapterDataObserver) it.next()).onEmptyViewHolderAdded(i6);
                }
            }

            public final void notifyChanged() {
                ArrayList arrayList = ((Observable) this).mObservers;
                k.l(arrayList, "mObservers");
                Iterator it = m.Q0(arrayList).iterator();
                while (it.hasNext()) {
                    ((FastRecyclerViewAdapterDataObserver) it.next()).onChanged();
                }
            }

            public final void notifyPageInserted(int i6) {
                ArrayList arrayList = ((Observable) this).mObservers;
                k.l(arrayList, "mObservers");
                Iterator it = m.Q0(arrayList).iterator();
                while (it.hasNext()) {
                    ((FastRecyclerViewAdapterDataObserver) it.next()).onPageInserted(i6);
                }
            }

            public final void notifyRemoveViewHolder(int i6) {
                ArrayList arrayList = ((Observable) this).mObservers;
                k.l(arrayList, "mObservers");
                Iterator it = m.Q0(arrayList).iterator();
                while (it.hasNext()) {
                    ((FastRecyclerViewAdapterDataObserver) it.next()).onViewHolderRemoved(i6);
                }
            }
        }

        public void addPage(T t10, int i6) {
        }

        public void addRemainHolderItems(T t10, int i6) {
        }

        public void bindEmptyViewHolder(T t10, int i6) {
        }

        public void bindViewHolder(T t10, int i6) {
        }

        public void changePage(int i6, int i10) {
        }

        public void clearPages() {
        }

        public abstract T createViewHolder(ViewGroup viewGroup, int i6);

        public CloseTarget.Value findCloseTarget(ModelItemSupplier modelItemSupplier, an.c cVar) {
            k.m(modelItemSupplier, "targetItem");
            k.m(cVar, "pageList");
            return null;
        }

        public View findViewById(int i6, int i10) {
            return null;
        }

        public abstract int getItemCount();

        public HoneySharedData getSharedData() {
            return null;
        }

        @Override // com.honeyspace.common.log.LogTag
        public String getTag() {
            return this.tag;
        }

        public UniversalSwitchAction getUniversalSwitchAction() {
            UniversalSwitchAction universalSwitchAction = this.universalSwitchAction;
            if (universalSwitchAction != null) {
                return universalSwitchAction;
            }
            k.Z("universalSwitchAction");
            throw null;
        }

        public T getViewHolder(int i6) {
            return null;
        }

        public boolean isPlusCelllayoutHolderView(int i6) {
            return false;
        }

        public final void notifyAddEmptyViewHolder(int i6) {
            this.observable.notifyAddEmptyViewHolder(i6);
        }

        public final void notifyDataSetChanged() {
            this.observable.notifyChanged();
        }

        public final void notifyPageInserted(int i6) {
            this.observable.notifyPageInserted(i6);
        }

        public final void notifyRemoveViewHolder(int i6) {
            this.observable.notifyRemoveViewHolder(i6);
        }

        public void registerAdapterDataObserver(FastRecyclerViewAdapterDataObserver fastRecyclerViewAdapterDataObserver) {
            k.m(fastRecyclerViewAdapterDataObserver, "observer");
            this.observable.registerObserver(fastRecyclerViewAdapterDataObserver);
        }

        public void release() {
        }

        public void removePage(int i6) {
        }

        public void setUniversalSwitchAction(UniversalSwitchAction universalSwitchAction) {
            k.m(universalSwitchAction, "<set-?>");
            this.universalSwitchAction = universalSwitchAction;
        }

        public void unregisterAdapterDataObserver(FastRecyclerViewAdapterDataObserver fastRecyclerViewAdapterDataObserver) {
            k.m(fastRecyclerViewAdapterDataObserver, "observer");
            try {
                this.observable.unregisterObserver(fastRecyclerViewAdapterDataObserver);
            } catch (IllegalStateException e3) {
                LogTagBuildersKt.errorInfo(this, "unregisterAdapterDataObserver IllegalStateException " + e3);
            }
        }

        public void updateItemAccessibility(int i6) {
        }

        public void updateItemForKeyboard(int i6) {
        }

        public void updatePageAccessibility(int i6) {
        }

        public void bindViewHolder(T t10, int i6, boolean z2) {
        }
    }

    public final class FastRecyclerViewDataObserver implements FastRecyclerViewAdapterDataObserver {
        public FastRecyclerViewDataObserver() {
        }

        @Override // com.honeyspace.ui.common.FastRecyclerViewAdapterDataObserver
        public void onChanged() {
            FastRecyclerViewAdapter<t2> adapter = FastRecyclerView.this.getAdapter();
            if (adapter != null) {
                FastRecyclerView fastRecyclerView = FastRecyclerView.this;
                int itemCount = adapter.getItemCount();
                for (int i6 = 0; i6 < itemCount; i6++) {
                    fastRecyclerView.prepareViewHolder(i6);
                }
            }
        }

        @Override // com.honeyspace.ui.common.FastRecyclerViewAdapterDataObserver
        public void onEmptyViewHolderAdded(int i6) {
            FastRecyclerView.this.addEmptyViewHolder(i6);
        }

        @Override // com.honeyspace.ui.common.FastRecyclerViewAdapterDataObserver
        public void onPageInserted(int i6) {
            FastRecyclerView fastRecyclerView;
            FastRecyclerViewAdapter<t2> adapter;
            boolean z2 = false;
            if (i6 == -1) {
                FastRecyclerView fastRecyclerView2 = FastRecyclerView.this;
                t2 t2VarCreateViewHolder$default = FastRecyclerView.createViewHolder$default(fastRecyclerView2, fastRecyclerView2.getPageCount(), false, 2, null);
                if (t2VarCreateViewHolder$default != null && (adapter = (fastRecyclerView = FastRecyclerView.this).getAdapter()) != null) {
                    adapter.bindViewHolder(t2VarCreateViewHolder$default, fastRecyclerView.getPageCount());
                }
                FastRecyclerView.this.requestLayout();
                return;
            }
            if (i6 >= 0 && i6 < FastRecyclerView.this.getChildCount()) {
                z2 = true;
            }
            if (!z2) {
                if (i6 == FastRecyclerView.this.getChildCount()) {
                    FastRecyclerView.this.prepareViewHolder(i6);
                }
            } else {
                int childCount = FastRecyclerView.this.getChildCount() + 1;
                while (i6 < childCount) {
                    FastRecyclerView.this.prepareViewHolder(i6);
                    i6++;
                }
                FastRecyclerView.this.requestLayout();
            }
        }

        @Override // com.honeyspace.ui.common.FastRecyclerViewAdapterDataObserver
        public void onViewHolderRemoved(int i6) {
            FastRecyclerView.removeViewHolder$default(FastRecyclerView.this, i6, false, 2, null);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.FastRecyclerView$isValidCellLayoutRank$1, reason: invalid class name */
    public static final class AnonymousClass1 extends kotlin.jvm.internal.k implements um.c {
        public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

        public AnonymousClass1() {
            super(1);
        }

        public final Boolean invoke(int i6) {
            return Boolean.TRUE;
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            return invoke(((Number) obj).intValue());
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.FastRecyclerView$isValidToDrawChild$1, reason: invalid class name and case insensitive filesystem */
    public static final class C02421 extends kotlin.jvm.internal.k implements um.c {
        public static final C02421 INSTANCE = new C02421();

        public C02421() {
            super(1);
        }

        @Override // um.c
        public final Boolean invoke(View view) {
            k.m(view, "it");
            return Boolean.TRUE;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.FastRecyclerView$observePageMoved$1, reason: invalid class name and case insensitive filesystem */
    public static final class C02431 extends kotlin.jvm.internal.k implements um.c {
        public C02431() {
            super(1);
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((FastRecyclerViewModel.PageMoveInfo) obj);
            return n.f17980a;
        }

        public final void invoke(FastRecyclerViewModel.PageMoveInfo pageMoveInfo) {
            LogTagBuildersKt.info(FastRecyclerView.this, "observePageMoved:  " + pageMoveInfo.getPageRank() + " " + FastRecyclerView.this.currentPage);
            if (pageMoveInfo.getPageRank() != FastRecyclerView.this.currentPage) {
                FastRecyclerView.this.snapToPage(pageMoveInfo.getPageRank(), pageMoveInfo.getAnimationDuration());
                FastRecyclerView.this.insertNavigatePageEventLog(true);
            }
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.FastRecyclerView$onAttachedToWindow$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.FastRecyclerView$onAttachedToWindow$1", f = "FastRecyclerView.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02441 extends SuspendLambda implements um.e {
        /* synthetic */ boolean Z$0;
        int label;

        public C02441(Continuation<? super C02441> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            C02441 c02441 = FastRecyclerView.this.new C02441(continuation);
            c02441.Z$0 = ((Boolean) obj).booleanValue();
            return c02441;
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
            uh.a.l0(obj);
            if (!this.Z$0) {
                FastRecyclerView.this.createSyncOnGuide();
            }
            return n.f17980a;
        }

        public final Object invoke(boolean z2, Continuation<? super n> continuation) {
            return ((C02441) create(Boolean.valueOf(z2), continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.FastRecyclerView$setCurrentPageCallback$1, reason: invalid class name and case insensitive filesystem */
    public static final class C02451 extends kotlin.jvm.internal.k implements um.a {
        public C02451() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m145invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m145invoke() {
            FastRecyclerView fastRecyclerView = FastRecyclerView.this;
            LogTagBuildersKt.info(fastRecyclerView, "setCurrentPageCallback currentPage=" + fastRecyclerView.currentPage);
            FastRecyclerView fastRecyclerView2 = FastRecyclerView.this;
            fastRecyclerView2.snapToPage(fastRecyclerView2.currentPage);
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FastRecyclerView(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6);
        k.m(context, "context");
        this.frViewTag = "FastRecyclerView";
        this.touchPointerId = -1;
        this.touchSlop$delegate = k.G(new FastRecyclerView$touchSlop$2(context));
        this.pagingTouchSlop$delegate = k.G(new FastRecyclerView$pagingTouchSlop$2(context));
        this.maximumVelocity$delegate = k.G(new FastRecyclerView$maximumVelocity$2(context));
        this.touchSlopScale = 1.0f;
        this.primaryTouchRecorder$delegate = k.G(FastRecyclerView$primaryTouchRecorder$2.INSTANCE);
        this.nextPage = -1;
        this.firstLayout = true;
        this.isRtl = getResources().getConfiguration().getLayoutDirection() == 1;
        this.orientationHandler$delegate = k.G(new FastRecyclerView$orientationHandler$2(this));
        this.dataObserver = new FastRecyclerViewDataObserver();
        this.scroller$delegate = k.G(new FastRecyclerView$scroller$2(context, this));
        this.insets = new Rect();
        this.visibleCount = 1;
        this.hintPageExtraWidth = new int[2];
        this.isValidToDrawChild = C02421.INSTANCE;
        this.isValidCellLayoutRank = AnonymousClass1.INSTANCE;
        PluginContextWrapper pluginContextWrapper = context instanceof PluginContextWrapper ? (PluginContextWrapper) context : null;
        Context applicationContext = (pluginContextWrapper == null || (applicationContext = pluginContextWrapper.getHomeAppContext()) == null) ? context.getApplicationContext() : applicationContext;
        this.homeAppContext = applicationContext;
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeySpaceComponent = ((HoneyGeneratedComponentManagerEntryPoint) EntryPoints.get(applicationContext, HoneyGeneratedComponentManagerEntryPoint.class)).getHoneySpaceComponent();
        this.componentManager = honeySpaceComponent;
        Display display = context.getDisplay();
        Object obj = EntryPoints.get(honeySpaceComponent.generatedComponent(display != null ? display.getDisplayId() : 0), HoneySpaceComponentEntryPoint.class);
        k.l(obj, "get(\n        componentMa…ryPoint::class.java\n    )");
        HoneySpaceComponentEntryPoint honeySpaceComponentEntryPoint = (HoneySpaceComponentEntryPoint) obj;
        this.honeySpaceComponentEntryPoint = honeySpaceComponentEntryPoint;
        this.dvfsManager$delegate = k.G(new FastRecyclerView$dvfsManager$2(context));
        this.layoutStyle = new LayoutStyle(context);
        this.frViewModel = new FastRecyclerViewModel(honeySpaceComponentEntryPoint.getPreferenceDataSource(), honeySpaceComponentEntryPoint.getDeviceStatusSource(), honeySpaceComponentEntryPoint.getCoverSyncHelper(), honeySpaceComponentEntryPoint.getHoneyScreenManager(), ViewExtensionKt.getViewScope(this));
        this.allowOverScroll = true;
        this.coverSyncHelper$delegate = k.G(new FastRecyclerView$coverSyncHelper$2(context));
        this.onTransitionEndCallbackCancellable = new ArrayList<>();
        this.screenManager = ScreenManagerUtil.INSTANCE.getScreenManager(context);
        this.allowExtraTranslationX = true;
        this.touchPosDebug = new StringBuffer();
        this.scrollPosDebug = new StringBuffer();
        this.syncOnGuideCountKey = "";
        this.availableWidthForSyncOnGuide = getWidth();
        this.availableHeightForSyncOnGuide = getHeight();
        this.pageSpacingForSyncOnGuide = getPageSpacing();
        this.saLogging$delegate = k.G(new FastRecyclerView$saLogging$2(context));
        this.accessibilityUtils$delegate = k.G(new FastRecyclerView$accessibilityUtils$2(context));
        this.minFlingVelocity = getResources().getDimensionPixelSize(R.dimen.min_fling_velocity);
        this.minSnapVelocity = getResources().getDimensionPixelSize(R.dimen.min_page_snap_velocity);
        this.frViewModel.setPageSnapAnimationDuration(getResources().getInteger(R.integer.config_pageSnapAnimationDuration));
        this.flingThresholdVelocity = getResources().getDimensionPixelSize(R.dimen.fling_threshold_velocity);
        this.translatePagesOffset = getResources().getDimensionPixelSize(R.dimen.pulling_pages_offset);
        setClipChildren(false);
        setClipToPadding(false);
        this.visibleCount = getSupportCoverSyncPage() ? 2 : 1;
        LogTagBuildersKt.info(this, "coverMainSync:  " + getSupportCoverSyncPage());
        applyInsets();
    }

    private final void abortScrollerAnimation(boolean z2) {
        LogTagBuildersKt.info(this, "abortScrollerAnimation() resetNextPage: " + z2);
        getScroller().abortAnimation();
        updateCellLayoutAlpha(false);
        if (z2) {
            this.nextPage = -1;
        }
    }

    private final void addMovementForVelocity(MotionEvent motionEvent) {
        if (this.moveVelocityTracker == null) {
            this.moveVelocityTracker = VelocityTracker.obtain();
        }
        VelocityTracker velocityTracker = this.moveVelocityTracker;
        if (velocityTracker != null) {
            velocityTracker.addMovement(motionEvent);
        }
    }

    private final void animateTranslationPage(boolean z2, View view, float f10, float f11, boolean z3) {
        animateTranslationPage(view, f10, f11, z2 ? 200L : 0L, z3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void animateTranslationPage$lambda$30$lambda$27(float f10, v vVar, FastRecyclerView fastRecyclerView, ValueAnimator valueAnimator) {
        k.m(vVar, "$isInvalidated");
        k.m(fastRecyclerView, "this$0");
        if (k.d(valueAnimator.getAnimatedValue(), Float.valueOf(f10)) || vVar.f16615e) {
            return;
        }
        fastRecyclerView.invalidate();
        vVar.f16615e = true;
    }

    private final int computeMaxScroll() {
        if (getChildCount() > 0) {
            return getScrollForPage(this.isRtl ? 0 : getChildCount() - 1);
        }
        return 0;
    }

    private final int computeMinScroll() {
        return 0;
    }

    private final boolean computeScrollHelper() {
        if (getScroller().computeScrollOffset()) {
            if (getOrientationHandler().getPrimaryScroll(this) != getScroller().getCurrX() || this.unboundedScroll != getScroller().getCurrX()) {
                scrollToWithOverScroll(getScroller().getCurrX());
            }
            invalidate();
            return true;
        }
        int i6 = this.nextPage;
        if (i6 != -1) {
            if (this.isDragging && this.pullingPagesAnim == null) {
                updateDragPageBackgroundAlpha(this.currentPage, validateNewPage(i6));
                showHintPages(false);
            }
            this.currentPage = validateNewPage(this.nextPage);
            onEndPageScrolling();
            if (getSupportInfiniteLoop() && !isScrollingForLooping()) {
                resetScroll();
            }
            this.nextPage = -1;
            this.frViewModel.updateCurrentPage(getNextPage());
            if (!isScrolling()) {
                updateCellLayoutAlpha(false);
            }
            announcePageInfo(false, true);
            printScrollPosLog();
        }
        if (DeviceType.Companion.getIS_DEBUG_DEVICE() && this.isTracingNow) {
            this.isTracingNow = false;
            Trace.endAsyncSection(android.support.v4.media.e.q("[HS] PageSwipe::", getTag()), getScroller().hashCode());
        }
        return false;
    }

    private final void createSyncOnGuideView() {
        LogTagBuildersKt.info(this, getTag() + ".createSyncOnGuideView() childCount: " + getChildCount());
        if (getChildCount() > 1) {
            CoverSyncHelper coverSyncHelper = getCoverSyncHelper();
            Context context = getContext();
            k.l(context, "context");
            coverSyncHelper.setSyncOnGuideCount(context, getSyncOnGuideCountKey(), 3);
            SyncOnGuide syncOnGuide = this.syncOnGuide;
            if (syncOnGuide != null) {
                syncOnGuide.removeViewFromParent();
            }
            this.syncOnGuide = null;
            return;
        }
        Context context2 = getContext();
        k.l(context2, "context");
        if (ContextExtensionKt.isCoverDisplay(context2)) {
            SyncOnGuide syncOnGuide2 = this.syncOnGuide;
            if (syncOnGuide2 != null) {
                syncOnGuide2.removeViewFromParent();
            }
            this.syncOnGuide = null;
            return;
        }
        if (this.syncOnGuide == null) {
            this.syncOnGuide = new SyncOnGuide();
        }
        SyncOnGuide syncOnGuide3 = this.syncOnGuide;
        if (syncOnGuide3 != null) {
            ViewParent parent = getParent();
            syncOnGuide3.createView(parent instanceof ViewGroup ? (ViewGroup) parent : null, getSyncOnGuideCountKey());
            Rect rect = new Rect();
            rect.set(getPaddingLeft(), getPaddingTop(), getPaddingRight(), getPaddingBottom());
            syncOnGuide3.updateView(getAvailableWidthForSyncOnGuide(), getAvailableHeightForSyncOnGuide(), rect, getPageSpacingForSyncOnGuide(), getTopMarginForSyncOnGuide());
            syncOnGuide3.changeSyncOnGuideVisibility(8);
        }
    }

    public static /* synthetic */ t2 createViewHolder$default(FastRecyclerView fastRecyclerView, int i6, boolean z2, int i10, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: createViewHolder");
        }
        if ((i10 & 2) != 0) {
            z2 = false;
        }
        return fastRecyclerView.createViewHolder(i6, z2);
    }

    private final float distanceInfluenceForSnapDuration(float f10) {
        return (float) Math.sin((f10 - 0.5f) * 0.4712389f);
    }

    private final int ensureWithinScrollBounds(int i6) {
        int scrollForPage;
        int i10 = !this.isRtl ? 1 : -1;
        int scrollForPage2 = getScrollForPage(i6);
        while (scrollForPage2 < this.minScroll) {
            i6 += i10;
            int scrollForPage3 = getScrollForPage(i6);
            if (scrollForPage3 <= scrollForPage2) {
                scrollForPage2 = scrollForPage3;
                break;
            }
            scrollForPage2 = scrollForPage3;
        }
        while (scrollForPage2 > this.maxScroll && (scrollForPage = getScrollForPage((i6 = i6 - i10))) < scrollForPage2) {
            scrollForPage2 = scrollForPage;
        }
        return i6;
    }

    private final AccessibilityUtils getAccessibilityUtils() {
        return (AccessibilityUtils) this.accessibilityUtils$delegate.getValue();
    }

    private final int getBottomScrollOffset() {
        return 0;
    }

    private final int getChildOffset(int i6) {
        View pageAt;
        if (i6 < 0 || i6 > getChildCount() - 1 || (pageAt = getPageAt(i6)) == null) {
            return 0;
        }
        return getOrientationHandler().getChildStart(pageAt);
    }

    private final int getChildOffsetForLooping(int i6) {
        View childAt;
        if (!getSupportInfiniteLoop() || (childAt = getChildAt(i6)) == null) {
            return 0;
        }
        return (int) childAt.getTranslationX();
    }

    private final int getChildVisibleSize(int i6) {
        View pageAt = getPageAt(i6);
        if (pageAt != null) {
            return pageAt.getWidth();
        }
        return 0;
    }

    private final CoverSyncHelper getCoverSyncHelper() {
        return (CoverSyncHelper) this.coverSyncHelper$delegate.getValue();
    }

    private final int getDestinationPage() {
        return getDestinationPage(getOrientationHandler().getPrimaryScroll(this));
    }

    private final int getDisplacementFromScreenCenter(int i6, int i10) {
        return ((getChildOffset(i6) + (Math.round(getChildVisibleSize(i6)) / 2)) + getChildOffsetForLooping(i6)) - i10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final DvfsManager getDvfsManager() {
        return (DvfsManager) this.dvfsManager$delegate.getValue();
    }

    private final float getHintPageWidth() {
        return this.layoutStyle.getLayoutInfo().getHintPageWidth() + (this.visibleCount > 1 ? 0 : this.layoutStyle.getLayoutInfo().getHintPageWidthPadding());
    }

    private final int getMaximumVelocity() {
        return ((Number) this.maximumVelocity$delegate.getValue()).intValue();
    }

    private final PortraitPagedViewHandler getOrientationHandler() {
        return (PortraitPagedViewHandler) this.orientationHandler$delegate.getValue();
    }

    private final View getPageAt(int i6) {
        if (getChildCount() <= i6) {
            return null;
        }
        try {
            return getChildAt(i6);
        } catch (NullPointerException e3) {
            throw new IllegalStateException("getPageAt e: " + e3 + ", index: " + i6 + ", pageCount: " + getPageCount());
        }
    }

    private final int getPageExtraGap() {
        if (this.visibleCount > 1) {
            return 0;
        }
        return this.pageSpacing - getPaddingLeft();
    }

    private final int getPageNearestToCenterOfMultiScreen(int i6) {
        View pageAt;
        int childCount = getChildCount();
        int i10 = Integer.MAX_VALUE;
        int i11 = -1;
        for (int i12 = 0; i12 < childCount; i12++) {
            if (isScrollCandidatePage(i12)) {
                int iAbs = Math.abs((getChildOffset(i12) + ((this.isRtl || (pageAt = getPageAt(i12)) == null) ? 0 : pageAt.getWidth())) - i6);
                if (iAbs < i10) {
                    i11 = i12;
                    i10 = iAbs;
                }
            }
        }
        return i11;
    }

    private final int getPageNearestToCenterOfScreen(int i6) {
        return this.visibleCount > 1 ? getPageNearestToCenterOfMultiScreen(getScreenCenter(i6)) : getPageNearestToCenterOfSingleScreen(getScreenCenter(i6));
    }

    private final int getPageNearestToCenterOfSingleScreen(int i6) {
        int childCount = getChildCount();
        int i10 = Integer.MAX_VALUE;
        int i11 = -1;
        for (int i12 = 0; i12 < childCount; i12++) {
            int iAbs = Math.abs(getDisplacementFromScreenCenter(i12, i6));
            if (iAbs < i10) {
                i11 = i12;
                i10 = iAbs;
            }
        }
        return i11;
    }

    private final boolean getPageScrolls(int[] iArr, boolean z2) {
        int childCount = getChildCount();
        int i6 = this.isRtl ? -1 : 1;
        int centerForPage = getOrientationHandler().getCenterForPage(this, this.insets);
        int scrollOffsetStart = getOrientationHandler().getScrollOffsetStart(this, this.insets) + getBottomScrollOffset();
        int scrollOffsetEnd = getOrientationHandler().getScrollOffsetEnd(this, this.insets) + getBottomScrollOffset();
        boolean z3 = false;
        Iterator it = (this.isRtl ? new an.a(childCount - 1, 0, -1) : k9.c.X0(0, childCount)).iterator();
        int childGap = scrollOffsetStart;
        while (((an.b) it).f538i) {
            int iA = ((t) it).a();
            View pageAt = getPageAt(iA);
            if (pageAt != null && pageAt.getVisibility() != 8) {
                PortraitPagedViewHandler.ChildBounds childBounds = getOrientationHandler().getChildBounds(pageAt, childGap, centerForPage, z2);
                int primaryDimension = childBounds.getPrimaryDimension();
                int iMax = Math.max(this.minScroll, this.isRtl ? childBounds.getChildPrimaryEnd() - scrollOffsetEnd : childGap - scrollOffsetStart);
                if (iArr[iA] != iMax) {
                    iArr[iA] = iMax;
                    z3 = true;
                }
                childGap += getChildGap(iA, iA + i6) + ((int) (getChildScaleX() * primaryDimension)) + this.pageSpacing;
            }
        }
        return z3;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int getPageSnapDuration() {
        return this.frViewModel.getPageSnapAnimationDuration();
    }

    private final int getPagingTouchSlop() {
        return ((Number) this.pagingTouchSlop$delegate.getValue()).intValue();
    }

    private final float getPrimaryDirection(float f10, float f11) {
        return f10;
    }

    private final TouchPointRecorder getPrimaryTouchRecorder() {
        return (TouchPointRecorder) this.primaryTouchRecorder$delegate.getValue();
    }

    private final int getScreenCenter(int i6) {
        float scaleX = getScaleX();
        float pivotX = getPivotX();
        return Math.round((((getWidth() / 2.0f) - pivotX) / scaleX) + i6 + pivotX);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int getSnapToFinalPage(boolean z2, int i6) {
        int i10;
        if (z2) {
            return this.currentPage;
        }
        boolean z3 = true;
        if (this.visibleCount > 1) {
            int childCount = getChildCount() - this.visibleCount;
            int nextPage = (this.visibleCount * i6) + getNextPage();
            int i11 = this.currentPage;
            if ((i11 != 0 || i6 != -1) && (i11 != childCount || i6 != 1)) {
                z3 = false;
            }
            if (z3) {
                if (getSupportInfiniteLoop()) {
                    i10 = this.visibleCount;
                    i6 *= i10;
                } else {
                    i6 = 0;
                }
            } else if (isNeedScrollDeltaWeight(nextPage, childCount)) {
                i10 = this.visibleCount;
                i6 *= i10;
            }
        }
        StringBuilder sbS = android.support.v4.media.e.s("getSnapToFinalPage() currentPage: ", this.currentPage, ", getNextPage(): ", getNextPage(), ", scrollDelta: ");
        sbS.append(i6);
        LogTagBuildersKt.info(this, sbS.toString());
        if (!getSupportInfiniteLoop()) {
            return getNextPage() + i6;
        }
        int nextPage2 = getNextPage() + i6;
        int childCount2 = getChildCount();
        int i12 = nextPage2 % childCount2;
        return i12 + (childCount2 & (((i12 ^ childCount2) & ((-i12) | i12)) >> 31));
    }

    private final int getSnapToPageChildOffsetForLooping(int i6, int i10) {
        if (!getSupportInfiniteLoop()) {
            return 0;
        }
        View pageAt = getPageAt(i6);
        int translationX = pageAt != null ? (int) pageAt.getTranslationX() : 0;
        int scrollForPage = this.isRtl ? getScrollForPage((getChildCount() - 1) - this.visibleCount) : getScrollForPage(1);
        if (scrollForPage == 0) {
            return translationX;
        }
        int childCount = getChildCount() * scrollForPage;
        if (i10 == (this.isRtl ? 1 : 2)) {
            int childCount2 = getChildCount();
            int i11 = this.visibleCount;
            if (i6 == childCount2 - i11) {
                int childCount3 = ((i6 + i11) / getChildCount()) * childCount;
                if (this.isRtl) {
                    childCount3 = -childCount3;
                }
                return translationX + childCount3;
            }
        }
        if (i10 != (this.isRtl ? 2 : 1) || i6 != 0) {
            return translationX;
        }
        int i12 = i6 - this.visibleCount;
        int childCount4 = getChildCount();
        int i13 = i12 / childCount4;
        if ((i12 ^ childCount4) < 0 && childCount4 * i13 != i12) {
            i13--;
        }
        int i14 = i13 * childCount;
        if (this.isRtl) {
            i14 = -i14;
        }
        return translationX + i14;
    }

    private final boolean getSupportInfiniteLoop() {
        return getSupportLoopPage() && getChildCount() >= 2;
    }

    private final int getTouchSlop() {
        return ((Number) this.touchSlop$delegate.getValue()).intValue();
    }

    private final float getTranslationToPullPage(int i6) {
        if (i6 < getPageCount() && this.currentPage + 1 <= i6) {
            return -this.translatePagesOffset;
        }
        int i10 = this.currentPage;
        if (i6 >= i10 || i10 <= 0) {
            return 0.0f;
        }
        return this.translatePagesOffset;
    }

    private final void infoCompat(String str) {
    }

    private final void initTouchPoint(MotionEvent motionEvent) {
        getPrimaryTouchRecorder().setFirst(motionEvent.getX(), motionEvent.getY());
        this.touchPointerId = motionEvent.getPointerId(0);
        this.totalMotion = 0.0f;
        this.lastMotionRemainder = 0.0f;
    }

    private final boolean isNeedScrollDeltaWeight(int i6, int i10) {
        return i6 <= i10 && isCandidatePage(i6);
    }

    private final boolean isSignificantMove(float f10, int i6) {
        return f10 > ((float) i6) * 0.4f;
    }

    private final boolean isTranslatedPages() {
        if (this.translateAllPages == 0.0f) {
            return !((getTranslationX() > 0.0f ? 1 : (getTranslationX() == 0.0f ? 0 : -1)) == 0);
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void observePageMoved$lambda$5(um.c cVar, Object obj) {
        k.m(cVar, "$tmp0");
        cVar.invoke(obj);
    }

    private final void overScroll(int i6) {
        if (i6 == 0) {
            return;
        }
        resetTransitionEffect();
        if (this.isDragging) {
            LogTagBuildersKt.info(this, "overScroll() return by isDragging, amount: " + i6);
            return;
        }
        if (this.overScrollEndJob != null) {
            postResetOverScroll();
        }
        float measuredWidth = i6 / getMeasuredWidth();
        FastRecyclerViewAnimUtil fastRecyclerViewAnimUtil = FastRecyclerViewAnimUtil.INSTANCE;
        float fMax = Math.max(0.96f, 1.0f - ((fastRecyclerViewAnimUtil.getSINE_IN_OUT_70().getInterpolation(Math.abs(measuredWidth / 8.0f)) * 0.1f) / fastRecyclerViewAnimUtil.maxOverScroll()));
        setPivotX(getMeasuredWidth() / 2.0f);
        setPivotY(getMeasuredHeight() / 2.0f);
        setScaleX(fMax);
        setScaleY(fMax);
        setAlpha(Math.max(Math.min(1.0f, 1.0f - Math.abs(measuredWidth / 3.0f)), 0.7f));
    }

    private final boolean pageScrollsInitialized() {
        int[] iArr = this.pageScrolls;
        return iArr != null && iArr.length == getChildCount();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void prepareViewHolder(int i6) {
        FastRecyclerViewAdapter<t2> fastRecyclerViewAdapter;
        t2 viewHolder = getViewHolder(i6);
        if (viewHolder == null) {
            viewHolder = createViewHolder$default(this, i6, false, 2, null);
        }
        if (viewHolder == null || (fastRecyclerViewAdapter = this.adapter) == null) {
            return;
        }
        fastRecyclerViewAdapter.bindViewHolder(viewHolder, i6);
    }

    private final void printScrollPosLog() {
        LogTagBuildersKt.info(this, "Scroll Pos(" + getTag() + ") : " + ((Object) this.scrollPosDebug) + "End");
        this.scrollPosDebug.setLength(0);
    }

    private final void printTouchPosLog() {
        LogTagBuildersKt.info(this, "Touch Pos(" + getTag() + ") : " + ((Object) this.touchPosDebug) + "End");
        this.touchPosDebug.setLength(0);
    }

    private final void processDownMotionEvent(MotionEvent motionEvent) {
        if (!getScroller().isFinished()) {
            cancelTransitionEndCallbackCancellable();
            abortScrollerAnimation(false);
            getDvfsManager().boostPageSwipe();
        }
        this.touchPointerId = motionEvent.getPointerId(0);
        this.lastMotionRemainder = 0.0f;
        updateTouchPosLog(TOUCH_LOG_DOWN, "(" + ((int) motionEvent.getX()) + ", " + AnimationUtils.currentAnimationTimeMillis() + ")");
    }

    private final void removeViewHolder(int i6, boolean z2) {
        t2 viewHolder = getViewHolder(i6);
        if (viewHolder != null) {
            LogTagBuildersKt.info(this, "removeViewHolder removePage: " + i6 + " currentPage: " + this.currentPage);
            if (z2) {
                snapToPageForRemoveView(i6);
            }
            View view = viewHolder.itemView;
            k.l(view, "it.itemView");
            ViewExtensionKt.removeFromParent(view);
            FastRecyclerViewAdapter<t2> fastRecyclerViewAdapter = this.adapter;
            if (fastRecyclerViewAdapter != null) {
                fastRecyclerViewAdapter.removePage(i6);
            }
            postResetOverScroll();
        }
    }

    public static /* synthetic */ void removeViewHolder$default(FastRecyclerView fastRecyclerView, int i6, boolean z2, int i10, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: removeViewHolder");
        }
        if ((i10 & 2) != 0) {
            z2 = true;
        }
        fastRecyclerView.removeViewHolder(i6, z2);
    }

    private final void resetOverScroll() {
        resetTransitionEffect();
        overScroll(0);
    }

    private final void resetPulledPages() {
        this.translateAllPages = 0.0f;
        setTranslationX(0.0f);
    }

    private final void resetTouchState() {
        VelocityTracker velocityTracker = this.moveVelocityTracker;
        if (velocityTracker != null) {
            if (velocityTracker != null) {
                velocityTracker.clear();
            }
            VelocityTracker velocityTracker2 = this.moveVelocityTracker;
            if (velocityTracker2 != null) {
                velocityTracker2.recycle();
            }
            this.moveVelocityTracker = null;
        }
        this.isPageScrolling = false;
        getPrimaryTouchRecorder().clear();
    }

    private final void scrollBy(int i6) {
        scrollToWithOverScroll(this.unboundedScroll + i6);
    }

    private final void scrollToWithLooping(int i6) {
        float childCount;
        float childCount2;
        int scrollForPage = this.isRtl ? getScrollForPage((getChildCount() - 1) - this.visibleCount) : getScrollForPage(1);
        if (scrollForPage == 0) {
            super.scrollTo(i6, 0);
            return;
        }
        int childCount3 = this.isRtl ? ((getChildCount() - this.visibleCount) * scrollForPage) - this.unboundedScroll : this.unboundedScroll;
        int childCount4 = getChildCount() * scrollForPage;
        int i10 = childCount3 / scrollForPage;
        if (childCount3 < 0) {
            i10 += this.visibleCount - 1;
        }
        int i11 = this.visibleCount;
        if (childCount3 < 0) {
            i11 = -i11;
        }
        int i12 = i11 + i10;
        if (i10 >= 0) {
            childCount = (i10 / getChildCount()) * childCount4;
        } else {
            int childCount5 = getChildCount();
            int i13 = i10 / childCount5;
            if ((i10 ^ childCount5) < 0 && childCount5 * i13 != i10) {
                i13--;
            }
            childCount = i13 * childCount4;
        }
        int childCount6 = getChildCount();
        int i14 = i10 % childCount6;
        View childAt = getChildAt(i14 + (childCount6 & (((i14 ^ childCount6) & ((-i14) | i14)) >> 31)));
        if (childAt != null) {
            if (this.isRtl) {
                childCount = -childCount;
            }
            childAt.setTranslationX(childCount);
        }
        if (i12 >= 0) {
            childCount2 = (i12 / getChildCount()) * childCount4;
        } else {
            int childCount7 = getChildCount();
            int i15 = i12 / childCount7;
            if ((i12 ^ childCount7) < 0 && childCount7 * i15 != i12) {
                i15--;
            }
            childCount2 = i15 * childCount4;
        }
        int childCount8 = getChildCount();
        int i16 = i12 % childCount8;
        View childAt2 = getChildAt(i16 + (childCount8 & (((i16 ^ childCount8) & ((-i16) | i16)) >> 31)));
        if (childAt2 != null) {
            if (this.isRtl) {
                childCount2 = -childCount2;
            }
            childAt2.setTranslationX(childCount2);
        }
        super.scrollTo(i6, 0);
    }

    private final void scrollToWithOverScroll(int i6) {
        infoCompat(android.support.v4.media.e.l("scroll distance ", i6));
        this.unboundedScroll = i6;
        if (getSupportInfiniteLoop()) {
            scrollToWithLooping(i6);
            return;
        }
        boolean z2 = this.isRtl;
        boolean z3 = true;
        boolean z9 = !z2 ? i6 >= this.minScroll : i6 <= this.maxScroll;
        if (!z2 ? i6 <= this.maxScroll : i6 >= this.minScroll) {
            z3 = false;
        }
        if (z9) {
            super.scrollTo(z2 ? this.maxScroll : this.minScroll, 0);
            if (getAllowOverScroll()) {
                overScroll(i6 - (this.isRtl ? this.maxScroll : this.minScroll));
            }
        } else if (z3) {
            super.scrollTo(z2 ? this.minScroll : this.maxScroll, 0);
            if (getAllowOverScroll()) {
                overScroll(i6 - (this.isRtl ? this.minScroll : this.maxScroll));
            }
        } else {
            cancelOverScrollEndJob();
            resetOverScroll();
            super.scrollTo(i6, 0);
        }
        updateScrollPosLog();
    }

    private final void setChildLayout(View view, int i6, int i10, int i11, int i12, int i13, int i14) {
        if (getSupportCoverSyncPage()) {
            setChildLayoutInMultiCellLayout(view, i11, i6, i10, i12, i14);
        } else {
            setChildLayoutInSingleCellLayout(view, i6, i11, i12, i13, i14);
        }
    }

    private final void setExtraTranslationXToScaledChildren(float f10) {
        boolean z2;
        if (isGridState()) {
            z2 = false;
        } else if (!needToResetTranslationX()) {
            return;
        } else {
            z2 = true;
        }
        if (getChildCount() <= 0) {
            return;
        }
        int measuredWidth = getChildAt(0).getMeasuredWidth();
        int paddingLeft = z2 ? 0 : ((measuredWidth - ((int) (measuredWidth * f10))) + (getPaddingLeft() - getPageSpacing())) / 2;
        int childCount = getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            getChildAt(i6).setTranslationX(paddingLeft);
        }
    }

    private final void setHintPageTranslation() {
        int iMax = Math.max(Math.min(this.nextPage - 1, this.currentPage - 1), 0);
        int i6 = this.nextPage;
        int i10 = this.visibleCount;
        int iMin = Math.min(Math.max(i6 + i10, this.currentPage + i10), getChildCount() - 1);
        float hintPageWidth = this.isRtl ? -getHintPageWidth() : getHintPageWidth();
        if (iMax > iMin) {
            return;
        }
        while (true) {
            View childAt = getChildAt(iMax);
            if (childAt != null) {
                int i11 = this.nextPage;
                if (iMax == i11 - 1) {
                    childAt.setTranslationX(this.hintPageExtraWidth[0] + hintPageWidth);
                } else if (iMax == i11 + this.visibleCount) {
                    childAt.setTranslationX((-hintPageWidth) - this.hintPageExtraWidth[1]);
                } else {
                    childAt.setTranslationX(0.0f);
                }
            }
            if (iMax == iMin) {
                return;
            } else {
                iMax++;
            }
        }
    }

    private final void setHintPagesExtraWidth() {
        int pageExtraGap = getPageExtraGap();
        if (!this.layoutStyle.isLandscape()) {
            int[] iArr = this.hintPageExtraWidth;
            iArr[0] = 0;
            iArr[1] = 0;
        } else {
            int[] iArr2 = this.hintPageExtraWidth;
            Rect rect = this.insets;
            iArr2[0] = pageExtraGap - rect.left;
            iArr2[1] = pageExtraGap - rect.right;
        }
    }

    private final boolean setPageScrolls() {
        boolean z2;
        int[] iArr = this.pageScrolls;
        if (pageScrollsInitialized()) {
            z2 = false;
        } else {
            iArr = new int[getChildCount()];
            z2 = true;
        }
        if (iArr == null) {
            return z2;
        }
        boolean pageScrolls = z2 | getPageScrolls(iArr, true);
        this.pageScrolls = iArr;
        return pageScrolls;
    }

    private final void snapToDestination() {
        int destinationPage = getDestinationPage();
        LogTagBuildersKt.info(this, "snapToDestination() currentPage: " + this.currentPage + ", destinationPage: " + destinationPage);
        snapToPage(destinationPage, getPageSnapDuration());
    }

    private final void snapToPageForLooping(int i6, boolean z2, boolean z3, boolean z9, boolean z10, boolean z11) {
        boolean supportInfiniteLoop = getSupportInfiniteLoop();
        int i10 = this.currentPage;
        int childCount = getChildCount();
        int i11 = this.visibleCount;
        StringBuilder sb2 = new StringBuilder("snapToPageForLooping() velocityX: ");
        sb2.append(i6);
        sb2.append(", isSignificantMove: ");
        sb2.append(z2);
        sb2.append(", isFling: ");
        i4.e.v(sb2, z3, ", isDeltaXLeft: ", z9, ", isVelocityXLeft: ");
        i4.e.v(sb2, z10, ", supportInfiniteLoop: ", supportInfiniteLoop, ", currentPage: ");
        i4.e.u(sb2, i10, ", childCount: ", childCount, ", visibleCount: ");
        sb2.append(i11);
        LogTagBuildersKt.info(this, sb2.toString());
        if (((z2 && !z9 && !z3) || (z3 && !z10)) && (getSupportInfiniteLoop() || this.currentPage > 0)) {
            snapToPageWithVelocity(getSnapToFinalPage(z11, -1), i6, this.isRtl ? 2 : 1);
            return;
        }
        if (!((z2 && z9 && !z3) || (z3 && z10)) || (!getSupportInfiniteLoop() && this.currentPage >= getChildCount() - this.visibleCount)) {
            snapToDestination();
        } else {
            snapToPageWithVelocity(getSnapToFinalPage(z11, 1), i6, this.isRtl ? 1 : 2);
        }
    }

    private final void snapToPageImmediately(int i6) {
        snapToPage(i6, 0);
    }

    private final void snapToPageWithVelocity(int i6, int i10, int i11) {
        int iValidateNewPage = validateNewPage(i6);
        int width = getWidth() / 2;
        int scrollForPage = (getScrollForPage(iValidateNewPage) + getSnapToPageChildOffsetForLooping(getCurrentPage(), i11)) - this.unboundedScroll;
        if (Math.abs(i10) < this.minFlingVelocity) {
            snapToPage(iValidateNewPage, scrollForPage, getPageSnapDuration());
            return;
        }
        float fMin = Math.min(1.0f, (Math.abs(scrollForPage) * 1.0f) / (width * 2));
        float f10 = width;
        snapToPage(iValidateNewPage, scrollForPage, Math.min(tm.a.m0(Math.abs(((distanceInfluenceForSnapDuration(fMin) * f10) + f10) / Math.max(this.minSnapVelocity, Math.abs(i10))) * 1000) * 5, PAGE_SCROLL_MAX_DURATION_MS));
        updateScrollingInDragState();
        insertNavigatePageEventLog(false);
    }

    private final void updateCellLayoutAlpha(boolean z2) {
        LogTagBuildersKt.info(this, "updateCellLayoutAlpha() showAll: " + z2);
        if (this.isMultiSelectMode) {
            updateCellLayoutAlphaInSelectMode(z2);
        }
    }

    private final void updateCurrentPageOnLayout() {
        int iIntValue = this.nextPage;
        if (iIntValue == -1) {
            iIntValue = this.frViewModel.getCurrentPage().getValue().intValue();
        }
        LogTagBuildersKt.info(this, "updateCurrentPageOnLayout page=" + iIntValue);
        setCurrentPage(iIntValue);
    }

    private final void updateMinAndMaxScrollX() {
        this.minScroll = computeMinScroll();
        this.maxScroll = computeMaxScroll();
    }

    private final void updateScrollPosLog() {
        if (this.scrollPosDebug.length() > DEBUG_LOG_MAX_SIZE) {
            return;
        }
        long jCurrentAnimationTimeMillis = AnimationUtils.currentAnimationTimeMillis();
        StringBuffer stringBuffer = this.scrollPosDebug;
        String str = String.format("(%d, %d)-", Arrays.copyOf(new Object[]{Integer.valueOf(this.unboundedScroll), Long.valueOf(jCurrentAnimationTimeMillis)}, 2));
        k.l(str, "format(format, *args)");
        stringBuffer.append(str);
    }

    private final void updateTouchPosLog(char c3, String str) {
        if (c3 != 'M' || this.touchPosDebug.length() <= DEBUG_LOG_MAX_SIZE) {
            StringBuffer stringBuffer = this.touchPosDebug;
            stringBuffer.append(c3);
            stringBuffer.append('-');
            stringBuffer.append(str);
            stringBuffer.append('-');
        }
    }

    private final int validateNewPage(int i6) {
        return FastRecyclerViewAnimUtil.INSTANCE.boundToRange(ensureWithinScrollBounds(i6), 0, getPageCount() - 1);
    }

    public final void addCallbackOnEndTransitionCancellable(um.a aVar) {
        k.m(aVar, "callback");
        this.onTransitionEndCallbackCancellable.add(aVar);
    }

    public void addEmptyViewHolder(int i6) {
        bindEmptyViewHolder(i6);
    }

    @Override // android.view.ViewGroup
    public void addView(View view) {
        super.addView(view);
        this.frViewModel.updatePageCount(getChildCount());
    }

    public final void animatePullingPages(final int i6) {
        if (!this.isShowingHintPages || isScrolling() || this.duringTranslationPageAnim) {
            LogTagBuildersKt.info(this, "animatePullingPages() return by isShowingHintPages: " + this.isShowingHintPages + ", isScrolling: " + isScrolling() + ", duringTranslationPageAnim: " + this.duringTranslationPageAnim);
            return;
        }
        final v vVar = new v();
        ObjectAnimator objectAnimator = this.pullingPagesAnim;
        if (objectAnimator != null && objectAnimator.isRunning()) {
            LogTagBuildersKt.info(this, "animatePullingPages() pullingPagesAnim is running");
            return;
        }
        LogTagBuildersKt.info(this, "animatePullingPages() pageIndex: " + i6);
        float translationToPullPage = getTranslationToPullPage(i6);
        this.translateAllPages = translationToPullPage;
        if (this.isRtl) {
            this.translateAllPages = -translationToPullPage;
        }
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(this, TRANSLATION_X, 0.0f, this.translateAllPages);
        objectAnimatorOfFloat.setDuration(200L);
        objectAnimatorOfFloat.setInterpolator(new DecelerateInterpolator());
        objectAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.ui.common.FastRecyclerView$animatePullingPages$2$1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                k.m(animator, "animation");
                super.onAnimationCancel(animator);
                LogTagBuildersKt.info(this.this$0, "animatePullingPages() onAnimationCancel");
                vVar.f16615e = true;
                this.this$0.pullingPagesAnim = null;
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animation");
                super.onAnimationEnd(animator);
                if (vVar.f16615e) {
                    return;
                }
                int snapToFinalPage = i6;
                if (this.this$0.getVisibleCount() > 1) {
                    FastRecyclerView fastRecyclerView = this.this$0;
                    snapToFinalPage = fastRecyclerView.getSnapToFinalPage(false, i6 < fastRecyclerView.currentPage ? -1 : 1);
                }
                LogTagBuildersKt.info(this.this$0, "animatePullingPages() onAnimationEnd, toPage: " + snapToFinalPage);
                FastRecyclerView fastRecyclerView2 = this.this$0;
                fastRecyclerView2.snapToPage(snapToFinalPage, fastRecyclerView2.getPageSnapDuration());
                FastRecyclerView fastRecyclerView3 = this.this$0;
                fastRecyclerView3.updateDragPageBackgroundAlpha(fastRecyclerView3.currentPage, snapToFinalPage);
                this.this$0.pullingPagesAnim = null;
            }
        });
        objectAnimatorOfFloat.start();
        LogTagBuildersKt.info(this, "animatePullingPages() start animation");
        this.pullingPagesAnim = objectAnimatorOfFloat;
    }

    public final void animateReturningPages(int i6) {
        if (!this.isShowingHintPages || isScrolling()) {
            return;
        }
        ObjectAnimator objectAnimator = this.pullingPagesAnim;
        if (objectAnimator != null && objectAnimator.isRunning()) {
            objectAnimator.cancel();
        }
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(this, TRANSLATION_X, this.translateAllPages, 0.0f);
        objectAnimatorOfFloat.setDuration(200L);
        objectAnimatorOfFloat.setInterpolator(new DecelerateInterpolator());
        objectAnimatorOfFloat.start();
        this.pullingPagesAnim = objectAnimatorOfFloat;
    }

    public void announcePageInfo(boolean z2, boolean z3) {
    }

    public final void applyInsets() {
        WindowBounds windowBounds = getWindowBounds();
        if (ModelFeature.Companion.isTabletModel()) {
            this.insets.set(windowBounds.getInsets().left, windowBounds.getInsets().top, windowBounds.getInsets().right, windowBounds.getInsets().bottom);
        } else {
            this.insets.set(windowBounds.getInsetsIgnoreCutout().left, windowBounds.getInsetsIgnoreCutout().top, windowBounds.getInsetsIgnoreCutout().right, windowBounds.getInsets().bottom);
        }
    }

    public final void bindEmptyViewHolder(int i6) {
        int pageCount = i6 == -1 ? getPageCount() : i6;
        FastRecyclerViewAdapter<t2> fastRecyclerViewAdapter = this.adapter;
        if (fastRecyclerViewAdapter != null) {
            t2 t2VarCreateViewHolder = createViewHolder(pageCount, i6 != -1);
            if (t2VarCreateViewHolder != null) {
                fastRecyclerViewAdapter.bindEmptyViewHolder(t2VarCreateViewHolder, pageCount);
            }
        }
    }

    public final void cancelOverScrollEndJob() {
        Job job = this.overScrollEndJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.overScrollEndJob = null;
    }

    public final void cancelScroll() {
        setCurrentPage(this.currentPage);
    }

    public void cancelTransitionEndCallbackCancellable() {
        LogTagBuildersKt.info(this, "cancelTransitionEndCallbackCancellable");
        this.onTransitionEndCallbackCancellable.clear();
    }

    public final void changeSyncOnGuideVisibility(int i6) {
        SyncOnGuide syncOnGuide = this.syncOnGuide;
        if (syncOnGuide != null) {
            syncOnGuide.changeSyncOnGuideVisibility(i6);
        }
    }

    public void checkPlusCelllayoutHolderAndSendEvent(int i6) {
    }

    @Override // android.view.View
    public void computeScroll() {
        computeScrollHelper();
    }

    public PortraitPagedViewHandler createPortraitPagedViewHandler() {
        return new PortraitPagedViewHandler();
    }

    public void createSyncOnGuide() {
        if (getCoverSyncHelper().isCoverMainSyncEnabled()) {
            Context context = getContext();
            k.l(context, "context");
            if (needToSyncOnGuide(context)) {
                createSyncOnGuideView();
            }
        }
    }

    public t2 createViewHolder(int i6, boolean z2) {
        return null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void dispatchDraw(Canvas canvas) {
        k.m(canvas, "canvas");
        an.c visibleChildrenRange = getVisibleChildrenRange();
        ArrayList arrayList = new ArrayList();
        Iterator it = visibleChildrenRange.iterator();
        while (it.hasNext()) {
            View childAt = getChildAt(((t) it).a());
            if (childAt != null) {
                arrayList.add(childAt);
            }
        }
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (((Boolean) isValidToDrawChild().invoke((View) obj)).booleanValue()) {
                arrayList2.add(obj);
            }
        }
        Iterator it2 = arrayList2.iterator();
        while (it2.hasNext()) {
            drawChild(canvas, (View) it2.next(), getDrawingTime());
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        infoCompat("dispatchTouchEvent() event.action=" + (motionEvent != null ? Integer.valueOf(motionEvent.getAction()) : null));
        if (getChildCount() <= 0) {
            return false;
        }
        if (this.screenManager.isOnStateTransition() || this.suppressLayout) {
            LogTagBuildersKt.info(this, "dispatchTouchEvent() screenManager.isOnStateTransition=" + this.screenManager.isOnStateTransition() + ", suppressLayout=" + this.suppressLayout);
        } else {
            Integer numValueOf = motionEvent != null ? Integer.valueOf(motionEvent.getAction()) : null;
            if (numValueOf != null && numValueOf.intValue() == 0) {
                LogTagBuildersKt.info(this, "dispatchTouchEvent() event.action=" + (motionEvent != null ? Integer.valueOf(motionEvent.getAction()) : null));
                processDownMotionEvent(motionEvent);
            }
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    public final void forceFinishScroller() {
        getScroller().abortAnimation();
        getScroller().forceFinished(true);
        this.nextPage = -1;
    }

    public final FastRecyclerViewAdapter<t2> getAdapter() {
        return this.adapter;
    }

    public boolean getAllowExtraTranslationX() {
        return this.allowExtraTranslationX;
    }

    public boolean getAllowOverScroll() {
        return this.allowOverScroll;
    }

    public int getAvailableHeightForSyncOnGuide() {
        return this.availableHeightForSyncOnGuide;
    }

    public int getAvailableWidthForSyncOnGuide() {
        return this.availableWidthForSyncOnGuide;
    }

    public int getChildGap(int i6, int i10) {
        return 0;
    }

    public float getChildScaleX() {
        View pageAt;
        if (getChildCount() > 0 && (pageAt = getPageAt(0)) != null) {
            return pageAt.getScaleX();
        }
        return 1.0f;
    }

    public CellLayout getCurrentCellLayout(int i6) {
        return null;
    }

    public final int getCurrentPage() {
        return this.currentPage;
    }

    public final int getDistanceBetweenChildrenStart() {
        if (getChildCount() < 2) {
            return 0;
        }
        return Math.abs(getChildAt(1).getLeft() - getChildAt(0).getLeft());
    }

    public final FastRecyclerViewModel getFrViewModel() {
        return this.frViewModel;
    }

    public String getFrViewTag() {
        return this.frViewTag;
    }

    public final Rect getInsets() {
        return this.insets;
    }

    public final LayoutStyle getLayoutStyle() {
        return this.layoutStyle;
    }

    public final int getNextPage() {
        int i6 = this.nextPage;
        return i6 != -1 ? i6 : this.currentPage;
    }

    public final Job getOverScrollEndJob() {
        return this.overScrollEndJob;
    }

    public final int getPageCount() {
        return getChildCount();
    }

    public final String getPageDescription() {
        return getContext().getString(R.string.default_scroll_format, Integer.valueOf(getNextPage() + 1), Integer.valueOf(getChildCount()));
    }

    public final int getPageSpacing() {
        return this.pageSpacing;
    }

    public int getPageSpacingForSyncOnGuide() {
        return this.pageSpacingForSyncOnGuide;
    }

    public final SALogging getSaLogging() {
        return (SALogging) this.saLogging$delegate.getValue();
    }

    public final HoneyScreenManager getScreenManager() {
        return this.screenManager;
    }

    public final int getScrollForPage(int i6) {
        int[] iArr = this.pageScrolls;
        if (iArr == null || i6 >= iArr.length || i6 < 0) {
            return 0;
        }
        return (getSupportCoverSyncPage() && i6 == iArr.length + (-1) && i6 > 0) ? iArr[i6 - 1] : iArr[i6];
    }

    public final int getScrollablePage(int i6) {
        Integer numValueOf = Integer.valueOf(i6);
        if (!isScrollCandidatePage(numValueOf.intValue())) {
            numValueOf = null;
        }
        return Math.max(0, numValueOf != null ? numValueOf.intValue() : i6 - 1);
    }

    public final OverScroller getScroller() {
        return (OverScroller) this.scroller$delegate.getValue();
    }

    public boolean getSupportCoverSyncPage() {
        if (ModelFeature.Companion.isFoldModel() && getCoverSyncHelper().isCoverMainSyncEnabled()) {
            Context context = getContext();
            k.l(context, "context");
            if (ContextExtensionKt.isMainDisplay(context)) {
                return true;
            }
        }
        return false;
    }

    public boolean getSupportLoopPage() {
        return this.supportLoopPage;
    }

    public String getSyncOnGuideCountKey() {
        return this.syncOnGuideCountKey;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return getFrViewTag();
    }

    public int getTopMarginForSyncOnGuide() {
        return getPaddingTop();
    }

    public t2 getViewHolder(int i6) {
        return null;
    }

    public final an.c getVisibleChildrenRange() {
        int childCount = getChildCount();
        Rect rect = new Rect();
        getGlobalVisibleRect(rect);
        Rect rect2 = new Rect();
        int iMax = 0;
        for (View view : k9.a.B(this)) {
            view.getGlobalVisibleRect(rect2);
            if (Rect.intersects(rect2, rect)) {
                int iIndexOfChild = indexOfChild(view);
                childCount = Math.min(iIndexOfChild, childCount);
                iMax = Math.max(iIndexOfChild, iMax);
            }
        }
        return new an.c(childCount, iMax);
    }

    public final int getVisibleCount() {
        return this.visibleCount;
    }

    public final WindowBounds getWindowBounds() {
        Context context = getContext();
        k.l(context, "context");
        HoneySpaceUtility honeySpaceUtility = ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getHoneySpaceUtility();
        Context context2 = getContext();
        k.l(context2, "context");
        return honeySpaceUtility.getWindowBound(ContextExtensionKt.getHomeContext(context2));
    }

    public final void hideHintPages(boolean z2) {
        if (this.isShowingHintPages) {
            hideHintPages(z2, getNextPage());
        }
        int[] iArr = this.hintPageExtraWidth;
        iArr[0] = 0;
        iArr[1] = 0;
        ObjectAnimator objectAnimator = this.pullingPagesAnim;
        if (objectAnimator == null || !objectAnimator.isRunning()) {
            return;
        }
        objectAnimator.cancel();
    }

    public void insertNavigatePageEventLog(boolean z2) {
    }

    public boolean isCandidatePage(int i6) {
        return i6 % this.visibleCount == 0;
    }

    public boolean isCoverSyncedDisplay() {
        return ModelFeature.Companion.isFoldModel() && getCoverSyncHelper().isCoverSyncedDisplay();
    }

    public final boolean isDragging() {
        return this.isDragging;
    }

    public boolean isGridState() {
        return false;
    }

    public final boolean isMultiSelectMode() {
        return this.isMultiSelectMode;
    }

    public final boolean isNextPageValid() {
        return this.nextPage != -1;
    }

    public final boolean isPageScrolling() {
        return this.isPageScrolling;
    }

    public final boolean isRtl() {
        return this.isRtl;
    }

    public boolean isScrollCandidatePage(int i6) {
        return i6 == getChildCount() - this.visibleCount || isCandidatePage(i6);
    }

    public final boolean isScrolledInDragState() {
        return this.isScrolledInDragState;
    }

    public final boolean isScrolling() {
        int[] iArr = this.pageScrolls;
        return (iArr == null || iArr.length <= getNextPage() || iArr[getNextPage()] == getScrollX()) ? false : true;
    }

    public final boolean isScrollingForLooping() {
        int nextPage;
        View pageAt;
        int[] iArr = this.pageScrolls;
        if (iArr == null || iArr.length <= getNextPage() || (pageAt = getPageAt((nextPage = getNextPage()))) == null) {
            return false;
        }
        return iArr[nextPage] != getScrollX() - ((int) pageAt.getTranslationX());
    }

    public um.c isValidCellLayoutRank() {
        return this.isValidCellLayoutRank;
    }

    public um.c isValidToDrawChild() {
        return this.isValidToDrawChild;
    }

    public final boolean isVisibleScreen(int i6) {
        int nextPage = getNextPage();
        return nextPage <= i6 && i6 <= (nextPage + this.visibleCount) - 1;
    }

    public final void loadComplete() {
        this.frViewModel.loadComplete();
    }

    public boolean needToResetTranslationX() {
        return false;
    }

    public boolean needToSyncOnGuide(Context context) {
        k.m(context, "context");
        return (getSyncOnGuideCountKey().length() > 0) && getCoverSyncHelper().getSyncOnGuideCount(context, getSyncOnGuideCountKey()) < 3;
    }

    public void observePageMoved(HoneyPot honeyPot) {
        k.m(honeyPot, "parentHoney");
        this.frViewModel.getMovePage().observe(honeyPot, new d(0, new C02431()));
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        FlowKt.launchIn(FlowKt.onEach(this.frViewModel.getLoading(), new C02441(null)), ViewExtensionKt.getViewScope(this));
    }

    public void onEndPageScrolling() {
        um.a aVar = this.onCurrentPageCallback;
        if (aVar != null) {
            aVar.mo181invoke();
        }
        this.onCurrentPageCallback = null;
        Iterator<T> it = this.onTransitionEndCallbackCancellable.iterator();
        while (it.hasNext()) {
            ((um.a) it.next()).mo181invoke();
        }
        this.onTransitionEndCallbackCancellable.clear();
    }

    /* JADX WARN: Code restructure failed: missing block: B:22:0x004e, code lost:
    
        if ((r3 == 0.0f) == false) goto L23;
     */
    @Override // android.view.View
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean onGenericMotionEvent(MotionEvent motionEvent) {
        float f10;
        float axisValue;
        k.m(motionEvent, "event");
        boolean z2 = false;
        if (this.screenManager.isAddWidgetState()) {
            return false;
        }
        if ((motionEvent.getSource() & 2) != 0 && motionEvent.getAction() == 8) {
            if ((motionEvent.getMetaState() & 1) != 0) {
                axisValue = motionEvent.getAxisValue(9);
                f10 = 0.0f;
            } else {
                f10 = -motionEvent.getAxisValue(9);
                axisValue = motionEvent.getAxisValue(10);
            }
            if (axisValue == 0.0f) {
            }
            if (!this.isRtl ? axisValue > 0.0f || f10 > 0.0f : axisValue < 0.0f || f10 < 0.0f) {
                z2 = true;
            }
            if (z2) {
                scrollRight();
            } else {
                scrollLeft();
            }
            return true;
        }
        return super.onGenericMotionEvent(motionEvent);
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        if (accessibilityNodeInfo != null) {
            accessibilityNodeInfo.removeAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_PAGE_LEFT);
        }
        if (accessibilityNodeInfo != null) {
            accessibilityNodeInfo.removeAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_PAGE_RIGHT);
        }
        int currentPage = getCurrentPage();
        if (currentPage == 0) {
            boolean z2 = this.isRtl;
            if (z2) {
                if (z2 && accessibilityNodeInfo != null) {
                    accessibilityNodeInfo.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_PAGE_LEFT);
                }
            } else if (accessibilityNodeInfo != null) {
                accessibilityNodeInfo.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_PAGE_RIGHT);
            }
        } else if (currentPage == getPageCount() - 1) {
            boolean z3 = this.isRtl;
            if (z3) {
                if (z3 && accessibilityNodeInfo != null) {
                    accessibilityNodeInfo.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_PAGE_RIGHT);
                }
            } else if (accessibilityNodeInfo != null) {
                accessibilityNodeInfo.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_PAGE_LEFT);
            }
        } else {
            if (accessibilityNodeInfo != null) {
                accessibilityNodeInfo.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_PAGE_LEFT);
            }
            if (accessibilityNodeInfo != null) {
                accessibilityNodeInfo.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_PAGE_RIGHT);
            }
        }
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptHoverEvent(MotionEvent motionEvent) {
        if (getAccessibilityUtils().isMoveMode()) {
            return true;
        }
        return super.onInterceptHoverEvent(motionEvent);
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        infoCompat("onInterceptTouchEvent() event.action=" + (motionEvent != null ? Integer.valueOf(motionEvent.getAction()) : null) + ", x: " + (motionEvent != null ? Float.valueOf(motionEvent.getX()) : null));
        boolean z2 = false;
        if (getChildCount() <= 0) {
            LogTagBuildersKt.info(this, "onInterceptTouchEvent() return by childCount 0");
            return false;
        }
        if (motionEvent != null && motionEvent.getAction() == 0) {
            initTouchPoint(motionEvent);
        }
        if (this.screenManager.isOnStateTransition()) {
            LogTagBuildersKt.info(this, "onInterceptTouchEvent() return by isOnStateTransition");
            return true;
        }
        addMovementForVelocity(motionEvent);
        if ((motionEvent != null && motionEvent.getAction() == 2) && this.isPageScrolling) {
            LogTagBuildersKt.info(this, "onInterceptTouchEvent() return by isPageScrolling is true");
            return true;
        }
        Integer numValueOf = motionEvent != null ? Integer.valueOf(motionEvent.getAction()) : null;
        if (numValueOf == null || numValueOf.intValue() != 2) {
            if ((numValueOf != null && numValueOf.intValue() == 1) || (numValueOf != null && numValueOf.intValue() == 3)) {
                z2 = true;
            }
            if (z2) {
                resetTouchState();
            } else if (numValueOf != null) {
                numValueOf.intValue();
            }
        } else {
            if (this.touchPointerId == -1) {
                return false;
            }
            if (!QuickOptionUtil.Companion.isShowQuickOption()) {
                updateIsBeingDraggedOnTouchDown(motionEvent);
            }
        }
        boolean z3 = this.isPageScrolling;
        if (z3) {
            LogTagBuildersKt.info(this, "onInterceptTouchEvent() by isPageScrolling");
        }
        return z3;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        int i13 = 0;
        int i14 = 0;
        for (Object obj : k9.a.B(this)) {
            int i15 = i13 + 1;
            if (i13 < 0) {
                uh.a.k0();
                throw null;
            }
            setChildLayout((View) obj, i14, i13, i6, i10, i11, i12);
            i14++;
            i13 = i15;
        }
        boolean pageScrolls = setPageScrolls();
        updateMinAndMaxScrollX();
        if (this.firstLayout) {
            int childCount = getChildCount();
            int i16 = this.currentPage;
            if (i16 >= 0 && i16 < childCount) {
                updateCurrentPageScroll();
                this.firstLayout = false;
            }
        }
        if (getScroller().isFinished() && pageScrolls) {
            updateCurrentPageOnLayout();
        }
        if (!getAllowExtraTranslationX() || this.visibleCount <= 1) {
            return;
        }
        setExtraTranslationXToScaledChildren(getChildScaleX());
    }

    @Override // android.view.View
    public void onMeasure(int i6, int i10) {
        setMeasuredDimension(View.getDefaultSize(getSuggestedMinimumWidth(), i6), View.getDefaultSize(getSuggestedMinimumHeight(), i10));
        setChildMeasure(i6, i10);
    }

    @Override // android.view.ViewGroup
    public boolean onRequestFocusInDescendants(int i6, Rect rect) {
        View pageAt = getPageAt(getNextPage());
        if (pageAt != null) {
            return pageAt.requestFocus(i6, rect);
        }
        return false;
    }

    public void onStartPageScrolling() {
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        infoCompat("onTouchEvent() event.action=" + (motionEvent != null ? Integer.valueOf(motionEvent.getAction()) : null) + ", x: " + (motionEvent != null ? Float.valueOf(motionEvent.getX()) : null));
        if (getChildCount() <= 0) {
            LogTagBuildersKt.info(this, "onTouchEvent() return by childCount 0");
            return false;
        }
        if (this.screenManager.isOnStateTransition()) {
            LogTagBuildersKt.info(this, "onTouchEvent() return by isOnStateTransition");
            return true;
        }
        if (this.suppressLayout) {
            LogTagBuildersKt.info(this, "onTouchEvent() return by suppressLayout");
            return false;
        }
        addMovementForVelocity(motionEvent);
        Integer numValueOf = motionEvent != null ? Integer.valueOf(motionEvent.getAction()) : null;
        if (numValueOf != null && numValueOf.intValue() == 0) {
            processDownMotionEvent(motionEvent);
        } else if (numValueOf != null && numValueOf.intValue() == 2) {
            if (this.isPageScrolling) {
                infoCompat("scroll: motion event> " + motionEvent.getX() + " , " + motionEvent.getY());
                float lastX = getPrimaryTouchRecorder().getLastX() - motionEvent.getX();
                getPrimaryTouchRecorder().getLastY();
                motionEvent.getY();
                this.totalMotion = this.totalMotion + lastX;
                getPrimaryTouchRecorder().updateLast(motionEvent.getX(), motionEvent.getY());
                infoCompat("scroll: " + lastX);
                updateTouchPosLog(TOUCH_LOG_MOVE, "(" + ((int) motionEvent.getX()) + ", " + AnimationUtils.currentAnimationTimeMillis() + ")");
                getDvfsManager().boostPageSwipe();
                int i6 = (int) lastX;
                float f10 = lastX - ((float) i6);
                float f11 = this.lastMotionRemainder + f10;
                if (Math.abs(f11) >= 1.0f) {
                    int i10 = (int) f11;
                    this.lastMotionRemainder = f11 - i10;
                    i6 += i10;
                } else {
                    this.lastMotionRemainder += f10;
                }
                if (!(lastX == 0.0f) && !QuickOptionUtil.Companion.isShowQuickOption()) {
                    scrollBy(i6);
                }
            } else {
                updateIsBeingDraggedOnTouchDown(motionEvent);
            }
        } else if (numValueOf != null && numValueOf.intValue() == 1) {
            if (getChildCount() > 0) {
                VelocityTracker velocityTracker = this.moveVelocityTracker;
                if (velocityTracker != null) {
                    velocityTracker.computeCurrentVelocity(1000, getMaximumVelocity());
                }
                VelocityTracker velocityTracker2 = this.moveVelocityTracker;
                float xVelocity = velocityTracker2 != null ? velocityTracker2.getXVelocity(this.touchPointerId) : 0.0f;
                VelocityTracker velocityTracker3 = this.moveVelocityTracker;
                boolean z2 = Math.abs(velocityTracker3 != null ? velocityTracker3.getXVelocity() : 0.0f) > ((float) this.flingThresholdVelocity);
                float deltaX = getPrimaryTouchRecorder().getDeltaX();
                View pageAt = getPageAt(this.currentPage);
                boolean zIsSignificantMove = isSignificantMove(Math.abs(deltaX), (int) (getScaleX() * (pageAt != null ? pageAt.getWidth() : 0)));
                if (this.isDragging && this.touchPointerId == 0) {
                    hideHintPages(false);
                }
                VelocityTracker velocityTracker4 = this.moveVelocityTracker;
                int xVelocity2 = velocityTracker4 != null ? (int) velocityTracker4.getXVelocity() : 0;
                boolean z3 = this.isRtl;
                snapToPageForLooping(xVelocity2, zIsSignificantMove, z2, !z3 ? deltaX >= 0.0f : deltaX <= 0.0f, !z3 ? xVelocity >= 0.0f : xVelocity <= 0.0f, false);
            }
            LogTagBuildersKt.info(this, "TouchHistory " + getPrimaryTouchRecorder());
            updateTouchPosLog(TOUCH_LOG_UP, "(" + ((int) motionEvent.getX()) + ", " + AnimationUtils.currentAnimationTimeMillis() + ")");
            printTouchPosLog();
            resetTouchState();
        } else if ((numValueOf == null || numValueOf.intValue() != 5) && (numValueOf == null || numValueOf.intValue() != 6)) {
            if (numValueOf != null && numValueOf.intValue() == 3) {
                LogTagBuildersKt.info(this, "onTouchEvent(MotionEvent.ACTION_CANCEL) isPageScrolling: " + this.isPageScrolling + ", isScrolling: " + isScrolling());
                if (this.isPageScrolling || isScrolling()) {
                    snapToPageImmediately(getDestinationPage());
                }
                updateTouchPosLog(TOUCH_LOG_CANCEL, "(" + ((int) motionEvent.getX()) + ", " + AnimationUtils.currentAnimationTimeMillis() + ")");
                printTouchPosLog();
                resetTouchState();
            } else if (numValueOf != null) {
                numValueOf.intValue();
            }
        }
        return true;
    }

    @Override // android.view.View
    public boolean performAccessibilityAction(int i6, Bundle bundle) {
        if (i6 == AccessibilityNodeInfo.AccessibilityAction.ACTION_PAGE_LEFT.getId()) {
            scrollLeft();
        } else if (i6 == AccessibilityNodeInfo.AccessibilityAction.ACTION_PAGE_RIGHT.getId()) {
            scrollRight();
        }
        return super.performAccessibilityAction(i6, bundle);
    }

    public void postResetOverScroll() {
    }

    public final void removeObservePageMoved(HoneyPot honeyPot) {
        k.m(honeyPot, "parentHoney");
        this.frViewModel.getMovePage().removeObservers(honeyPot);
    }

    @Override // android.view.ViewGroup, android.view.ViewManager
    public void removeView(View view) {
        removeView(view, false);
    }

    @Override // android.view.ViewGroup
    public void removeViewAt(int i6) {
        super.removeViewAt(i6);
        this.frViewModel.updatePageCount(getChildCount());
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void requestChildFocus(View view, View view2) {
        super.requestChildFocus(view, view2);
        int nextPage = getNextPage();
        if (nextPage != this.currentPage) {
            setCurrentPage(nextPage);
        }
        int iIndexOfChild = indexOfChild(view);
        if (iIndexOfChild < 0 || iIndexOfChild == this.currentPage || isInTouchMode()) {
            return;
        }
        snapToPage(iIndexOfChild);
    }

    public final void resetScroll() {
        Iterator it = k9.a.B(this).iterator();
        while (it.hasNext()) {
            ((View) it.next()).setTranslationX(0.0f);
        }
        int[] iArr = this.pageScrolls;
        if (iArr != null) {
            int length = iArr.length;
            int i6 = this.currentPage;
            if (length > i6) {
                super.scrollTo(iArr[i6], 0);
                getScroller().setCurrX(iArr[this.currentPage]);
                this.unboundedScroll = iArr[this.currentPage];
            } else {
                LogTagBuildersKt.info(this, "resetScroll() pageScrolls.size: " + iArr.length + ", currentPage: " + i6);
            }
        }
    }

    public final void resetTransitionEffect() {
        if (getChildScaleX() == 1.0f) {
            setPivotX(getWidth() / 2.0f);
            setPivotY(getHeight() / 2.0f);
            setScaleX(1.0f);
            setScaleY(1.0f);
            setAlpha(1.0f);
        }
    }

    public final boolean scrollLeft() {
        if (this.isRtl && getNextPage() < getChildCount() - 1) {
            snapToPage(getNextPage() + 1);
            return true;
        }
        if (this.isRtl || getNextPage() <= 0) {
            return false;
        }
        snapToPage(getNextPage() - 1);
        return true;
    }

    public final boolean scrollRight() {
        if (this.isRtl && getNextPage() > 0) {
            snapToPage(getNextPage() - 1);
            return true;
        }
        if (this.isRtl || getNextPage() >= getChildCount() - 1) {
            return false;
        }
        snapToPage(getNextPage() + 1);
        return true;
    }

    public final void setAdapter(FastRecyclerViewAdapter<t2> fastRecyclerViewAdapter) {
        FastRecyclerViewAdapter<t2> fastRecyclerViewAdapter2 = this.adapter;
        if (fastRecyclerViewAdapter2 != null) {
            fastRecyclerViewAdapter2.unregisterAdapterDataObserver(this.dataObserver);
        }
        int pageCount = getPageCount();
        for (int i6 = 0; i6 < pageCount; i6++) {
            removeViewHolder(0, fastRecyclerViewAdapter != null);
        }
        this.adapter = fastRecyclerViewAdapter;
        if (fastRecyclerViewAdapter != null) {
            fastRecyclerViewAdapter.registerAdapterDataObserver(this.dataObserver);
        }
    }

    public void setChildLayoutInMultiCellLayout(View view, int i6, int i10, int i11, int i12, int i13) {
        k.m(view, "view");
        int width = (getWidth() - getPaddingLeft()) - getPaddingRight();
        int paddingLeft = getPaddingLeft();
        int i14 = this.visibleCount;
        int i15 = (width - ((i14 - 1) * paddingLeft)) / i14;
        int paddingLeft2 = (i10 * i15) + getPaddingLeft() + i6;
        int paddingLeft3 = getPaddingLeft();
        int i16 = this.visibleCount;
        int i17 = ((((i11 + i16) - 1) / i16) * paddingLeft3) + paddingLeft2;
        int paddingTop = getPaddingTop() + i12;
        int paddingLeft4 = ((i10 + 1) * i15) + getPaddingLeft() + i6;
        int paddingLeft5 = getPaddingLeft();
        int i18 = this.visibleCount;
        view.layout(i17, paddingTop, ((((i11 + i18) - 1) / i18) * paddingLeft5) + paddingLeft4, i13 - getPaddingBottom());
    }

    public void setChildLayoutInSingleCellLayout(View view, int i6, int i10, int i11, int i12, int i13) {
        k.m(view, "view");
        int width = i6 * ((getWidth() - getPaddingLeft()) - getPaddingRight());
        view.layout(getPaddingLeft() + i10 + width, getPaddingTop() + i11, (i12 - getPaddingRight()) + width, i13 - getPaddingBottom());
    }

    public void setChildMeasure(int i6, int i10) {
        measureChildren(View.MeasureSpec.makeMeasureSpec(View.MeasureSpec.getSize(i6), View.MeasureSpec.getMode(i6)), i10);
    }

    public final void setCurrentPage(int i6) {
        if (!getScroller().isFinished()) {
            abortScrollerAnimation(true);
        }
        if (getChildCount() == 0) {
            return;
        }
        int iValidateNewPage = validateNewPage(i6);
        this.currentPage = iValidateNewPage;
        LogTagBuildersKt.info(this, "setCurrentPage() currentPage: " + iValidateNewPage + ", " + new Throwable().getStackTrace()[3]);
        updateCurrentPageScroll();
        this.frViewModel.updateCurrentPage(getNextPage());
        Boolean.valueOf(isNextPageValid()).booleanValue();
        this.frViewModel.updateNextPage(this.currentPage);
        invalidate();
    }

    public final void setCurrentPageCallback() {
        this.onCurrentPageCallback = new C02451();
    }

    public final void setDragging(boolean z2) {
        this.isDragging = z2;
    }

    public final void setFrViewModel(FastRecyclerViewModel fastRecyclerViewModel) {
        k.m(fastRecyclerViewModel, "value");
        this.frViewModel = fastRecyclerViewModel;
        fastRecyclerViewModel.setPageSnapAnimationDuration(getResources().getInteger(R.integer.config_pageSnapAnimationDuration));
    }

    public final void setInsets(Rect rect) {
        k.m(rect, "<set-?>");
        this.insets = rect;
    }

    public void setLayout() {
    }

    public final void setLayoutStyle(LayoutStyle layoutStyle) {
        k.m(layoutStyle, "<set-?>");
        this.layoutStyle = layoutStyle;
    }

    public final void setMultiSelectMode(boolean z2) {
        this.isMultiSelectMode = z2;
    }

    public final void setOverScrollEndJob(Job job) {
        this.overScrollEndJob = job;
    }

    public final void setPageSpacing(int i6) {
        this.pageSpacing = i6;
        requestLayout();
    }

    public final void setScrolledInDragState(boolean z2) {
        this.isScrolledInDragState = z2;
    }

    public void setSupportLoopPage(boolean z2) {
        this.supportLoopPage = z2;
    }

    public final void setVisibleCount(int i6) {
        this.visibleCount = i6;
    }

    public final void showHintPages(boolean z2) {
        float hintPageWidth = this.isRtl ? -getHintPageWidth() : getHintPageWidth();
        setHintPagesExtraWidth();
        if (getNextPage() != 0) {
            animateTranslationPage(z2, getPageAt(getNextPage() - 1), 0.0f, hintPageWidth + this.hintPageExtraWidth[0], true);
        }
        if (getNextPage() >= getPageCount() - 1 || getNextPage() + this.visibleCount >= getPageCount()) {
            return;
        }
        animateTranslationPage(z2, getPageAt(getNextPage() + this.visibleCount), 0.0f, (-hintPageWidth) - this.hintPageExtraWidth[1], true);
    }

    public void showScrollHintOnDragOver(float f10, CellLayout cellLayout) {
        k.m(cellLayout, "cellLayout");
    }

    public final void skipScroll() {
        this.touchPointerId = -1;
    }

    public final void snapToPage(int i6) {
        snapToPage(i6, getPageSnapDuration());
    }

    public void snapToPageForRemoveView(int i6) {
        if (!(i6 == this.currentPage && i6 == getChildCount() - 1) && i6 >= this.currentPage) {
            return;
        }
        snapToPage(this.currentPage - 1, 0);
    }

    @Override // android.view.ViewGroup
    public void suppressLayout(boolean z2) {
        this.suppressLayout = z2;
    }

    public void updateCellLayoutAlphaInSelectMode(int i6, int i10) {
    }

    public final void updateCurrentPageScroll() {
        int[] iArr;
        int pageCount = getPageCount();
        int i6 = this.currentPage;
        int scrollForPage = i6 >= 0 && i6 < pageCount ? getScrollForPage(i6) : 0;
        scrollToWithOverScroll(scrollForPage);
        if (this.needToUpdateScrollerX && (iArr = this.pageScrolls) != null && iArr.length > this.currentPage) {
            getScroller().setCurrX(iArr[this.currentPage]);
            LogTagBuildersKt.info(this, "set Scroller.currX: " + getScroller().getCurrX());
            this.needToUpdateScrollerX = false;
        }
        getScroller().startScroll(getScroller().getCurrX(), scrollForPage - getScroller().getCurrX());
        forceFinishScroller();
    }

    public void updateDragPageBackgroundAlpha(int i6, int i10) {
    }

    public void updateIsBeingDraggedOnTouchDown(MotionEvent motionEvent) {
        k.m(motionEvent, "ev");
        if (motionEvent.findPointerIndex(this.touchPointerId) == -1) {
            return;
        }
        float lastX = getPrimaryTouchRecorder().getLastX() - motionEvent.getX();
        getPrimaryTouchRecorder().updateLast(motionEvent.getX(), motionEvent.getY());
        int iAbs = (int) Math.abs(getPrimaryDirection(getPrimaryTouchRecorder().getDeltaX(), getPrimaryTouchRecorder().getDeltaY()));
        int touchSlop = getTouchSlop();
        if (motionEvent.getToolType(0) == 2) {
            touchSlop = getPagingTouchSlop();
        }
        boolean z2 = iAbs > tm.a.m0(this.touchSlopScale * ((float) touchSlop));
        updateTouchPosLog(TOUCH_LOG_MOVE, "(" + ((int) motionEvent.getX()) + ", " + AnimationUtils.currentAnimationTimeMillis() + ")");
        if (z2) {
            LogTagBuildersKt.info(this, "startScroll");
            updateTouchPosLog(TOUCH_LOG_SCROLL, "");
            if (!this.isPageScrolling) {
                onStartPageScrolling();
                updateCellLayoutAlpha(true);
            }
            this.isPageScrolling = true;
            this.totalMotion += iAbs;
            this.lastMotionRemainder = 0.0f;
            getDvfsManager().boostPageSwipe();
            FastRecyclerView fastRecyclerView = !QuickOptionUtil.Companion.isShowQuickOption() ? this : null;
            if (fastRecyclerView != null) {
                fastRecyclerView.scrollBy((int) lastX);
            }
            JankWrapper.INSTANCE.cancel(JankWrapper.CUJ.OPEN_ALL_APPS);
            super.requestDisallowInterceptTouchEvent(true);
        }
    }

    public void updateScrollingInDragState() {
    }

    public final void updateSyncOnGuideAfterPagedAdded() {
        SyncOnGuide syncOnGuide = this.syncOnGuide;
        boolean z2 = false;
        if (syncOnGuide != null) {
            Context context = getContext();
            k.l(context, "context");
            if (syncOnGuide.onNewPageAdded(context, getCoverSyncHelper(), getChildCount())) {
                z2 = true;
            }
        }
        if (z2) {
            this.syncOnGuide = null;
        }
    }

    public final void updateSyncOnGuideCount() {
        SyncOnGuide syncOnGuide = this.syncOnGuide;
        if (syncOnGuide != null) {
            Context context = getContext();
            k.l(context, "context");
            if (!needToSyncOnGuide(context) || getChildCount() != 1) {
                syncOnGuide.removeViewFromParent();
                this.syncOnGuide = null;
                return;
            }
            CoverSyncHelper coverSyncHelper = getCoverSyncHelper();
            Context context2 = getContext();
            k.l(context2, "context");
            int syncOnGuideCount = coverSyncHelper.getSyncOnGuideCount(context2, getSyncOnGuideCountKey()) + 1;
            CoverSyncHelper coverSyncHelper2 = getCoverSyncHelper();
            Context context3 = getContext();
            k.l(context3, "context");
            coverSyncHelper2.setSyncOnGuideCount(context3, getSyncOnGuideCountKey(), syncOnGuideCount);
        }
    }

    public final void updateViewByChildLayoutScaleChanged(float f10) {
        requestLayout();
        if (f10 == 1.0f) {
            if (getChildScaleX() == 1.0f) {
                return;
            }
            this.needToUpdateScrollerX = true;
            LogTagBuildersKt.info(this, "set needToUpdateScrollerX, scale: " + f10 + ", childScaleX: " + getChildScaleX());
        }
    }

    private final void animateTranslationPage(View view, final float f10, float f11, long j10, boolean z2) {
        if (view == null) {
            return;
        }
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(view, TRANSLATION_X, f10, f11);
        final v vVar = new v();
        objectAnimatorOfFloat.setDuration(j10);
        objectAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.honeyspace.ui.common.e
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                FastRecyclerView.animateTranslationPage$lambda$30$lambda$27(f10, vVar, this, valueAnimator);
            }
        });
        objectAnimatorOfFloat.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.ui.common.FastRecyclerView$animateTranslationPage$lambda$30$$inlined$doOnStart$1
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
                k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                k.m(animator, "animator");
                this.this$0.duringTranslationPageAnim = true;
            }
        });
        objectAnimatorOfFloat.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.ui.common.FastRecyclerView$animateTranslationPage$lambda$30$$inlined$doOnEnd$1
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animator");
                this.this$0.duringTranslationPageAnim = false;
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
                k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                k.m(animator, "animator");
            }
        });
        objectAnimatorOfFloat.start();
        this.isShowingHintPages = z2;
    }

    private final int getDestinationPage(int i6) {
        return getPageNearestToCenterOfScreen(i6);
    }

    public final void removeView(View view, boolean z2) {
        int iIndexOfChild = indexOfChild(view);
        if (iIndexOfChild == -1) {
            return;
        }
        removeViewAt(iIndexOfChild);
        if (!z2 || getNextPage() <= iIndexOfChild) {
            return;
        }
        setCurrentPage(getScrollablePage(getNextPage() - 1));
    }

    public final void snapToPage(int i6, int i10) {
        int iValidateNewPage = validateNewPage(i6);
        snapToPage(iValidateNewPage, (getScrollForPage(iValidateNewPage) + getChildOffsetForLooping(this.currentPage)) - this.unboundedScroll, i10);
    }

    public void updateCellLayoutAlphaInSelectMode(boolean z2) {
    }

    @Override // android.view.ViewGroup
    public void addView(View view, int i6) {
        super.addView(view, i6);
        this.frViewModel.updatePageCount(getChildCount());
        if (!this.isRtl || i6 <= this.currentPage) {
            return;
        }
        this.needToUpdateScrollerX = true;
    }

    private final void updateCellLayoutAlpha(int i6, int i10) {
        if (this.isMultiSelectMode) {
            int iMax = Math.max(Math.min(i6, i10) - this.visibleCount, 0);
            int iMin = Math.min(Math.max(i6, i10) + this.visibleCount, getPageCount() - 1);
            int pageCount = getPageCount();
            StringBuilder sbS = android.support.v4.media.e.s("updateCellLayoutAlpha() from: ", i6, ", to: ", i10, ", fromIndex: ");
            i4.e.u(sbS, iMax, ", toIndex: ", iMin, ", pageCount: ");
            sbS.append(pageCount);
            LogTagBuildersKt.info(this, sbS.toString());
            updateCellLayoutAlphaInSelectMode(iMax, iMin);
        }
    }

    private final void snapToPage(int i6, int i10, int i11) {
        CellLayout currentCellLayout;
        AccessibilityMoveOperator accessibilityMoveOperator;
        LogTagBuildersKt.info(this, "snapToPage() currentPage: " + this.currentPage + ", toPage: " + i6);
        if (this.firstLayout) {
            setCurrentPage(i6);
            return;
        }
        int iValidateNewPage = validateNewPage(i6);
        this.nextPage = iValidateNewPage;
        if (this.currentPage != iValidateNewPage) {
            this.frViewModel.clearAppTransition();
        }
        this.frViewModel.updateNextPage(getNextPage());
        updateCellLayoutAlpha(this.currentPage, this.nextPage);
        if (this.isShowingHintPages) {
            resetPulledPages();
            setHintPageTranslation();
        }
        getScroller().startScroll(this.unboundedScroll, i10, i11);
        if (i11 == 0) {
            computeScroll();
            onEndPageScrolling();
        }
        if (getAccessibilityUtils().isMoveMode() && (currentCellLayout = getCurrentCellLayout(this.frViewModel.getCurrentPage().getValue().intValue())) != null && (accessibilityMoveOperator = currentCellLayout.getAccessibilityMoveOperator()) != null) {
            AccessibilityMoveOperator.endMoveItem$default(accessibilityMoveOperator, null, 1, null);
            CellLayout currentCellLayout2 = getCurrentCellLayout(getNextPage());
            if (currentCellLayout2 != null) {
                currentCellLayout2.initAccessibilityMoveOperator(accessibilityMoveOperator.getIconView());
                AccessibilityMoveOperator accessibilityMoveOperator2 = currentCellLayout2.getAccessibilityMoveOperator();
                if (accessibilityMoveOperator2 != null) {
                    accessibilityMoveOperator2.startMoveItem();
                }
            }
        }
        this.frViewModel.updateCurrentPage(getNextPage());
        invalidate();
        if (DeviceType.Companion.getIS_DEBUG_DEVICE() && !this.isTracingNow && this.currentPage != this.nextPage) {
            this.isTracingNow = true;
            Trace.beginAsyncSection(android.support.v4.media.e.q("[HS] PageSwipe::", getTag()), getScroller().hashCode());
        }
        sendAccessibilityEvent(AppTransitionParams.TransitionParams.FLAG_WIDGET);
    }

    private final void hideHintPages(boolean z2, int i6) {
        float hintPageWidth = this.isRtl ? -getHintPageWidth() : getHintPageWidth();
        if (i6 > 0) {
            animateTranslationPage(z2, getPageAt(i6 - 1), hintPageWidth + this.hintPageExtraWidth[0], 0.0f, false);
            if (i6 > 1) {
                animateTranslationPage(z2, getPageAt(i6 - 2), hintPageWidth + this.hintPageExtraWidth[0], 0.0f, false);
            }
        }
        if (i6 < getPageCount() && this.visibleCount + i6 < getPageCount()) {
            animateTranslationPage(z2, getPageAt(i6 + this.visibleCount), (-hintPageWidth) - this.hintPageExtraWidth[1], 0.0f, false);
        }
        if (isTranslatedPages()) {
            resetPulledPages();
        }
    }

    public final void addView(View view, int i6, boolean z2) {
        addView(view, i6);
        if (!z2 || this.frViewModel.getCurrentPage().getValue().intValue() < i6) {
            return;
        }
        setCurrentPage(this.frViewModel.getCurrentPage().getValue().intValue() + 1);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public FastRecyclerView(Context context) {
        this(context, null);
        k.m(context, "context");
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public FastRecyclerView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
        k.m(context, "context");
    }
}
