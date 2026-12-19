package androidx.recyclerview.widget;

import android.R;
import android.animation.Animator;
import android.animation.LayoutTransition;
import android.animation.ValueAnimator;
import android.app.KeyguardManager;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.Parcelable;
import android.os.SystemClock;
import android.provider.Settings;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseArray;
import android.util.TypedValue;
import android.view.Display;
import android.view.FocusFinder;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import android.view.animation.Interpolator;
import android.view.animation.LinearInterpolator;
import android.widget.EdgeEffect;
import android.widget.ImageView;
import android.widget.OverScroller;
import android.widget.SectionIndexer;
import android.widget.TextView;
import com.android.systemui.shared.launcher.ViewCompat;
import com.google.api.client.googleapis.media.MediaHttpDownloader;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.sdk.cover.ScoverState;
import java.lang.ref.WeakReference;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public class RecyclerView extends ViewGroup implements y0.r {
    static final boolean DEBUG = false;
    static final int DEFAULT_ORIENTATION = 1;
    static final boolean DISPATCH_TEMP_DETACH = false;
    private static final float FLING_DESTRETCH_FACTOR = 4.0f;
    private static final int FOCUS_MOVE_DOWN = 1;
    private static final int FOCUS_MOVE_FULL_DOWN = 3;
    private static final int FOCUS_MOVE_FULL_UP = 2;
    private static final int FOCUS_MOVE_UP = 0;
    static final long FOREVER_NS = Long.MAX_VALUE;
    private static final float FRAME_LATENCY_LIMIT = 16.66f;
    private static final int GO_TO_TOP_HIDE = 1500;
    private static final int GTP_STATE_NONE = 0;
    private static final int GTP_STATE_PRESSED = 2;
    private static final int GTP_STATE_SHOWN = 1;
    public static final int HORIZONTAL = 0;
    private static final int HOVERSCROLL_DELAY = 0;
    private static final int HOVERSCROLL_DOWN = 2;
    private static final int HOVERSCROLL_HEIGHT_BOTTOM_DP = 25;
    private static final int HOVERSCROLL_HEIGHT_TOP_DP = 25;
    private static final int HOVERSCROLL_UP = 1;
    private static final float INFLEXION = 0.35f;
    private static final int INVALID_POINTER = -1;
    public static final int INVALID_TYPE = -1;
    private static final int LASTITEM_ADD_REMOVE_DURATION = 330;
    private static final Class<?>[] LAYOUT_MANAGER_CONSTRUCTOR_SIGNATURE;
    private static final Interpolator LINEAR_INTERPOLATOR;
    static final int MAX_SCROLL_DURATION = 2000;
    private static final int MOTION_EVENT_ACTION_PEN_DOWN = 211;
    private static final int MOTION_EVENT_ACTION_PEN_MOVE = 213;
    private static final int MOTION_EVENT_ACTION_PEN_UP = 212;
    private static final int MSG_HOVERSCROLL_MOVE = 0;
    public static final long NO_ID = -1;
    public static final int NO_POSITION = -1;
    private static final float SCROLL_FRICTION = 0.015f;
    public static final int SCROLL_STATE_DRAGGING = 1;
    public static final int SCROLL_STATE_IDLE = 0;
    public static final int SCROLL_STATE_SETTLING = 2;
    private static final int STATISTICS_MAX_COUNT = 5;
    static final String TAG = "SeslRecyclerView";
    public static final int TOUCH_SLOP_DEFAULT = 0;
    public static final int TOUCH_SLOP_PAGING = 1;
    static final String TRACE_BIND_VIEW_TAG = "RV OnBindView";
    static final String TRACE_CREATE_VIEW_TAG = "RV CreateView";
    private static final String TRACE_HANDLE_ADAPTER_UPDATES_TAG = "RV PartialInvalidate";
    static final String TRACE_NESTED_PREFETCH_TAG = "RV Nested Prefetch";
    private static final String TRACE_ON_DATA_SET_CHANGE_LAYOUT_TAG = "RV FullInvalidate";
    private static final String TRACE_ON_LAYOUT_TAG = "RV OnLayout";
    static final String TRACE_PREFETCH_TAG = "RV Prefetch";
    static final String TRACE_SCROLL_TAG = "RV Scroll";
    public static final int UNDEFINED_DURATION = Integer.MIN_VALUE;
    static final boolean VERBOSE_TRACING = false;
    public static final int VERTICAL = 1;
    static final q2 sDefaultEdgeEffectFactory;
    static final Interpolator sQuinticInterpolator;
    private final int ON_ABSORB_VELOCITY;
    v2 mAccessibilityDelegate;
    private final AccessibilityManager mAccessibilityManager;
    k1 mAdapter;
    b mAdapterHelper;
    boolean mAdapterUpdateDuringMeasure;
    private Animator.AnimatorListener mAnimListener;
    private int mAnimatedBlackTop;
    private final Runnable mAutoHide;
    int mBlackTop;
    private EdgeEffect mBottomGlow;
    Rect mChildBound;
    private n1 mChildDrawingOrderCallback;
    j mChildHelper;
    boolean mClipToPadding;
    private View mCloseChildByBottom;
    private View mCloseChildByTop;
    private int mCloseChildPositionByBottom;
    private int mCloseChildPositionByTop;
    private Context mContext;
    boolean mDataSetHasChangedAfterLayout;
    boolean mDispatchItemsChangedEvent;
    private int mDispatchScrollCounter;
    private int mDistanceFromCloseChildBottom;
    private int mDistanceFromCloseChildTop;
    private boolean mDrawLastRoundedCorner;
    private boolean mDrawRect;
    private boolean mDrawReverse;
    private int mEatenAccessibilityChangeFlags;
    private boolean mEdgeEffectByDragging;
    private o1 mEdgeEffectFactory;
    boolean mEnableFastScroller;
    private boolean mEnableGoToTop;
    private int mExtraPaddingInBottomHoverArea;
    private int mExtraPaddingInTopHoverArea;
    private x2 mFastScroller;
    private j2 mFastScrollerEventListener;
    boolean mFirstLayoutComplete;
    private float mFrameLatency;
    f0 mGapWorker;
    private final Runnable mGoToToFadeInRunnable;
    private final Runnable mGoToToFadeOutRunnable;
    private int mGoToTopBottomPadding;
    private final Runnable mGoToTopEdgeEffectRunnable;
    private int mGoToTopElevation;
    private ValueAnimator mGoToTopFadeInAnimator;
    private ValueAnimator mGoToTopFadeOutAnimator;
    private Drawable mGoToTopImage;
    private int mGoToTopImmersiveBottomPadding;
    private int mGoToTopLastState;
    private Rect mGoToTopRect;
    private int mGoToTopSize;
    private int mGoToTopState;
    private ImageView mGoToTopView;
    private boolean mGoToToping;
    boolean mHasFixedSize;
    private boolean mHasNestedScrollRange;
    private boolean mHoverAreaEnter;
    private int mHoverBottomAreaHeight;
    private Handler mHoverHandler;
    private long mHoverRecognitionCurrentTime;
    private long mHoverRecognitionDurationTime;
    private long mHoverRecognitionStartTime;
    int[] mHoverScrollArrows;
    private int mHoverScrollDirection;
    private boolean mHoverScrollEnable;
    private int mHoverScrollSpeed;
    private long mHoverScrollStartTime;
    private boolean mHoverScrollStateChanged;
    private int mHoverScrollStateForListener;
    private long mHoverScrollTimeInterval;
    private int mHoverTopAreaHeight;
    private boolean mIgnoreMotionEventTillDown;
    private q1 mIndexTip;
    private boolean mIndexTipEnabled;
    private int mInitialTopOffsetOfScreen;
    private int mInitialTouchX;
    private int mInitialTouchY;
    private int mInterceptRequestLayoutDepth;
    private b2 mInterceptingOnItemTouchListener;
    private boolean mIsArrowKeyPressed;
    boolean mIsAttached;
    private boolean mIsCloseChildSetted;
    private boolean mIsCtrlKeyPressed;
    private boolean mIsCtrlMultiSelection;
    private boolean mIsEnabledPaddingInHoverScroll;
    private boolean mIsFirstMultiSelectionMove;
    private boolean mIsFirstPenMoveEvent;
    private boolean mIsHoverOverscrolled;
    private boolean mIsLongPressMultiSelection;
    private boolean mIsNeedCheckLatency;
    private boolean mIsNeedPenSelectIconSet;
    private boolean mIsNeedPenSelection;
    private boolean mIsPenDragBlockEnabled;
    private boolean mIsPenHovered;
    private boolean mIsPenPressed;
    private boolean mIsPenSelectPointerSetted;
    private boolean mIsPenSelectionEnabled;
    private boolean mIsSendHoverScrollState;
    private boolean mIsSetOnlyAddAnim;
    private boolean mIsSetOnlyRemoveAnim;
    private boolean mIsSkipMoveEvent;
    t1 mItemAnimator;
    private r1 mItemAnimatorListener;
    private Runnable mItemAnimatorRunner;
    final ArrayList<u1> mItemDecorations;
    boolean mItemsAddedOrRemoved;
    boolean mItemsChanged;
    private int mLastAutoMeasureNonExactMeasuredHeight;
    private int mLastAutoMeasureNonExactMeasuredWidth;
    private boolean mLastAutoMeasureSkippedDueToExact;
    private int mLastBlackTop;
    private ValueAnimator mLastItemAddRemoveAnim;
    private int mLastItemAnimTop;
    private int mLastTouchX;
    private int mLastTouchY;
    x1 mLayout;
    private int mLayoutOrScrollCounter;
    boolean mLayoutSuppressed;
    boolean mLayoutWasDefered;
    private EdgeEffect mLeftGlow;
    Rect mListPadding;
    private k2 mLongPressMultiSelectionListener;
    private int mMaxFlingVelocity;
    private int mMinFlingVelocity;
    private final int[] mMinMaxLayoutPositions;
    private final int mMotionEventUpPendingFlag;
    private boolean mNeedsHoverScroll;
    private final int[] mNestedOffsets;
    private int mNestedScrollRange;
    private boolean mNewTextViewHoverState;
    private final h2 mObserver;
    private int mOldHoverScrollDirection;
    private boolean mOldTextViewHoverState;
    private List<z1> mOnChildAttachStateListeners;
    private a2 mOnFlingListener;
    private l2 mOnGoToTopClickListener;
    private final ArrayList<b2> mOnItemTouchListeners;
    private m2 mOnMultiSelectedListener;
    private int mPagingTouchSlop;
    private int mPenDistanceFromTrackedChildTop;
    private int mPenDragBlockBottom;
    private Drawable mPenDragBlockImage;
    private int mPenDragBlockLeft;
    private Rect mPenDragBlockRect;
    private int mPenDragBlockRight;
    private int mPenDragBlockTop;
    private int mPenDragEndX;
    private int mPenDragEndY;
    private long mPenDragScrollTimeInterval;
    private ArrayList<Integer> mPenDragSelectedItemArray;
    private int mPenDragSelectedViewPosition;
    private int mPenDragStartX;
    private int mPenDragStartY;
    private View mPenTrackedChild;
    private int mPenTrackedChildPosition;
    final List<t2> mPendingAccessibilityImportanceChange;
    i2 mPendingSavedState;
    private final float mPhysicalCoef;
    private float mPointerIconRotation;
    boolean mPostedAnimatorRunner;
    d0 mPrefetchRegistry;
    private boolean mPreserveFocusAfterLayout;
    private boolean mPreventFirstGlow;
    private int mRectColor;
    private Paint mRectPaint;
    final f2 mRecycler;
    g2 mRecyclerListener;
    final List<g2> mRecyclerListeners;
    private final int[] mRecyclerViewOffsets;
    private int mRemainNestedScrollRange;
    final int[] mReusableIntPair;
    private EdgeEffect mRightGlow;
    private View mRootViewCheckForDialog;
    private i.c mRoundedCorner;
    private float mScaledHorizontalScrollFactor;
    private float mScaledVerticalScrollFactor;
    private c2 mScrollListener;
    private List<c2> mScrollListeners;
    private final int[] mScrollOffset;
    private int mScrollPointerId;
    private int mScrollState;
    private y0.t mScrollingChildHelper;
    Drawable mSelector;
    Rect mSelectorRect;
    private int mSeslOverlayFeatureHeight;
    private int mShowFadeOutGTP;
    private boolean mSizeChnage;
    final p2 mState;
    final Rect mTempRect;
    private final Rect mTempRect2;
    final RectF mTempRectF;
    private EdgeEffect mTopGlow;
    private int mTouchSlop;
    private int mTouchSlop2;
    final Runnable mUpdateChildViewsRunnable;
    private boolean mUsePagingTouchSlopForStylus;
    private VelocityTracker mVelocityTracker;
    final s2 mViewFlinger;
    private final i3 mViewInfoProcessCallback;
    final j3 mViewInfoStore;
    private final int[] mWindowOffsets;
    private static final int[] NESTED_SCROLLING_ATTRS = {R.attr.nestedScrollingEnabled};
    private static final float DECELERATION_RATE = (float) (Math.log(0.78d) / Math.log(0.9d));
    static final boolean FORCE_INVALIDATE_DISPLAY_LIST = false;
    static final boolean ALLOW_SIZE_IN_UNSPECIFIED_SPEC = true;
    static final boolean POST_UPDATES_ON_ANIMATION = true;
    static final boolean ALLOW_THREAD_GAP_WORK = true;
    private static final boolean FORCE_ABS_FOCUS_SEARCH_DIRECTION = false;
    private static final boolean IGNORE_DETACHED_FOCUSED_CHILD = false;
    private static float HOVERSCROLL_SPEED = 10.0f;

    static {
        Class<?> cls = Integer.TYPE;
        LAYOUT_MANAGER_CONSTRUCTOR_SIGNATURE = new Class[]{Context.class, AttributeSet.class, cls, cls};
        LINEAR_INTERPOLATOR = new LinearInterpolator();
        sQuinticInterpolator = new androidx.customview.widget.f(3);
        sDefaultEdgeEffectFactory = new q2();
    }

    public RecyclerView(Context context) {
        this(context, null);
    }

    private void addAnimatingView(t2 t2Var) {
        View view = t2Var.itemView;
        boolean z2 = view.getParent() == this;
        this.mRecycler.n(getChildViewHolder(view));
        if (t2Var.isTmpDetached()) {
            this.mChildHelper.b(view, -1, view.getLayoutParams(), true);
            return;
        }
        if (!z2) {
            this.mChildHelper.a(view, -1, true);
            return;
        }
        j jVar = this.mChildHelper;
        int iIndexOfChild = jVar.f3256a.f3157a.indexOfChild(view);
        if (iIndexOfChild >= 0) {
            jVar.f3257b.h(iIndexOfChild);
            jVar.i(view);
        } else {
            throw new IllegalArgumentException("view is not a child, cannot hide " + view);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void adjustNestedScrollRange() {
        getLocationInWindow(this.mWindowOffsets);
        x1 x1Var = this.mLayout;
        int i6 = (x1Var == null || !x1Var.h()) ? this.mWindowOffsets[1] : this.mWindowOffsets[0];
        int i10 = this.mNestedScrollRange;
        int i11 = this.mInitialTopOffsetOfScreen;
        int i12 = i10 - (i11 - i6);
        this.mRemainNestedScrollRange = i12;
        if (i11 - i6 < 0) {
            this.mNestedScrollRange = i12;
            this.mInitialTopOffsetOfScreen = i6;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void adjustNestedScrollRangeBy(int i6) {
        if (this.mHasNestedScrollRange) {
            if (canScrollUp() && this.mRemainNestedScrollRange == 0) {
                return;
            }
            int i10 = this.mRemainNestedScrollRange - i6;
            this.mRemainNestedScrollRange = i10;
            if (i10 < 0) {
                this.mRemainNestedScrollRange = 0;
                return;
            }
            int i11 = this.mNestedScrollRange;
            if (i10 > i11) {
                this.mRemainNestedScrollRange = i11;
            }
        }
    }

    private void animateChange(t2 t2Var, t2 t2Var2, s1 s1Var, s1 s1Var2, boolean z2, boolean z3) {
        t2Var.setIsRecyclable(false);
        if (z2) {
            addAnimatingView(t2Var);
        }
        if (t2Var != t2Var2) {
            if (z3) {
                addAnimatingView(t2Var2);
            }
            t2Var.mShadowedHolder = t2Var2;
            addAnimatingView(t2Var);
            this.mRecycler.n(t2Var);
            t2Var2.setIsRecyclable(false);
            t2Var2.mShadowingHolder = t2Var;
        }
        if (this.mItemAnimator.a(t2Var, t2Var2, s1Var, s1Var2)) {
            postAnimationRunner();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void autoHide(int i6) {
        if (this.mEnableGoToTop) {
            if (i6 == 0) {
                if (seslIsFastScrollerEnabled()) {
                    return;
                }
                removeCallbacks(this.mAutoHide);
                postDelayed(this.mAutoHide, 1500L);
                return;
            }
            if (i6 == 1) {
                removeCallbacks(this.mAutoHide);
                postDelayed(this.mAutoHide, 1500L);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean canScrollDown() {
        boolean zH;
        boolean z2;
        int childCount = getChildCount();
        x1 x1Var = this.mLayout;
        boolean z3 = true;
        if (x1Var != null) {
            zH = x1Var.h();
            z2 = this.mLayout.E() == 1;
        } else {
            zH = false;
            z2 = false;
        }
        x1 x1Var2 = this.mLayout;
        boolean z9 = x1Var2 instanceof LinearLayoutManager ? ((LinearLayoutManager) x1Var2).f3093z : false;
        if (this.mAdapter == null) {
            Log.e(TAG, "No adapter attached; skipping canScrollDown");
            return false;
        }
        boolean z10 = !z9 ? findFirstChildPosition() + childCount >= this.mAdapter.getItemCount() : findFirstChildPosition() <= 0;
        if (z10 || childCount <= 0) {
            return z10;
        }
        getDecoratedBoundsWithMargins(getChildAt(z9 ? 0 : childCount - 1), this.mChildBound);
        if (!zH ? !(this.mChildBound.bottom > getBottom() - this.mListPadding.bottom || this.mChildBound.bottom > getHeight() - this.mListPadding.bottom) : !(!z2 ? this.mChildBound.right > getRight() - this.mListPadding.right || this.mChildBound.right > getWidth() - this.mListPadding.right : this.mChildBound.left < this.mListPadding.left)) {
            z3 = false;
        }
        return z3;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean canScrollUp() {
        boolean zH;
        boolean z2;
        int childCount = getChildCount();
        x1 x1Var = this.mLayout;
        boolean z3 = true;
        if (x1Var != null) {
            zH = x1Var.h();
            z2 = this.mLayout.E() == 1;
        } else {
            zH = false;
            z2 = false;
        }
        x1 x1Var2 = this.mLayout;
        boolean z9 = x1Var2 instanceof LinearLayoutManager ? ((LinearLayoutManager) x1Var2).f3093z : false;
        boolean z10 = !z9 ? findFirstChildPosition() <= 0 : findFirstChildPosition() + childCount >= this.mAdapter.getItemCount();
        if (z10 || childCount <= 0) {
            return z10;
        }
        getDecoratedBoundsWithMargins(getChildAt(z9 ? childCount - 1 : 0), this.mChildBound);
        if (!zH ? this.mChildBound.top >= this.mListPadding.top : !z2 ? this.mChildBound.left >= this.mListPadding.left : this.mChildBound.right <= getRight() - this.mListPadding.right && this.mChildBound.right <= getWidth() - this.mListPadding.right) {
            z3 = false;
        }
        return z3;
    }

    private void cancelScroll() {
        resetScroll();
        setScrollState(0);
    }

    public static void clearNestedRecyclerViewIfNotNested(t2 t2Var) {
        WeakReference<RecyclerView> weakReference = t2Var.mNestedRecyclerView;
        if (weakReference != null) {
            RecyclerView recyclerView = weakReference.get();
            while (recyclerView != null) {
                if (recyclerView == t2Var.itemView) {
                    return;
                }
                Object parent = recyclerView.getParent();
                recyclerView = parent instanceof View ? (View) parent : null;
            }
            t2Var.mNestedRecyclerView = null;
        }
    }

    private int consumeFlingInStretch(int i6, EdgeEffect edgeEffect, EdgeEffect edgeEffect2, int i10) {
        if (i6 > 0 && edgeEffect != null && zn.a.t(edgeEffect) != 0.0f) {
            int iRound = Math.round(zn.a.R(edgeEffect, ((-i6) * FLING_DESTRETCH_FACTOR) / i10, 0.5f) * ((-i10) / FLING_DESTRETCH_FACTOR));
            if (iRound != i6) {
                edgeEffect.finish();
            }
            return i6 - iRound;
        }
        if (i6 >= 0 || edgeEffect2 == null || zn.a.t(edgeEffect2) == 0.0f) {
            return i6;
        }
        float f10 = i10;
        int iRound2 = Math.round(zn.a.R(edgeEffect2, (i6 * FLING_DESTRETCH_FACTOR) / f10, 0.5f) * (f10 / FLING_DESTRETCH_FACTOR));
        if (iRound2 != i6) {
            edgeEffect2.finish();
        }
        return i6 - iRound2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean contentFits() {
        int childCount = getChildCount();
        if (childCount == 0) {
            return true;
        }
        if (childCount != this.mAdapter.getItemCount()) {
            return false;
        }
        return getChildAt(0).getTop() >= this.mListPadding.top && getChildAt(childCount - 1).getBottom() <= getHeight() - this.mListPadding.bottom;
    }

    private void createLayoutManager(Context context, String str, AttributeSet attributeSet, int i6, int i10) {
        Constructor constructor;
        Object[] objArr;
        if (str != null) {
            String strTrim = str.trim();
            if (strTrim.isEmpty()) {
                return;
            }
            String fullClassName = getFullClassName(context, strTrim);
            try {
                Class<? extends U> clsAsSubclass = Class.forName(fullClassName, false, isInEditMode() ? getClass().getClassLoader() : context.getClassLoader()).asSubclass(x1.class);
                try {
                    constructor = clsAsSubclass.getConstructor(LAYOUT_MANAGER_CONSTRUCTOR_SIGNATURE);
                    objArr = new Object[]{context, attributeSet, Integer.valueOf(i6), Integer.valueOf(i10)};
                } catch (NoSuchMethodException e3) {
                    try {
                        constructor = clsAsSubclass.getConstructor(new Class[0]);
                        objArr = null;
                    } catch (NoSuchMethodException e10) {
                        e10.initCause(e3);
                        throw new IllegalStateException(attributeSet.getPositionDescription() + ": Error creating LayoutManager " + fullClassName, e10);
                    }
                }
                constructor.setAccessible(true);
                setLayoutManager((x1) constructor.newInstance(objArr));
            } catch (ClassCastException e11) {
                throw new IllegalStateException(attributeSet.getPositionDescription() + ": Class is not a LayoutManager " + fullClassName, e11);
            } catch (ClassNotFoundException e12) {
                throw new IllegalStateException(attributeSet.getPositionDescription() + ": Unable to find LayoutManager " + fullClassName, e12);
            } catch (IllegalAccessException e13) {
                throw new IllegalStateException(attributeSet.getPositionDescription() + ": Cannot access non-public constructor " + fullClassName, e13);
            } catch (InstantiationException e14) {
                throw new IllegalStateException(attributeSet.getPositionDescription() + ": Could not instantiate the LayoutManager: " + fullClassName, e14);
            } catch (InvocationTargetException e15) {
                throw new IllegalStateException(attributeSet.getPositionDescription() + ": Could not instantiate the LayoutManager: " + fullClassName, e15);
            }
        }
    }

    private boolean didChildRangeChange(int i6, int i10) {
        findMinMaxChildLayoutPositions(this.mMinMaxLayoutPositions);
        int[] iArr = this.mMinMaxLayoutPositions;
        return (iArr[0] == i6 && iArr[1] == i10) ? false : true;
    }

    private void dispatchContentChangedIfNecessary() {
        int i6 = this.mEatenAccessibilityChangeFlags;
        this.mEatenAccessibilityChangeFlags = 0;
        if (i6 == 0 || !isAccessibilityEnabled()) {
            return;
        }
        AccessibilityEvent accessibilityEventObtain = AccessibilityEvent.obtain();
        accessibilityEventObtain.setEventType(ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION);
        z0.b.b(accessibilityEventObtain, i6);
        sendAccessibilityEventUnchecked(accessibilityEventObtain);
    }

    private void dispatchLayoutStep1() {
        this.mState.a(1);
        fillRemainingScrollValues(this.mState);
        this.mState.f3371i = false;
        startInterceptRequestLayout();
        j3 j3Var = this.mViewInfoStore;
        j3Var.f3262a.clear();
        j3Var.f3263b.a();
        onEnterLayoutOrScroll();
        processAdapterUpdatesAndSetAnimationFlags();
        saveFocusInfo();
        p2 p2Var = this.mState;
        p2Var.f3370h = p2Var.f3372j && this.mItemsChanged;
        this.mItemsChanged = false;
        this.mItemsAddedOrRemoved = false;
        p2Var.f3369g = p2Var.f3373k;
        p2Var.f3367e = this.mAdapter.getItemCount();
        findMinMaxChildLayoutPositions(this.mMinMaxLayoutPositions);
        if (this.mState.f3372j) {
            int iE = this.mChildHelper.e();
            for (int i6 = 0; i6 < iE; i6++) {
                t2 childViewHolderInt = getChildViewHolderInt(this.mChildHelper.d(i6));
                if (!childViewHolderInt.shouldIgnore() && (!childViewHolderInt.isInvalid() || this.mAdapter.hasStableIds())) {
                    t1 t1Var = this.mItemAnimator;
                    t1.b(childViewHolderInt);
                    childViewHolderInt.getUnmodifiedPayloads();
                    t1Var.getClass();
                    s1 s1Var = new s1();
                    s1Var.a(childViewHolderInt);
                    androidx.collection.k kVar = this.mViewInfoStore.f3262a;
                    h3 h3VarA = (h3) kVar.get(childViewHolderInt);
                    if (h3VarA == null) {
                        h3VarA = h3.a();
                        kVar.put(childViewHolderInt, h3VarA);
                    }
                    h3VarA.f3248b = s1Var;
                    h3VarA.f3247a |= 4;
                    if (this.mState.f3370h && childViewHolderInt.isUpdated() && !childViewHolderInt.isRemoved() && !childViewHolderInt.shouldIgnore() && !childViewHolderInt.isInvalid()) {
                        this.mViewInfoStore.f3263b.e(childViewHolderInt, getChangedHolderKey(childViewHolderInt));
                    }
                }
            }
        }
        if (this.mState.f3373k) {
            saveOldPositions();
            p2 p2Var2 = this.mState;
            boolean z2 = p2Var2.f3368f;
            p2Var2.f3368f = false;
            this.mLayout.j0(this.mRecycler, p2Var2);
            this.mState.f3368f = z2;
            for (int i10 = 0; i10 < this.mChildHelper.e(); i10++) {
                t2 childViewHolderInt2 = getChildViewHolderInt(this.mChildHelper.d(i10));
                if (!childViewHolderInt2.shouldIgnore()) {
                    h3 h3Var = (h3) this.mViewInfoStore.f3262a.get(childViewHolderInt2);
                    if (!((h3Var == null || (h3Var.f3247a & 4) == 0) ? false : true)) {
                        t1.b(childViewHolderInt2);
                        boolean zHasAnyOfTheFlags = childViewHolderInt2.hasAnyOfTheFlags(AppTransitionParams.TransitionParams.FLAG_CROP);
                        t1 t1Var2 = this.mItemAnimator;
                        childViewHolderInt2.getUnmodifiedPayloads();
                        t1Var2.getClass();
                        s1 s1Var2 = new s1();
                        s1Var2.a(childViewHolderInt2);
                        if (zHasAnyOfTheFlags) {
                            recordAnimationInfoIfBouncedHiddenView(childViewHolderInt2, s1Var2);
                        } else {
                            androidx.collection.k kVar2 = this.mViewInfoStore.f3262a;
                            h3 h3VarA2 = (h3) kVar2.get(childViewHolderInt2);
                            if (h3VarA2 == null) {
                                h3VarA2 = h3.a();
                                kVar2.put(childViewHolderInt2, h3VarA2);
                            }
                            h3VarA2.f3247a |= 2;
                            h3VarA2.f3248b = s1Var2;
                        }
                    }
                }
            }
            clearOldPositions();
        } else {
            clearOldPositions();
        }
        onExitLayoutOrScroll();
        stopInterceptRequestLayout(false);
        this.mState.f3366d = 2;
    }

    private void dispatchLayoutStep2() {
        startInterceptRequestLayout();
        onEnterLayoutOrScroll();
        this.mState.a(6);
        this.mAdapterHelper.c();
        this.mState.f3367e = this.mAdapter.getItemCount();
        this.mState.f3365c = 0;
        if (this.mPendingSavedState != null && this.mAdapter.canRestoreState()) {
            Parcelable parcelable = this.mPendingSavedState.f3255i;
            if (parcelable != null) {
                this.mLayout.l0(parcelable);
            }
            this.mPendingSavedState = null;
        }
        p2 p2Var = this.mState;
        p2Var.f3369g = false;
        this.mLayout.j0(this.mRecycler, p2Var);
        p2 p2Var2 = this.mState;
        p2Var2.f3368f = false;
        p2Var2.f3372j = p2Var2.f3372j && this.mItemAnimator != null;
        p2Var2.f3366d = 4;
        onExitLayoutOrScroll();
        stopInterceptRequestLayout(false);
    }

    private void dispatchLayoutStep3() {
        int i6;
        View viewD;
        boolean zN;
        this.mState.a(4);
        startInterceptRequestLayout();
        onEnterLayoutOrScroll();
        p2 p2Var = this.mState;
        p2Var.f3366d = 1;
        if (p2Var.f3372j) {
            for (int iE = this.mChildHelper.e() - 1; iE >= 0; iE--) {
                t2 childViewHolderInt = getChildViewHolderInt(this.mChildHelper.d(iE));
                if (!childViewHolderInt.shouldIgnore()) {
                    long changedHolderKey = getChangedHolderKey(childViewHolderInt);
                    this.mItemAnimator.getClass();
                    s1 s1Var = new s1();
                    s1Var.a(childViewHolderInt);
                    t2 t2Var = (t2) this.mViewInfoStore.f3263b.d(null, changedHolderKey);
                    if (t2Var == null || t2Var.shouldIgnore()) {
                        this.mViewInfoStore.a(childViewHolderInt, s1Var);
                    } else {
                        h3 h3Var = (h3) this.mViewInfoStore.f3262a.get(t2Var);
                        boolean z2 = (h3Var == null || (h3Var.f3247a & 1) == 0) ? false : true;
                        h3 h3Var2 = (h3) this.mViewInfoStore.f3262a.get(childViewHolderInt);
                        boolean z3 = (h3Var2 == null || (h3Var2.f3247a & 1) == 0) ? false : true;
                        if (z2 && t2Var == childViewHolderInt) {
                            this.mViewInfoStore.a(childViewHolderInt, s1Var);
                        } else {
                            s1 s1VarB = this.mViewInfoStore.b(t2Var, 4);
                            this.mViewInfoStore.a(childViewHolderInt, s1Var);
                            s1 s1VarB2 = this.mViewInfoStore.b(childViewHolderInt, 8);
                            if (s1VarB == null) {
                                handleMissingPreInfoForChangeError(changedHolderKey, childViewHolderInt, t2Var);
                            } else {
                                animateChange(t2Var, childViewHolderInt, s1VarB, s1VarB2, z2, z3);
                            }
                        }
                    }
                }
            }
            j3 j3Var = this.mViewInfoStore;
            i3 i3Var = this.mViewInfoProcessCallback;
            androidx.collection.k kVar = j3Var.f3262a;
            for (int size = kVar.size() - 1; size >= 0; size--) {
                t2 t2Var2 = (t2) kVar.keyAt(size);
                h3 h3Var3 = (h3) kVar.removeAt(size);
                int i10 = h3Var3.f3247a;
                if ((i10 & 3) == 3) {
                    RecyclerView recyclerView = ((c1) i3Var).f3157a;
                    recyclerView.mLayout.s0(t2Var2.itemView, recyclerView.mRecycler);
                } else if ((i10 & 1) != 0) {
                    s1 s1Var2 = h3Var3.f3248b;
                    if (s1Var2 == null) {
                        RecyclerView recyclerView2 = ((c1) i3Var).f3157a;
                        recyclerView2.mLayout.s0(t2Var2.itemView, recyclerView2.mRecycler);
                    } else {
                        s1 s1Var3 = h3Var3.f3249c;
                        RecyclerView recyclerView3 = ((c1) i3Var).f3157a;
                        recyclerView3.mRecycler.n(t2Var2);
                        recyclerView3.animateDisappearance(t2Var2, s1Var2, s1Var3);
                    }
                } else if ((i10 & 14) == 14) {
                    ((c1) i3Var).f3157a.animateAppearance(t2Var2, h3Var3.f3248b, h3Var3.f3249c);
                } else if ((i10 & 12) == 12) {
                    s1 s1Var4 = h3Var3.f3248b;
                    s1 s1Var5 = h3Var3.f3249c;
                    c1 c1Var = (c1) i3Var;
                    c1Var.getClass();
                    t2Var2.setIsRecyclable(false);
                    RecyclerView recyclerView4 = c1Var.f3157a;
                    if (recyclerView4.mDataSetHasChangedAfterLayout) {
                        t1 t1Var = recyclerView4.mItemAnimator;
                        if (t1Var != null && t1Var.a(t2Var2, t2Var2, s1Var4, s1Var5)) {
                            recyclerView4.postAnimationRunner();
                        }
                    } else {
                        t1 t1Var2 = recyclerView4.mItemAnimator;
                        if (t1Var2 != null) {
                            y2 y2Var = (y2) t1Var2;
                            int i11 = s1Var4.f3437a;
                            int i12 = s1Var5.f3437a;
                            if (i11 == i12 && s1Var4.f3438b == s1Var5.f3438b) {
                                y2Var.d(t2Var2);
                                zN = false;
                            } else {
                                zN = y2Var.n(t2Var2, i11, s1Var4.f3438b, i12, s1Var5.f3438b);
                            }
                            if (zN) {
                                recyclerView4.postAnimationRunner();
                            }
                        }
                    }
                } else if ((i10 & 4) != 0) {
                    s1 s1Var6 = h3Var3.f3248b;
                    RecyclerView recyclerView5 = ((c1) i3Var).f3157a;
                    recyclerView5.mRecycler.n(t2Var2);
                    recyclerView5.animateDisappearance(t2Var2, s1Var6, null);
                } else if ((i10 & 8) != 0) {
                    ((c1) i3Var).f3157a.animateAppearance(t2Var2, h3Var3.f3248b, h3Var3.f3249c);
                }
                h3Var3.f3247a = 0;
                h3Var3.f3248b = null;
                h3Var3.f3249c = null;
                h3.f3246d.b(h3Var3);
            }
        }
        this.mLastBlackTop = this.mBlackTop;
        this.mBlackTop = -1;
        if (this.mDrawRect && !canScrollVertically(-1) && !canScrollVertically(1)) {
            int itemCount = this.mAdapter.getItemCount() - 1;
            LinearLayoutManager linearLayoutManager = (LinearLayoutManager) this.mLayout;
            boolean z9 = linearLayoutManager.f3093z;
            if (z9 && linearLayoutManager.B) {
                this.mDrawReverse = true;
                i6 = 0;
            } else if (z9 || linearLayoutManager.B) {
                this.mDrawRect = false;
                i6 = -1;
            } else {
                i6 = itemCount;
            }
            if (i6 >= 0 && i6 <= findLastVisibleItemPosition() && (viewD = this.mChildHelper.d(i6)) != null) {
                this.mBlackTop = viewD.getBottom();
            }
        }
        this.mLayout.r0(this.mRecycler);
        p2 p2Var2 = this.mState;
        p2Var2.f3364b = p2Var2.f3367e;
        this.mDataSetHasChangedAfterLayout = false;
        this.mDispatchItemsChangedEvent = false;
        p2Var2.f3372j = false;
        p2Var2.f3373k = false;
        this.mLayout.f3508l = false;
        ArrayList arrayList = this.mRecycler.f3214b;
        if (arrayList != null) {
            arrayList.clear();
        }
        x1 x1Var = this.mLayout;
        if (x1Var.f3513q) {
            x1Var.f3512p = 0;
            x1Var.f3513q = false;
            this.mRecycler.o();
        }
        this.mLayout.k0(this.mState);
        onExitLayoutOrScroll();
        stopInterceptRequestLayout(false);
        j3 j3Var2 = this.mViewInfoStore;
        j3Var2.f3262a.clear();
        j3Var2.f3263b.a();
        int[] iArr = this.mMinMaxLayoutPositions;
        if (didChildRangeChange(iArr[0], iArr[1])) {
            dispatchOnScrolled(0, 0);
        }
        recoverFocusFromState();
        resetFocusInfo();
    }

    private boolean dispatchToOnItemTouchListeners(MotionEvent motionEvent) {
        b2 b2Var = this.mInterceptingOnItemTouchListener;
        if (b2Var == null) {
            if (motionEvent.getAction() == 0) {
                return false;
            }
            return findInterceptingOnItemTouchListener(motionEvent);
        }
        b2Var.a(motionEvent);
        int action = motionEvent.getAction();
        if (action == 3 || action == 1) {
            this.mInterceptingOnItemTouchListener = null;
        }
        return true;
    }

    private void drawGoToTop() {
        this.mGoToTopView.setTranslationY(getScrollY());
        if (this.mGoToTopState == 0 || canScrollUp()) {
            return;
        }
        setupGoToTop(0);
    }

    private int findFirstChildPosition() {
        int iT0;
        x1 x1Var = this.mLayout;
        if (x1Var instanceof LinearLayoutManager) {
            iT0 = ((LinearLayoutManager) x1Var).T0();
        } else if (x1Var instanceof StaggeredGridLayoutManager) {
            iT0 = ((StaggeredGridLayoutManager) this.mLayout).R0()[x1Var.E() == 1 ? ((StaggeredGridLayoutManager) this.mLayout).f3094v - 1 : 0];
        } else {
            iT0 = 0;
        }
        if (iT0 == -1) {
            return 0;
        }
        return iT0;
    }

    private boolean findInterceptingOnItemTouchListener(MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        int size = this.mOnItemTouchListeners.size();
        for (int i6 = 0; i6 < size; i6++) {
            b2 b2Var = this.mOnItemTouchListeners.get(i6);
            if (b2Var.d(motionEvent) && action != 3) {
                this.mInterceptingOnItemTouchListener = b2Var;
                return true;
            }
        }
        return false;
    }

    private void findMinMaxChildLayoutPositions(int[] iArr) {
        int iE = this.mChildHelper.e();
        if (iE == 0) {
            iArr[0] = -1;
            iArr[1] = -1;
            return;
        }
        int i6 = Integer.MAX_VALUE;
        int i10 = Integer.MIN_VALUE;
        for (int i11 = 0; i11 < iE; i11++) {
            t2 childViewHolderInt = getChildViewHolderInt(this.mChildHelper.d(i11));
            if (!childViewHolderInt.shouldIgnore()) {
                int layoutPosition = childViewHolderInt.getLayoutPosition();
                if (layoutPosition < i6) {
                    i6 = layoutPosition;
                }
                if (layoutPosition > i10) {
                    i10 = layoutPosition;
                }
            }
        }
        iArr[0] = i6;
        iArr[1] = i10;
    }

    public static RecyclerView findNestedRecyclerView(View view) {
        if (!(view instanceof ViewGroup)) {
            return null;
        }
        if (view instanceof RecyclerView) {
            return (RecyclerView) view;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        int childCount = viewGroup.getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            RecyclerView recyclerViewFindNestedRecyclerView = findNestedRecyclerView(viewGroup.getChildAt(i6));
            if (recyclerViewFindNestedRecyclerView != null) {
                return recyclerViewFindNestedRecyclerView;
            }
        }
        return null;
    }

    private View findNextViewToFocus() {
        t2 t2VarFindViewHolderForAdapterPosition;
        p2 p2Var = this.mState;
        int i6 = p2Var.f3374l;
        if (i6 == -1) {
            i6 = 0;
        }
        int iB = p2Var.b();
        for (int i10 = i6; i10 < iB; i10++) {
            t2 t2VarFindViewHolderForAdapterPosition2 = findViewHolderForAdapterPosition(i10);
            if (t2VarFindViewHolderForAdapterPosition2 == null) {
                break;
            }
            if (t2VarFindViewHolderForAdapterPosition2.itemView.hasFocusable()) {
                return t2VarFindViewHolderForAdapterPosition2.itemView;
            }
        }
        int iMin = Math.min(iB, i6);
        do {
            iMin--;
            if (iMin < 0 || (t2VarFindViewHolderForAdapterPosition = findViewHolderForAdapterPosition(iMin)) == null) {
                return null;
            }
        } while (!t2VarFindViewHolderForAdapterPosition.itemView.hasFocusable());
        return t2VarFindViewHolderForAdapterPosition.itemView;
    }

    private boolean findSuperClass(ViewParent viewParent, String str) {
        for (Class<?> superclass = viewParent.getClass(); superclass != null; superclass = superclass.getSuperclass()) {
            if (superclass.getSimpleName().equals(str)) {
                return true;
            }
        }
        return false;
    }

    public static t2 getChildViewHolderInt(View view) {
        if (view == null) {
            return null;
        }
        return ((y1) view.getLayoutParams()).f3552e;
    }

    public static void getDecoratedBoundsWithMarginsInt(View view, Rect rect) {
        y1 y1Var = (y1) view.getLayoutParams();
        Rect rect2 = y1Var.f3553h;
        rect.set((view.getLeft() - rect2.left) - ((ViewGroup.MarginLayoutParams) y1Var).leftMargin, (view.getTop() - rect2.top) - ((ViewGroup.MarginLayoutParams) y1Var).topMargin, view.getRight() + rect2.right + ((ViewGroup.MarginLayoutParams) y1Var).rightMargin, view.getBottom() + rect2.bottom + ((ViewGroup.MarginLayoutParams) y1Var).bottomMargin);
    }

    private int getDeepestFocusedViewWithId(View view) {
        int id2 = view.getId();
        while (!view.isFocused() && (view instanceof ViewGroup) && view.hasFocus()) {
            view = ((ViewGroup) view).getFocusedChild();
            if (view.getId() != -1) {
                id2 = view.getId();
            }
        }
        return id2;
    }

    private String getFullClassName(Context context, String str) {
        if (str.charAt(0) == '.') {
            return context.getPackageName() + str;
        }
        if (str.contains(".")) {
            return str;
        }
        return RecyclerView.class.getPackage().getName() + '.' + str;
    }

    private int getPendingAnimFlag() {
        t1 itemAnimator = getItemAnimator();
        if (itemAnimator instanceof r) {
            return ((r) itemAnimator).f3418v;
        }
        return 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getRecyclerViewScreenLocationY() {
        getLocationOnScreen(this.mRecyclerViewOffsets);
        return this.mRecyclerViewOffsets[1];
    }

    private int getRotatedArrowPointerIcon(boolean z2, boolean z3) {
        int i6;
        if (z2) {
            i6 = z3 ? 2 : 3;
        } else {
            i6 = z3 ? 4 : 1;
        }
        float f10 = this.mPointerIconRotation;
        if (f10 == 0.0f) {
            return this.mHoverScrollArrows[androidx.appcompat.widget.b3.g(i6)];
        }
        boolean z9 = f10 < 0.0f;
        int iG = ((androidx.appcompat.widget.b3.g(i6) * (z9 ? -1 : 1)) + ((int) ((f10 + (z9 ? -45 : 45)) / 90.0f))) % 4;
        if (iG == 0) {
            return this.mHoverScrollArrows[iG];
        }
        int[] iArr = this.mHoverScrollArrows;
        if (z9) {
            iG += 4;
        }
        return iArr[iG];
    }

    private y0.t getScrollingChildHelper() {
        if (this.mScrollingChildHelper == null) {
            this.mScrollingChildHelper = new y0.t(this);
        }
        return this.mScrollingChildHelper;
    }

    private float getSplineFlingDistance(int i6) {
        double dLog = Math.log((Math.abs(i6) * 0.35f) / (this.mPhysicalCoef * SCROLL_FRICTION));
        float f10 = DECELERATION_RATE;
        return (float) (Math.exp((((double) f10) / (((double) f10) - 1.0d)) * dLog) * ((double) (this.mPhysicalCoef * SCROLL_FRICTION)));
    }

    private void handleMissingPreInfoForChangeError(long j10, t2 t2Var, t2 t2Var2) {
        int iE = this.mChildHelper.e();
        for (int i6 = 0; i6 < iE; i6++) {
            t2 childViewHolderInt = getChildViewHolderInt(this.mChildHelper.d(i6));
            if (childViewHolderInt != t2Var && getChangedHolderKey(childViewHolderInt) == j10) {
                k1 k1Var = this.mAdapter;
                if (k1Var == null || !k1Var.hasStableIds()) {
                    StringBuilder sb2 = new StringBuilder("Two different ViewHolders have the same change ID. This might happen due to inconsistent Adapter update events or if the LayoutManager lays out the same View multiple times.\n ViewHolder 1:");
                    sb2.append(childViewHolderInt);
                    sb2.append(" \n View Holder 2:");
                    sb2.append(t2Var);
                    throw new IllegalStateException(android.support.v4.media.e.k(this, sb2));
                }
                StringBuilder sb3 = new StringBuilder("Two different ViewHolders have the same stable ID. Stable IDs in your adapter MUST BE unique and SHOULD NOT change.\n ViewHolder 1:");
                sb3.append(childViewHolderInt);
                sb3.append(" \n View Holder 2:");
                sb3.append(t2Var);
                throw new IllegalStateException(android.support.v4.media.e.k(this, sb3));
            }
        }
        Log.e(TAG, "Problem while matching changed view holders with the newones. The pre-layout information for the change holder " + t2Var2 + " cannot be found but it is necessary for " + t2Var + exceptionLabel());
    }

    private boolean hasUpdatedView() {
        int iE = this.mChildHelper.e();
        for (int i6 = 0; i6 < iE; i6++) {
            t2 childViewHolderInt = getChildViewHolderInt(this.mChildHelper.d(i6));
            if (childViewHolderInt != null && !childViewHolderInt.shouldIgnore() && childViewHolderInt.isUpdated()) {
                return true;
            }
        }
        return false;
    }

    private void initAutofill() {
        WeakHashMap weakHashMap = y0.y0.f25901a;
        if (y0.s0.b(this) == 0) {
            y0.s0.l(this, 8);
        }
    }

    private void initChildrenHelper() {
        this.mChildHelper = new j(new c1(this));
    }

    private void initGoToTop(boolean z2, boolean z3) {
        Drawable drawable = this.mContext.getResources().getDrawable(z3 ? com.sec.android.app.launcher.R.drawable.sesl_list_go_to_top_light : com.sec.android.app.launcher.R.drawable.sesl_list_go_to_top_dark);
        this.mGoToTopImage = drawable;
        if (drawable != null) {
            if (this.mGoToTopView == null) {
                this.mGoToTopView = new ImageView(this.mContext);
            }
            this.mGoToTopView.setBackground(this.mContext.getResources().getDrawable(z3 ? com.sec.android.app.launcher.R.drawable.sesl_go_to_top_background_light : com.sec.android.app.launcher.R.drawable.sesl_go_to_top_background_dark, null));
            this.mGoToTopView.setElevation(this.mGoToTopElevation);
            this.mGoToTopView.setImageDrawable(this.mGoToTopImage);
            if (z2) {
                this.mGoToTopView.setAlpha(0.0f);
                if (!this.mEnableGoToTop) {
                    getOverlay().add(this.mGoToTopView);
                }
            } else if (this.mEnableGoToTop) {
                getOverlay().remove(this.mGoToTopView);
            }
            this.mEnableGoToTop = z2;
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
            this.mGoToTopFadeInAnimator = valueAnimatorOfFloat;
            valueAnimatorOfFloat.setDuration(333L);
            this.mGoToTopFadeInAnimator.setInterpolator(e.a.f9124a);
            this.mGoToTopFadeInAnimator.addUpdateListener(new e1(this, 1));
            ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(1.0f, 0.0f);
            this.mGoToTopFadeOutAnimator = valueAnimatorOfFloat2;
            valueAnimatorOfFloat2.setDuration(150L);
            this.mGoToTopFadeOutAnimator.setInterpolator(LINEAR_INTERPOLATOR);
            this.mGoToTopFadeOutAnimator.addUpdateListener(new e1(this, 2));
            this.mGoToTopFadeOutAnimator.addListener(new f1(this, 0));
        }
    }

    private boolean isGoToTopAvailableEnvironment() {
        String string;
        AccessibilityManager accessibilityManager = (AccessibilityManager) getContext().getSystemService("accessibility");
        return (accessibilityManager == null || !accessibilityManager.isEnabled() || (string = Settings.Secure.getString(getContext().getContentResolver(), "enabled_accessibility_services")) == null || !(string.matches("(?i).*com.samsung.accessibility/com.samsung.android.app.talkback.TalkBackService.*") || string.matches("(?i).*com.samsung.android.accessibility.talkback/com.samsung.android.marvin.talkback.TalkBackService.*") || string.matches("(?i).*com.google.android.marvin.talkback.TalkBackService.*") || string.matches("(?i).*com.samsung.accessibility/com.samsung.accessibility.universalswitch.UniversalSwitchService.*"))) && getHeight() > this.mSeslOverlayFeatureHeight;
    }

    private boolean isLockScreenMode() {
        return ((KeyguardManager) this.mContext.getSystemService("keyguard")).inKeyguardRestrictedInputMode();
    }

    private boolean isPreferredNextFocus(View view, View view2, int i6) {
        int i10;
        if (view2 == null || view2 == this || view2 == view || findContainingItemView(view2) == null) {
            return false;
        }
        if (view == null || findContainingItemView(view) == null) {
            return true;
        }
        this.mTempRect.set(0, 0, view.getWidth(), view.getHeight());
        this.mTempRect2.set(0, 0, view2.getWidth(), view2.getHeight());
        offsetDescendantRectToMyCoords(view, this.mTempRect);
        offsetDescendantRectToMyCoords(view2, this.mTempRect2);
        byte b3 = -1;
        int i11 = this.mLayout.E() == 1 ? -1 : 1;
        Rect rect = this.mTempRect;
        int i12 = rect.left;
        Rect rect2 = this.mTempRect2;
        int i13 = rect2.left;
        if ((i12 < i13 || rect.right <= i13) && rect.right < rect2.right) {
            i10 = 1;
        } else {
            int i14 = rect.right;
            int i15 = rect2.right;
            i10 = ((i14 > i15 || i12 >= i15) && i12 > i13) ? -1 : 0;
        }
        int i16 = rect.top;
        int i17 = rect2.top;
        if ((i16 < i17 || rect.bottom <= i17) && rect.bottom < rect2.bottom) {
            b3 = 1;
        } else {
            int i18 = rect.bottom;
            int i19 = rect2.bottom;
            if ((i18 <= i19 && i16 < i19) || i16 <= i17) {
                b3 = 0;
            }
        }
        if (i6 == 1) {
            return b3 < 0 || (b3 == 0 && i10 * i11 < 0);
        }
        if (i6 == 2) {
            return b3 > 0 || (b3 == 0 && i10 * i11 > 0);
        }
        if (i6 == 17) {
            return i10 < 0;
        }
        if (i6 == 33) {
            return b3 < 0;
        }
        if (i6 == 66) {
            return i10 > 0;
        }
        if (i6 == 130) {
            return b3 > 0;
        }
        StringBuilder sb2 = new StringBuilder("Invalid direction: ");
        sb2.append(i6);
        throw new IllegalArgumentException(android.support.v4.media.e.k(this, sb2));
    }

    private boolean isSupportGotoTop() {
        return isGoToTopAvailableEnvironment() && this.mEnableGoToTop;
    }

    private void jumpToPosition(int i6) {
        int i10;
        x1 x1Var = this.mLayout;
        if (!(x1Var instanceof LinearLayoutManager)) {
            scrollToPosition(i6);
            return;
        }
        if ((x1Var instanceof GridLayoutManager) && i6 < (i10 = ((GridLayoutManager) x1Var).M)) {
            i6 = i10;
        }
        ((LinearLayoutManager) x1Var).k1(i6, 0);
    }

    private void multiSelection(int i6, int i10, int i11, int i12, boolean z2) {
        c2 c2Var;
        if (this.mIsNeedPenSelection) {
            if (this.mIsFirstPenMoveEvent) {
                this.mPenDragStartX = i6;
                this.mPenDragStartY = i10;
                this.mIsPenPressed = true;
                float f10 = i6;
                float f11 = i10;
                View viewFindChildViewUnder = findChildViewUnder(f10, f11);
                this.mPenTrackedChild = viewFindChildViewUnder;
                if (viewFindChildViewUnder == null) {
                    View viewSeslFindNearChildViewUnder = seslFindNearChildViewUnder(f10, f11);
                    this.mPenTrackedChild = viewSeslFindNearChildViewUnder;
                    if (viewSeslFindNearChildViewUnder == null) {
                        Log.e(TAG, "multiSelection, mPenTrackedChild is NULL");
                        this.mIsPenPressed = false;
                        this.mIsFirstPenMoveEvent = false;
                        return;
                    }
                }
                this.mPenTrackedChildPosition = getChildLayoutPosition(this.mPenTrackedChild);
                this.mPenDistanceFromTrackedChildTop = this.mPenDragStartY - this.mPenTrackedChild.getTop();
                this.mIsFirstPenMoveEvent = false;
            }
            if (this.mPenDragStartX == 0 && this.mPenDragStartY == 0) {
                this.mPenDragStartX = i6;
                this.mPenDragStartY = i10;
                this.mIsPenPressed = true;
            }
            this.mPenDragEndX = i6;
            this.mPenDragEndY = i10;
            if (i10 < 0) {
                this.mPenDragEndY = 0;
            } else if (i10 > i12) {
                this.mPenDragEndY = i12;
            }
            int i13 = this.mPenDragStartX;
            this.mPenDragBlockLeft = i13 < i6 ? i13 : i6;
            int i14 = this.mPenDragStartY;
            int i15 = this.mPenDragEndY;
            this.mPenDragBlockTop = i14 < i15 ? i14 : i15;
            if (i6 <= i13) {
                i6 = i13;
            }
            this.mPenDragBlockRight = i6;
            if (i15 > i14) {
                i14 = i15;
            }
            this.mPenDragBlockBottom = i14;
            z2 = true;
        }
        if (z2) {
            if (i10 <= i11 + this.mHoverTopAreaHeight) {
                if (!this.mHoverAreaEnter) {
                    this.mHoverAreaEnter = true;
                    this.mHoverScrollStartTime = System.currentTimeMillis();
                    c2 c2Var2 = this.mScrollListener;
                    if (c2Var2 != null) {
                        c2Var2.a(this, 1);
                    }
                }
                if (!this.mHoverHandler.hasMessages(0)) {
                    this.mHoverRecognitionStartTime = System.currentTimeMillis();
                    this.mHoverScrollDirection = 2;
                    this.mHoverHandler.sendEmptyMessage(0);
                }
            } else if (i10 >= (i12 - this.mHoverBottomAreaHeight) - this.mRemainNestedScrollRange) {
                if (!this.mHoverAreaEnter) {
                    this.mHoverAreaEnter = true;
                    this.mHoverScrollStartTime = System.currentTimeMillis();
                    c2 c2Var3 = this.mScrollListener;
                    if (c2Var3 != null) {
                        c2Var3.a(this, 1);
                    }
                }
                if (!this.mHoverHandler.hasMessages(0)) {
                    this.mHoverRecognitionStartTime = System.currentTimeMillis();
                    this.mHoverScrollDirection = 1;
                    this.mHoverHandler.sendEmptyMessage(0);
                }
            } else {
                if (this.mHoverAreaEnter && (c2Var = this.mScrollListener) != null) {
                    c2Var.a(this, 0);
                }
                this.mHoverScrollStartTime = 0L;
                this.mHoverRecognitionStartTime = 0L;
                this.mHoverAreaEnter = false;
                if (this.mHoverHandler.hasMessages(0)) {
                    this.mHoverHandler.removeMessages(0);
                    if (this.mScrollState == 1) {
                        setScrollState(0);
                    }
                }
                this.mIsHoverOverscrolled = false;
            }
            if (this.mIsPenDragBlockEnabled) {
                invalidate();
            }
        }
    }

    private void multiSelectionEnd(int i6, int i10) {
        boolean z2 = this.mIsPenPressed;
        this.mIsPenPressed = false;
        this.mIsFirstPenMoveEvent = true;
        this.mPenDragSelectedViewPosition = -1;
        this.mPenDragSelectedItemArray.clear();
        this.mPenDragStartX = 0;
        this.mPenDragStartY = 0;
        this.mPenDragEndX = 0;
        this.mPenDragEndY = 0;
        this.mPenDragBlockLeft = 0;
        this.mPenDragBlockTop = 0;
        this.mPenDragBlockRight = 0;
        this.mPenDragBlockBottom = 0;
        this.mPenTrackedChild = null;
        this.mPenDistanceFromTrackedChildTop = 0;
        if (this.mIsPenDragBlockEnabled) {
            invalidate();
        }
        if (this.mHoverHandler.hasMessages(0)) {
            this.mHoverHandler.removeMessages(0);
        }
    }

    private void nestedScrollByInternal(int i6, int i10, MotionEvent motionEvent, int i11) {
        x1 x1Var = this.mLayout;
        if (x1Var == null) {
            Log.e(TAG, "Cannot scroll without a LayoutManager set. Call setLayoutManager with a non-null argument.");
            return;
        }
        if (this.mLayoutSuppressed) {
            return;
        }
        int[] iArr = this.mReusableIntPair;
        iArr[0] = 0;
        iArr[1] = 0;
        boolean zH = x1Var.h();
        boolean zI = this.mLayout.i();
        int i12 = zI ? (zH ? 1 : 0) | 2 : zH ? 1 : 0;
        float height = motionEvent == null ? getHeight() / 2.0f : motionEvent.getY();
        float width = motionEvent == null ? getWidth() / 2.0f : motionEvent.getX();
        int iReleaseHorizontalGlow = i6 - releaseHorizontalGlow(i6, height);
        int iReleaseVerticalGlow = i10 - releaseVerticalGlow(i10, width);
        startNestedScroll(i12, i11);
        if (dispatchNestedPreScroll(zH ? iReleaseHorizontalGlow : 0, zI ? iReleaseVerticalGlow : 0, this.mReusableIntPair, this.mScrollOffset, i11)) {
            int[] iArr2 = this.mReusableIntPair;
            iReleaseHorizontalGlow -= iArr2[0];
            iReleaseVerticalGlow -= iArr2[1];
        }
        scrollByInternal(zH ? iReleaseHorizontalGlow : 0, zI ? iReleaseVerticalGlow : 0, motionEvent, i11);
        f0 f0Var = this.mGapWorker;
        if (f0Var != null && (iReleaseHorizontalGlow != 0 || iReleaseVerticalGlow != 0)) {
            f0Var.a(this, iReleaseHorizontalGlow, iReleaseVerticalGlow);
        }
        stopNestedScroll(i11);
    }

    private void onPointerUp(MotionEvent motionEvent) {
        int actionIndex = motionEvent.getActionIndex();
        if (motionEvent.getPointerId(actionIndex) == this.mScrollPointerId) {
            int i6 = actionIndex == 0 ? 1 : 0;
            this.mScrollPointerId = motionEvent.getPointerId(i6);
            int x2 = (int) (motionEvent.getX(i6) + 0.5f);
            this.mLastTouchX = x2;
            this.mInitialTouchX = x2;
            int y2 = (int) (motionEvent.getY(i6) + 0.5f);
            this.mLastTouchY = y2;
            this.mInitialTouchY = y2;
        }
    }

    private boolean pageScroll(int i6) {
        int iFindFirstVisibleItemPosition;
        k1 k1Var = this.mAdapter;
        int i10 = 0;
        if (k1Var == null) {
            Log.e(TAG, "No adapter attached; skipping pageScroll");
            return false;
        }
        int itemCount = k1Var.getItemCount();
        if (itemCount <= 0) {
            return false;
        }
        int i11 = 3;
        if (i6 == 0) {
            iFindFirstVisibleItemPosition = findFirstVisibleItemPosition() - getChildCount();
        } else if (i6 == 1) {
            iFindFirstVisibleItemPosition = findLastVisibleItemPosition() + getChildCount();
        } else if (i6 == 2) {
            iFindFirstVisibleItemPosition = 0;
        } else {
            if (i6 != 3) {
                return false;
            }
            iFindFirstVisibleItemPosition = itemCount - 1;
        }
        int i12 = itemCount - 1;
        if (iFindFirstVisibleItemPosition > i12) {
            i10 = i12;
        } else if (iFindFirstVisibleItemPosition >= 0) {
            i10 = iFindFirstVisibleItemPosition;
        }
        this.mLayout.f3504h.scrollToPosition(i10);
        this.mLayout.f3504h.post(new h1(this, i11));
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void playGotoToFadeIn() {
        if (this.mGoToTopFadeInAnimator.isRunning()) {
            return;
        }
        if (this.mGoToTopFadeOutAnimator.isRunning()) {
            this.mGoToTopFadeOutAnimator.cancel();
        }
        if (this.mGoToTopImage.getAlpha() < 255) {
            this.mGoToTopImage.setAlpha(ScoverState.TYPE_NFC_SMART_COVER);
        }
        this.mGoToTopFadeInAnimator.setFloatValues(this.mGoToTopView.getAlpha(), 1.0f);
        this.mGoToTopFadeInAnimator.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void playGotoToFadeOut() {
        if (this.mGoToTopFadeOutAnimator.isRunning()) {
            return;
        }
        if (this.mGoToTopFadeInAnimator.isRunning()) {
            this.mGoToTopFadeOutAnimator.cancel();
        }
        this.mGoToTopFadeOutAnimator.setFloatValues(this.mGoToTopView.getAlpha(), 0.0f);
        this.mGoToTopFadeOutAnimator.start();
    }

    private boolean predictiveItemAnimationsEnabled() {
        return this.mItemAnimator != null && this.mLayout.I0();
    }

    private void processAdapterUpdatesAndSetAnimationFlags() {
        boolean z2;
        boolean z3 = false;
        if (this.mDataSetHasChangedAfterLayout) {
            b bVar = this.mAdapterHelper;
            bVar.l(bVar.f3116b);
            bVar.l(bVar.f3117c);
            bVar.f3120f = 0;
            if (this.mDispatchItemsChangedEvent) {
                this.mLayout.e0();
            }
        }
        if (predictiveItemAnimationsEnabled()) {
            this.mAdapterHelper.j();
        } else {
            this.mAdapterHelper.c();
        }
        boolean z9 = this.mItemsAddedOrRemoved || this.mItemsChanged;
        this.mState.f3372j = this.mFirstLayoutComplete && this.mItemAnimator != null && ((z2 = this.mDataSetHasChangedAfterLayout) || z9 || this.mLayout.f3508l) && (!z2 || this.mAdapter.hasStableIds());
        p2 p2Var = this.mState;
        if (p2Var.f3372j && z9 && !this.mDataSetHasChangedAfterLayout && predictiveItemAnimationsEnabled()) {
            z3 = true;
        }
        p2Var.f3373k = z3;
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0040  */
    /* JADX WARN: Code duplicated, block: B:13:0x0056  */
    /* JADX WARN: Code duplicated, block: B:15:0x005a  */
    /* JADX WARN: Code duplicated, block: B:16:0x0071  */
    private void pullGlows(float f10, float f11, float f12, float f13) {
        boolean z2;
        boolean z3 = true;
        if (f11 >= 0.0f) {
            if (f11 > 0.0f) {
                ensureRightGlow();
                zn.a.R(this.mRightGlow, f11 / getWidth(), f12 / getHeight());
            } else {
                z2 = false;
            }
            if (f13 < 0.0f) {
                ensureTopGlow();
                zn.a.R(this.mTopGlow, (-f13) / getHeight(), f10 / getWidth());
            } else if (f13 > 0.0f) {
                ensureBottomGlow();
                zn.a.R(this.mBottomGlow, f13 / getHeight(), 1.0f - (f10 / getWidth()));
            } else {
                z3 = z2;
            }
            this.mEdgeEffectByDragging = z3;
            if (z3 && f11 == 0.0f && f13 == 0.0f) {
                return;
            }
            WeakHashMap weakHashMap = y0.y0.f25901a;
            y0.k0.k(this);
        }
        ensureLeftGlow();
        zn.a.R(this.mLeftGlow, (-f11) / getWidth(), 1.0f - (f12 / getHeight()));
        z2 = true;
        if (f13 < 0.0f) {
            ensureTopGlow();
            zn.a.R(this.mTopGlow, (-f13) / getHeight(), f10 / getWidth());
        } else if (f13 > 0.0f) {
            ensureBottomGlow();
            zn.a.R(this.mBottomGlow, f13 / getHeight(), 1.0f - (f10 / getWidth()));
        } else {
            z3 = z2;
        }
        this.mEdgeEffectByDragging = z3;
        if (z3) {
        }
        WeakHashMap weakHashMap2 = y0.y0.f25901a;
        y0.k0.k(this);
    }

    private void recoverFocusFromState() {
        View viewFindViewById;
        if (!this.mPreserveFocusAfterLayout || this.mAdapter == null || !hasFocus() || getDescendantFocusability() == 393216) {
            return;
        }
        if (getDescendantFocusability() == 131072 && isFocused()) {
            return;
        }
        if (!isFocused()) {
            View focusedChild = getFocusedChild();
            if (!IGNORE_DETACHED_FOCUSED_CHILD || (focusedChild.getParent() != null && focusedChild.hasFocus())) {
                if (!this.mChildHelper.j(focusedChild)) {
                    return;
                }
            } else if (this.mChildHelper.e() == 0) {
                requestFocus();
                return;
            }
        }
        View viewFindNextViewToFocus = null;
        t2 t2VarFindViewHolderForItemId = (this.mState.f3375m == -1 || !this.mAdapter.hasStableIds()) ? null : findViewHolderForItemId(this.mState.f3375m);
        if (t2VarFindViewHolderForItemId != null && !this.mChildHelper.j(t2VarFindViewHolderForItemId.itemView) && t2VarFindViewHolderForItemId.itemView.hasFocusable()) {
            viewFindNextViewToFocus = t2VarFindViewHolderForItemId.itemView;
        } else if (this.mChildHelper.e() > 0) {
            viewFindNextViewToFocus = findNextViewToFocus();
        }
        if (viewFindNextViewToFocus != null) {
            int i6 = this.mState.f3376n;
            if (i6 != -1 && (viewFindViewById = viewFindNextViewToFocus.findViewById(i6)) != null && viewFindViewById.isFocusable()) {
                viewFindNextViewToFocus = viewFindViewById;
            }
            viewFindNextViewToFocus.requestFocus();
        }
    }

    private void releaseGlows() {
        boolean zIsFinished;
        EdgeEffect edgeEffect = this.mLeftGlow;
        if (edgeEffect != null) {
            edgeEffect.onRelease();
            zIsFinished = this.mLeftGlow.isFinished();
        } else {
            zIsFinished = false;
        }
        EdgeEffect edgeEffect2 = this.mTopGlow;
        if (edgeEffect2 != null) {
            edgeEffect2.onRelease();
            zIsFinished |= this.mTopGlow.isFinished();
        }
        EdgeEffect edgeEffect3 = this.mRightGlow;
        if (edgeEffect3 != null) {
            edgeEffect3.onRelease();
            zIsFinished |= this.mRightGlow.isFinished();
        }
        EdgeEffect edgeEffect4 = this.mBottomGlow;
        if (edgeEffect4 != null) {
            edgeEffect4.onRelease();
            zIsFinished |= this.mBottomGlow.isFinished();
        }
        if (zIsFinished) {
            WeakHashMap weakHashMap = y0.y0.f25901a;
            y0.k0.k(this);
        }
    }

    private int releaseHorizontalGlow(int i6, float f10) {
        float height = f10 / getHeight();
        float width = i6 / getWidth();
        EdgeEffect edgeEffect = this.mLeftGlow;
        float f11 = 0.0f;
        if (edgeEffect == null || zn.a.t(edgeEffect) == 0.0f) {
            EdgeEffect edgeEffect2 = this.mRightGlow;
            if (edgeEffect2 != null && zn.a.t(edgeEffect2) != 0.0f) {
                if (canScrollHorizontally(1)) {
                    this.mRightGlow.onRelease();
                } else {
                    float fR = zn.a.R(this.mRightGlow, width, height);
                    if (zn.a.t(this.mRightGlow) == 0.0f) {
                        this.mRightGlow.onRelease();
                    }
                    f11 = fR;
                }
                invalidate();
            }
        } else {
            if (canScrollHorizontally(-1)) {
                this.mLeftGlow.onRelease();
            } else {
                float f12 = -zn.a.R(this.mLeftGlow, -width, 1.0f - height);
                if (zn.a.t(this.mLeftGlow) == 0.0f) {
                    this.mLeftGlow.onRelease();
                }
                f11 = f12;
            }
            invalidate();
        }
        return Math.round(f11 * getWidth());
    }

    private int releaseVerticalGlow(int i6, float f10) {
        float width = f10 / getWidth();
        float height = i6 / getHeight();
        EdgeEffect edgeEffect = this.mTopGlow;
        float f11 = 0.0f;
        if (edgeEffect == null || zn.a.t(edgeEffect) == 0.0f) {
            EdgeEffect edgeEffect2 = this.mBottomGlow;
            if (edgeEffect2 != null && zn.a.t(edgeEffect2) != 0.0f) {
                if (canScrollVertically(1)) {
                    this.mBottomGlow.onRelease();
                } else {
                    float fR = zn.a.R(this.mBottomGlow, height, 1.0f - width);
                    if (zn.a.t(this.mBottomGlow) == 0.0f) {
                        this.mBottomGlow.onRelease();
                    }
                    f11 = fR;
                }
                invalidate();
            }
        } else {
            if (canScrollVertically(-1)) {
                this.mTopGlow.onRelease();
            } else {
                float f12 = -zn.a.R(this.mTopGlow, -height, width);
                if (zn.a.t(this.mTopGlow) == 0.0f) {
                    this.mTopGlow.onRelease();
                }
                f11 = f12;
            }
            invalidate();
        }
        return Math.round(f11 * getHeight());
    }

    private void requestChildOnScreen(View view, View view2) {
        View view3 = view2 != null ? view2 : view;
        this.mTempRect.set(0, 0, view3.getWidth(), view3.getHeight());
        ViewGroup.LayoutParams layoutParams = view3.getLayoutParams();
        if (layoutParams instanceof y1) {
            y1 y1Var = (y1) layoutParams;
            if (!y1Var.f3554i) {
                Rect rect = this.mTempRect;
                int i6 = rect.left;
                Rect rect2 = y1Var.f3553h;
                rect.left = i6 - rect2.left;
                rect.right += rect2.right;
                rect.top -= rect2.top;
                rect.bottom += rect2.bottom;
            }
        }
        if (view2 != null) {
            offsetDescendantRectToMyCoords(view2, this.mTempRect);
            offsetRectIntoDescendantCoords(view, this.mTempRect);
        }
        this.mLayout.t0(this, view, this.mTempRect, !this.mFirstLayoutComplete, view2 == null);
    }

    private void resetFocusInfo() {
        p2 p2Var = this.mState;
        p2Var.f3375m = -1L;
        p2Var.f3374l = -1;
        p2Var.f3376n = -1;
    }

    private void resetScroll() {
        VelocityTracker velocityTracker = this.mVelocityTracker;
        if (velocityTracker != null) {
            velocityTracker.clear();
        }
        stopNestedScroll(0);
        releaseGlows();
    }

    private void runLastItemAddDeleteAnim(View view) {
        if (this.mLastItemAddRemoveAnim == null) {
            t1 itemAnimator = getItemAnimator();
            if ((itemAnimator instanceof r) && this.mLastItemAnimTop == -1) {
                this.mLastItemAnimTop = ((r) itemAnimator).w;
            }
            int i6 = 0;
            if (this.mIsSetOnlyAddAnim) {
                this.mLastItemAddRemoveAnim = ValueAnimator.ofInt(this.mLastItemAnimTop, view.getHeight() + ((int) view.getY()));
            } else {
                if (!this.mIsSetOnlyRemoveAnim) {
                    Log.d(TAG, "Not set only add/remove anim");
                    return;
                }
                this.mLastItemAddRemoveAnim = ValueAnimator.ofInt(this.mLastItemAnimTop, view.getBottom());
            }
            this.mLastItemAddRemoveAnim.setDuration(330L);
            this.mLastItemAddRemoveAnim.addListener(this.mAnimListener);
            this.mLastItemAddRemoveAnim.addUpdateListener(new e1(this, i6));
            this.mLastItemAddRemoveAnim.start();
        }
    }

    private void saveFocusInfo() {
        int absoluteAdapterPosition;
        View focusedChild = (this.mPreserveFocusAfterLayout && hasFocus() && this.mAdapter != null) ? getFocusedChild() : null;
        t2 t2VarFindContainingViewHolder = focusedChild != null ? findContainingViewHolder(focusedChild) : null;
        if (t2VarFindContainingViewHolder == null) {
            resetFocusInfo();
            return;
        }
        this.mState.f3375m = this.mAdapter.hasStableIds() ? t2VarFindContainingViewHolder.getItemId() : -1L;
        p2 p2Var = this.mState;
        if (this.mDataSetHasChangedAfterLayout) {
            absoluteAdapterPosition = -1;
        } else {
            absoluteAdapterPosition = t2VarFindContainingViewHolder.isRemoved() ? t2VarFindContainingViewHolder.mOldPosition : t2VarFindContainingViewHolder.getAbsoluteAdapterPosition();
        }
        p2Var.f3374l = absoluteAdapterPosition;
        this.mState.f3376n = getDeepestFocusedViewWithId(t2VarFindContainingViewHolder.itemView);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean seslDispatchNestedScroll(int i6, int i10, int i11, int i12, int[] iArr, int i13, int[] iArr2) {
        return getScrollingChildHelper().e(i6, i10, i11, i12, iArr, i13, iArr2);
    }

    private void setAdapterInternal(k1 k1Var, boolean z2, boolean z3) {
        k1 k1Var2 = this.mAdapter;
        if (k1Var2 != null) {
            k1Var2.unregisterAdapterDataObserver(this.mObserver);
            this.mAdapter.onDetachedFromRecyclerView(this);
        }
        if (!z2 || z3) {
            removeAndRecycleViews();
        }
        b bVar = this.mAdapterHelper;
        bVar.l(bVar.f3116b);
        bVar.l(bVar.f3117c);
        bVar.f3120f = 0;
        k1 k1Var3 = this.mAdapter;
        this.mAdapter = k1Var;
        if (k1Var != null) {
            k1Var.registerAdapterDataObserver(this.mObserver);
            k1Var.onAttachedToRecyclerView(this);
        }
        x1 x1Var = this.mLayout;
        if (x1Var != null) {
            x1Var.V();
        }
        f2 f2Var = this.mRecycler;
        k1 k1Var4 = this.mAdapter;
        f2Var.f3213a.clear();
        f2Var.h();
        f2Var.g(k1Var3, true);
        e2 e2VarC = f2Var.c();
        if (k1Var3 != null) {
            e2VarC.f3196b--;
        }
        if (!z2 && e2VarC.f3196b == 0) {
            e2VarC.a();
        }
        if (k1Var4 != null) {
            e2VarC.f3196b++;
        } else {
            e2VarC.getClass();
        }
        f2Var.f();
        this.mState.f3368f = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setupGoToTop(int i6) {
        if (isGoToTopAvailableEnvironment() && this.mEnableGoToTop) {
            removeCallbacks(this.mAutoHide);
            if (i6 == 1 && !canScrollUp()) {
                i6 = 0;
            }
            if (i6 == -1 && this.mSizeChnage) {
                i6 = (canScrollUp() || canScrollDown()) ? this.mGoToTopLastState : 0;
            } else if (i6 == -1 && (canScrollUp() || canScrollDown())) {
                i6 = 1;
            }
            if (i6 != 0) {
                removeCallbacks(this.mGoToToFadeOutRunnable);
            } else if (i6 != 1) {
                removeCallbacks(this.mGoToToFadeInRunnable);
            }
            if (this.mShowFadeOutGTP == 0 && i6 == 0 && this.mGoToTopLastState != 0) {
                post(this.mGoToToFadeOutRunnable);
            }
            if (i6 != 2) {
                this.mGoToTopView.setPressed(false);
            }
            this.mGoToTopState = i6;
            int width = (((getWidth() - getPaddingLeft()) - getPaddingRight()) / 2) + getPaddingLeft();
            if (i6 != 0) {
                if (i6 == 1 || i6 == 2) {
                    removeCallbacks(this.mGoToToFadeOutRunnable);
                    int height = getHeight();
                    Rect rect = this.mGoToTopRect;
                    int i10 = this.mGoToTopSize;
                    int i11 = this.mGoToTopBottomPadding;
                    int i12 = this.mGoToTopImmersiveBottomPadding;
                    rect.set(width - (i10 / 2), ((height - i10) - i11) - i12, (i10 / 2) + width, (height - i11) - i12);
                }
            } else if (this.mShowFadeOutGTP == 2) {
                this.mGoToTopRect.set(0, 0, 0, 0);
            }
            if (this.mShowFadeOutGTP == 2) {
                this.mShowFadeOutGTP = 0;
            }
            ImageView imageView = this.mGoToTopView;
            Rect rect2 = this.mGoToTopRect;
            imageView.layout(rect2.left, rect2.top, rect2.right, rect2.bottom);
            if (i6 == 1 && (this.mGoToTopLastState == 0 || this.mGoToTopView.getAlpha() == 0.0f || this.mSizeChnage)) {
                post(this.mGoToToFadeInRunnable);
            }
            this.mSizeChnage = false;
            this.mGoToTopLastState = this.mGoToTopState;
        }
    }

    private boolean shouldAbsorb(EdgeEffect edgeEffect, int i6, int i10) {
        if (i6 > 0) {
            return true;
        }
        return getSplineFlingDistance(-i6) < zn.a.t(edgeEffect) * ((float) i10);
    }

    private boolean stopGlowAnimations(MotionEvent motionEvent) {
        boolean z2;
        EdgeEffect edgeEffect = this.mLeftGlow;
        if (edgeEffect == null || zn.a.t(edgeEffect) == 0.0f || canScrollHorizontally(-1)) {
            z2 = false;
        } else {
            zn.a.R(this.mLeftGlow, 0.0f, 1.0f - (motionEvent.getY() / getHeight()));
            z2 = true;
        }
        EdgeEffect edgeEffect2 = this.mRightGlow;
        if (edgeEffect2 != null && zn.a.t(edgeEffect2) != 0.0f && !canScrollHorizontally(1)) {
            zn.a.R(this.mRightGlow, 0.0f, motionEvent.getY() / getHeight());
            z2 = true;
        }
        EdgeEffect edgeEffect3 = this.mTopGlow;
        if (edgeEffect3 != null && zn.a.t(edgeEffect3) != 0.0f && !canScrollVertically(-1)) {
            zn.a.R(this.mTopGlow, 0.0f, motionEvent.getX() / getWidth());
            z2 = true;
        }
        EdgeEffect edgeEffect4 = this.mBottomGlow;
        if (edgeEffect4 == null || zn.a.t(edgeEffect4) == 0.0f || canScrollVertically(1)) {
            return z2;
        }
        zn.a.R(this.mBottomGlow, 0.0f, 1.0f - (motionEvent.getX() / getWidth()));
        return true;
    }

    private void stopScrollersInternal() {
        u0 u0Var;
        s2 s2Var = this.mViewFlinger;
        s2Var.f3445m.removeCallbacks(s2Var);
        s2Var.f3441i.abortAnimation();
        x1 x1Var = this.mLayout;
        if (x1Var == null || (u0Var = x1Var.f3507k) == null) {
            return;
        }
        u0Var.l();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateLongPressMultiSelection(int i6, int i10, boolean z2) {
        int height;
        int i11;
        c2 c2Var;
        int iE = this.mChildHelper.e();
        if (this.mIsFirstMultiSelectionMove) {
            this.mPenDragStartX = i6;
            this.mPenDragStartY = i10;
            float f10 = i6;
            float f11 = i10;
            View viewFindChildViewUnder = findChildViewUnder(f10, f11);
            this.mPenTrackedChild = viewFindChildViewUnder;
            if (viewFindChildViewUnder == null) {
                View viewSeslFindNearChildViewUnder = seslFindNearChildViewUnder(f10, f11);
                this.mPenTrackedChild = viewSeslFindNearChildViewUnder;
                if (viewSeslFindNearChildViewUnder == null) {
                    Log.e(TAG, "updateLongPressMultiSelection, mPenTrackedChild is NULL");
                    this.mIsFirstMultiSelectionMove = false;
                    return;
                }
            }
            int childLayoutPosition = getChildLayoutPosition(this.mPenTrackedChild);
            this.mPenTrackedChildPosition = childLayoutPosition;
            this.mPenDragSelectedViewPosition = childLayoutPosition;
            this.mPenDistanceFromTrackedChildTop = this.mPenDragStartY - this.mPenTrackedChild.getTop();
            this.mIsFirstMultiSelectionMove = false;
        }
        if (this.mIsEnabledPaddingInHoverScroll) {
            i11 = this.mListPadding.top;
            height = getHeight() - this.mListPadding.bottom;
        } else {
            height = getHeight();
            i11 = 0;
        }
        this.mPenDragEndX = i6;
        this.mPenDragEndY = i10;
        if (i10 < 0) {
            this.mPenDragEndY = 0;
        } else if (i10 > height) {
            this.mPenDragEndY = height;
        }
        View viewFindChildViewUnder2 = findChildViewUnder(i6, this.mPenDragEndY);
        if (viewFindChildViewUnder2 == null && (viewFindChildViewUnder2 = seslFindNearChildViewUnder(this.mPenDragEndX, this.mPenDragEndY)) == null) {
            Log.e(TAG, "updateLongPressMultiSelection, touchedView is NULL");
            return;
        }
        int childLayoutPosition2 = getChildLayoutPosition(viewFindChildViewUnder2);
        if (childLayoutPosition2 == -1) {
            Log.e(TAG, "touchedPosition is NO_POSITION");
            return;
        }
        this.mPenDragSelectedViewPosition = childLayoutPosition2;
        int i12 = this.mPenTrackedChildPosition;
        if (i12 < childLayoutPosition2) {
            i12 = childLayoutPosition2;
            childLayoutPosition2 = i12;
        }
        int i13 = this.mPenDragStartX;
        int i14 = this.mPenDragEndX;
        this.mPenDragBlockLeft = i13 < i14 ? i13 : i14;
        int i15 = this.mPenDragStartY;
        int i16 = this.mPenDragEndY;
        this.mPenDragBlockTop = i15 < i16 ? i15 : i16;
        if (i14 > i13) {
            i13 = i14;
        }
        this.mPenDragBlockRight = i13;
        if (i16 > i15) {
            i15 = i16;
        }
        this.mPenDragBlockBottom = i15;
        int i17 = 0;
        while (true) {
            if (i17 >= iE) {
                break;
            }
            View childAt = getChildAt(i17);
            if (childAt != null) {
                this.mPenDragSelectedViewPosition = getChildLayoutPosition(childAt);
                if (childAt.getVisibility() == 0) {
                    int i18 = this.mPenDragSelectedViewPosition;
                    if (childLayoutPosition2 <= i18 && i18 <= i12 && i18 != this.mPenTrackedChildPosition) {
                        if (i18 != -1 && !this.mPenDragSelectedItemArray.contains(Integer.valueOf(i18))) {
                            this.mPenDragSelectedItemArray.add(Integer.valueOf(this.mPenDragSelectedViewPosition));
                        }
                    } else if (i18 != -1 && this.mPenDragSelectedItemArray.contains(Integer.valueOf(i18))) {
                        this.mPenDragSelectedItemArray.remove(Integer.valueOf(this.mPenDragSelectedViewPosition));
                    }
                }
            }
            i17++;
        }
        int i19 = this.mLastTouchY - i10;
        if (z2 && Math.abs(i19) >= this.mTouchSlop) {
            if (i10 <= i11 + this.mHoverTopAreaHeight && i19 > 0) {
                if (!this.mHoverAreaEnter) {
                    this.mHoverAreaEnter = true;
                    this.mHoverScrollStartTime = System.currentTimeMillis();
                    c2 c2Var2 = this.mScrollListener;
                    if (c2Var2 != null) {
                        c2Var2.a(this, 1);
                    }
                }
                if (!this.mHoverHandler.hasMessages(0)) {
                    this.mHoverRecognitionStartTime = System.currentTimeMillis();
                    this.mHoverScrollDirection = 2;
                    this.mHoverHandler.sendEmptyMessage(0);
                }
            } else if (i10 < (height - this.mHoverBottomAreaHeight) - this.mRemainNestedScrollRange || i19 >= 0) {
                if (this.mHoverAreaEnter && (c2Var = this.mScrollListener) != null) {
                    c2Var.a(this, 0);
                }
                this.mHoverScrollStartTime = 0L;
                this.mHoverRecognitionStartTime = 0L;
                this.mHoverAreaEnter = false;
                if (this.mHoverHandler.hasMessages(0)) {
                    this.mHoverHandler.removeMessages(0);
                    if (this.mScrollState == 1) {
                        setScrollState(0);
                    }
                }
                this.mIsHoverOverscrolled = false;
            } else {
                if (!this.mHoverAreaEnter) {
                    this.mHoverAreaEnter = true;
                    this.mHoverScrollStartTime = System.currentTimeMillis();
                    c2 c2Var3 = this.mScrollListener;
                    if (c2Var3 != null) {
                        c2Var3.a(this, 1);
                    }
                }
                if (!this.mHoverHandler.hasMessages(0)) {
                    this.mHoverRecognitionStartTime = System.currentTimeMillis();
                    this.mHoverScrollDirection = 1;
                    this.mHoverHandler.sendEmptyMessage(0);
                }
            }
        }
        invalidate();
    }

    public void absorbGlows(int i6, int i10) {
        if (i6 < 0) {
            ensureLeftGlow();
            if (this.mLeftGlow.isFinished()) {
                this.mLeftGlow.onAbsorb(-i6);
            }
        } else if (i6 > 0) {
            ensureRightGlow();
            if (this.mRightGlow.isFinished()) {
                this.mRightGlow.onAbsorb(i6);
            }
        }
        if (i10 < 0) {
            ensureTopGlow();
            if (this.mTopGlow.isFinished()) {
                this.mTopGlow.onAbsorb(-i10);
            }
        } else if (i10 > 0) {
            ensureBottomGlow();
            if (this.mBottomGlow.isFinished()) {
                this.mBottomGlow.onAbsorb(i10);
            }
        }
        if (i6 == 0 && i10 == 0) {
            return;
        }
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.k0.k(this);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void addFocusables(ArrayList<View> arrayList, int i6, int i10) {
        x1 x1Var = this.mLayout;
        if (x1Var != null) {
            x1Var.getClass();
        }
        super.addFocusables(arrayList, i6, i10);
    }

    public void addItemDecoration(u1 u1Var, int i6) {
        x1 x1Var = this.mLayout;
        if (x1Var != null) {
            x1Var.f("Cannot add item decoration during a scroll  or layout");
        }
        if (this.mItemDecorations.isEmpty()) {
            setWillNotDraw(false);
        }
        if (i6 < 0) {
            this.mItemDecorations.add(u1Var);
        } else {
            this.mItemDecorations.add(i6, u1Var);
        }
        markItemDecorInsetsDirty();
        requestLayout();
    }

    public void addOnChildAttachStateChangeListener(z1 z1Var) {
        if (this.mOnChildAttachStateListeners == null) {
            this.mOnChildAttachStateListeners = new ArrayList();
        }
        this.mOnChildAttachStateListeners.add(z1Var);
    }

    public void addOnItemTouchListener(b2 b2Var) {
        this.mOnItemTouchListeners.add(b2Var);
    }

    public void addOnScrollListener(c2 c2Var) {
        if (this.mScrollListeners == null) {
            this.mScrollListeners = new ArrayList();
        }
        this.mScrollListeners.add(c2Var);
    }

    public void addRecyclerListener(g2 g2Var) {
        k9.a.i(g2Var != null, "'listener' arg cannot be null.");
        this.mRecyclerListeners.add(g2Var);
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0024  */
    public void animateAppearance(t2 t2Var, s1 s1Var, s1 s1Var2) {
        boolean zL;
        t2Var.setIsRecyclable(false);
        y2 y2Var = (y2) this.mItemAnimator;
        if (s1Var != null) {
            y2Var.getClass();
            int i6 = s1Var.f3437a;
            int i10 = s1Var2.f3437a;
            if (i6 == i10 && s1Var.f3438b == s1Var2.f3438b) {
                zL = y2Var.l(t2Var);
            } else {
                zL = y2Var.n(t2Var, i6, s1Var.f3438b, i10, s1Var2.f3438b);
            }
        } else {
            zL = y2Var.l(t2Var);
        }
        if (zL) {
            postAnimationRunner();
        }
    }

    public void animateDisappearance(t2 t2Var, s1 s1Var, s1 s1Var2) {
        boolean zO;
        addAnimatingView(t2Var);
        t2Var.setIsRecyclable(false);
        y2 y2Var = (y2) this.mItemAnimator;
        y2Var.getClass();
        int i6 = s1Var.f3437a;
        int i10 = s1Var.f3438b;
        View view = t2Var.itemView;
        int left = s1Var2 == null ? view.getLeft() : s1Var2.f3437a;
        int top = s1Var2 == null ? view.getTop() : s1Var2.f3438b;
        if (t2Var.isRemoved() || (i6 == left && i10 == top)) {
            zO = y2Var.o(t2Var);
        } else {
            view.layout(left, top, view.getWidth() + left, view.getHeight() + top);
            zO = y2Var.n(t2Var, i6, i10, left, top);
        }
        if (zO) {
            postAnimationRunner();
        }
    }

    public void assertInLayoutOrScroll(String str) {
        if (isComputingLayout()) {
            return;
        }
        if (str != null) {
            throw new IllegalStateException(android.support.v4.media.e.k(this, com.honeyspace.ui.common.parser.a.o(str)));
        }
        throw new IllegalStateException(android.support.v4.media.e.k(this, new StringBuilder("Cannot call this method unless RecyclerView is computing a layout or scrolling")));
    }

    public void assertNotInLayoutOrScroll(String str) {
        if (isComputingLayout()) {
            if (str != null) {
                throw new IllegalStateException(str);
            }
            throw new IllegalStateException(android.support.v4.media.e.k(this, new StringBuilder("Cannot call this method while RecyclerView is computing a layout or scrolling")));
        }
        if (this.mDispatchScrollCounter > 0) {
            Log.w(TAG, "Cannot call this method in a scroll callback. Scroll callbacks mightbe run during a measure & layout pass where you cannot change theRecyclerView data. Any method call that might change the structureof the RecyclerView or the adapter contents should be postponed tothe next frame.", new IllegalStateException(android.support.v4.media.e.k(this, new StringBuilder(""))));
        }
    }

    public boolean canReuseUpdatedViewHolder(t2 t2Var) {
        t1 t1Var = this.mItemAnimator;
        return t1Var == null || t1Var.c(t2Var, t2Var.getUnmodifiedPayloads());
    }

    @Override // android.view.ViewGroup
    public boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return (layoutParams instanceof y1) && this.mLayout.j((y1) layoutParams);
    }

    public void clearOldPositions() {
        int iH = this.mChildHelper.h();
        for (int i6 = 0; i6 < iH; i6++) {
            t2 childViewHolderInt = getChildViewHolderInt(this.mChildHelper.g(i6));
            if (!childViewHolderInt.shouldIgnore()) {
                childViewHolderInt.clearOldPosition();
            }
        }
        f2 f2Var = this.mRecycler;
        ArrayList arrayList = f2Var.f3215c;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            ((t2) arrayList.get(i10)).clearOldPosition();
        }
        ArrayList arrayList2 = f2Var.f3213a;
        int size2 = arrayList2.size();
        for (int i11 = 0; i11 < size2; i11++) {
            ((t2) arrayList2.get(i11)).clearOldPosition();
        }
        ArrayList arrayList3 = f2Var.f3214b;
        if (arrayList3 != null) {
            int size3 = arrayList3.size();
            for (int i12 = 0; i12 < size3; i12++) {
                ((t2) f2Var.f3214b.get(i12)).clearOldPosition();
            }
        }
    }

    public void clearOnChildAttachStateChangeListeners() {
        List<z1> list = this.mOnChildAttachStateListeners;
        if (list != null) {
            list.clear();
        }
    }

    public void clearOnScrollListeners() {
        List<c2> list = this.mScrollListeners;
        if (list != null) {
            list.clear();
        }
    }

    @Override // android.view.View
    public int computeHorizontalScrollExtent() {
        x1 x1Var = this.mLayout;
        if (x1Var != null && x1Var.h()) {
            return this.mLayout.n(this.mState);
        }
        return 0;
    }

    @Override // android.view.View
    public int computeHorizontalScrollOffset() {
        x1 x1Var = this.mLayout;
        if (x1Var != null && x1Var.h()) {
            return this.mLayout.o(this.mState);
        }
        return 0;
    }

    @Override // android.view.View
    public int computeHorizontalScrollRange() {
        x1 x1Var = this.mLayout;
        if (x1Var != null && x1Var.h()) {
            return this.mLayout.p(this.mState);
        }
        return 0;
    }

    @Override // android.view.View
    public int computeVerticalScrollExtent() {
        x1 x1Var = this.mLayout;
        if (x1Var != null && x1Var.i()) {
            return this.mLayout.q(this.mState);
        }
        return 0;
    }

    @Override // android.view.View
    public int computeVerticalScrollOffset() {
        x1 x1Var = this.mLayout;
        if (x1Var != null && x1Var.i()) {
            return this.mLayout.r(this.mState);
        }
        return 0;
    }

    @Override // android.view.View
    public int computeVerticalScrollRange() {
        x1 x1Var = this.mLayout;
        if (x1Var != null && x1Var.i()) {
            return this.mLayout.s(this.mState);
        }
        return 0;
    }

    public void considerReleasingGlowsOnScroll(int i6, int i10) {
        boolean zIsFinished;
        EdgeEffect edgeEffect = this.mLeftGlow;
        if (edgeEffect == null || edgeEffect.isFinished() || i6 <= 0) {
            zIsFinished = false;
        } else {
            this.mLeftGlow.onRelease();
            zIsFinished = this.mLeftGlow.isFinished();
        }
        EdgeEffect edgeEffect2 = this.mRightGlow;
        if (edgeEffect2 != null && !edgeEffect2.isFinished() && i6 < 0) {
            this.mRightGlow.onRelease();
            zIsFinished |= this.mRightGlow.isFinished();
        }
        EdgeEffect edgeEffect3 = this.mTopGlow;
        if (edgeEffect3 != null && !edgeEffect3.isFinished() && i10 > 0) {
            this.mTopGlow.onRelease();
            zIsFinished |= this.mTopGlow.isFinished();
        }
        EdgeEffect edgeEffect4 = this.mBottomGlow;
        if (edgeEffect4 != null && !edgeEffect4.isFinished() && i10 < 0) {
            this.mBottomGlow.onRelease();
            zIsFinished |= this.mBottomGlow.isFinished();
        }
        if (zIsFinished) {
            WeakHashMap weakHashMap = y0.y0.f25901a;
            y0.k0.k(this);
        }
    }

    public int consumeFlingInHorizontalStretch(int i6) {
        return consumeFlingInStretch(i6, this.mLeftGlow, this.mRightGlow, getWidth());
    }

    int consumeFlingInVerticalStretch(int i6) {
        return consumeFlingInStretch(i6, this.mTopGlow, this.mBottomGlow, getHeight());
    }

    public void consumePendingUpdateOperations() {
        if (!this.mFirstLayoutComplete || this.mDataSetHasChangedAfterLayout) {
            u0.m.a(TRACE_ON_DATA_SET_CHANGE_LAYOUT_TAG);
            dispatchLayout();
            u0.m.b();
            return;
        }
        if (this.mAdapterHelper.g()) {
            b bVar = this.mAdapterHelper;
            int i6 = bVar.f3120f;
            if ((i6 & 4) != 0) {
                if (!((i6 & 11) != 0)) {
                    u0.m.a(TRACE_HANDLE_ADAPTER_UPDATES_TAG);
                    startInterceptRequestLayout();
                    onEnterLayoutOrScroll();
                    this.mAdapterHelper.j();
                    if (!this.mLayoutWasDefered) {
                        if (hasUpdatedView()) {
                            dispatchLayout();
                        } else {
                            this.mAdapterHelper.b();
                        }
                    }
                    stopInterceptRequestLayout(true);
                    onExitLayoutOrScroll();
                    u0.m.b();
                    return;
                }
            }
            if (bVar.g()) {
                u0.m.a(TRACE_ON_DATA_SET_CHANGE_LAYOUT_TAG);
                dispatchLayout();
                u0.m.b();
            }
        }
    }

    public void defaultOnMeasure(int i6, int i10) {
        int paddingRight = getPaddingRight() + getPaddingLeft();
        WeakHashMap weakHashMap = y0.y0.f25901a;
        setMeasuredDimension(x1.k(i6, paddingRight, y0.k0.e(this)), x1.k(i10, getPaddingBottom() + getPaddingTop(), y0.k0.d(this)));
    }

    public void dispatchChildAttached(View view) {
        t2 childViewHolderInt = getChildViewHolderInt(view);
        onChildAttachedToWindow(view);
        k1 k1Var = this.mAdapter;
        if (k1Var != null && childViewHolderInt != null) {
            k1Var.onViewAttachedToWindow(childViewHolderInt);
        }
        List<z1> list = this.mOnChildAttachStateListeners;
        if (list != null) {
            for (int size = list.size() - 1; size >= 0; size--) {
                this.mOnChildAttachStateListeners.get(size).c(view);
            }
        }
    }

    public void dispatchChildDetached(View view) {
        t2 childViewHolderInt = getChildViewHolderInt(view);
        onChildDetachedFromWindow(view);
        k1 k1Var = this.mAdapter;
        if (k1Var != null && childViewHolderInt != null) {
            k1Var.onViewDetachedFromWindow(childViewHolderInt);
        }
        List<z1> list = this.mOnChildAttachStateListeners;
        if (list != null) {
            for (int size = list.size() - 1; size >= 0; size--) {
                this.mOnChildAttachStateListeners.get(size).b(view);
            }
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void dispatchDraw(Canvas canvas) {
        View childAt;
        super.dispatchDraw(canvas);
        int size = this.mItemDecorations.size();
        for (int i6 = 0; i6 < size; i6++) {
            this.mItemDecorations.get(i6).i(canvas, this, this.mState);
        }
        if (this.mDrawRect && ((this.mBlackTop != -1 || this.mLastBlackTop != -1) && !canScrollVertically(-1) && (!canScrollVertically(1) || isAnimating()))) {
            ValueAnimator valueAnimator = this.mLastItemAddRemoveAnim;
            if (valueAnimator == null || !valueAnimator.isRunning()) {
                this.mAnimatedBlackTop = this.mBlackTop;
            }
            if (isAnimating()) {
                int pendingAnimFlag = getPendingAnimFlag();
                if (pendingAnimFlag == 8) {
                    this.mIsSetOnlyAddAnim = true;
                } else if (pendingAnimFlag == 1) {
                    this.mIsSetOnlyRemoveAnim = true;
                }
                if (this.mDrawReverse) {
                    childAt = this.mBlackTop != -1 ? this.mChildHelper.d(0) : getChildAt(0);
                } else if (this.mBlackTop != -1) {
                    j jVar = this.mChildHelper;
                    childAt = jVar.d(jVar.e() - 1);
                } else {
                    childAt = getChildAt(getChildCount() - 1);
                }
                if (childAt != null) {
                    if (this.mIsSetOnlyAddAnim || this.mIsSetOnlyRemoveAnim) {
                        runLastItemAddDeleteAnim(childAt);
                    } else {
                        this.mAnimatedBlackTop = childAt.getHeight() + Math.round(childAt.getY());
                    }
                }
                invalidate();
            }
            int i10 = this.mBlackTop;
            if (i10 != -1 || this.mAnimatedBlackTop != i10 || this.mIsSetOnlyAddAnim) {
                canvas.drawRect(0.0f, this.mAnimatedBlackTop, getWidth(), getBottom(), this.mRectPaint);
                if (this.mDrawLastRoundedCorner) {
                    this.mRoundedCorner.e(this.mAnimatedBlackTop, getWidth(), getBottom(), canvas);
                }
            }
        }
        this.mLastItemAnimTop = this.mBlackTop;
    }

    /* JADX WARN: Code duplicated, block: B:171:0x0220  */
    /* JADX WARN: Code duplicated, block: B:18:0x004f  */
    /* JADX WARN: Code duplicated, block: B:269:0x03bf  */
    /* JADX WARN: Code duplicated, block: B:279:0x03e3  */
    /* JADX WARN: Code duplicated, block: B:281:0x03e7  */
    /* JADX WARN: Code duplicated, block: B:283:0x03ed  */
    /* JADX WARN: Code duplicated, block: B:284:0x03f1  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchHoverEvent(MotionEvent motionEvent) {
        boolean zBooleanValue;
        boolean z2;
        int i6;
        int width;
        int i10;
        int i11;
        int i12;
        long j10;
        c2 c2Var;
        int i13;
        if (this.mAdapter == null) {
            Log.d(TAG, "No adapter attached; skipping hover scroll");
            return super.dispatchHoverEvent(motionEvent);
        }
        int action = motionEvent.getAction();
        int toolType = motionEvent.getToolType(0);
        if ((action == 7 || action == 9) && toolType == 2) {
            this.mIsPenHovered = true;
        } else if (action == 10) {
            this.mIsPenHovered = false;
        }
        Method methodC = k9.c.C(TextView.class, "hidden_semIsTextViewHovered", new Class[0]);
        if (methodC != null) {
            Object objM0 = k9.c.m0(null, methodC, new Object[0]);
            if (objM0 instanceof Boolean) {
                zBooleanValue = ((Boolean) objM0).booleanValue();
            } else {
                zBooleanValue = false;
            }
        } else {
            zBooleanValue = false;
        }
        this.mNewTextViewHoverState = zBooleanValue;
        if (!zBooleanValue && this.mOldTextViewHoverState && this.mIsPenDragBlockEnabled && (motionEvent.getButtonState() == 32 || motionEvent.getButtonState() == 2)) {
            this.mIsNeedPenSelectIconSet = true;
        } else {
            this.mIsNeedPenSelectIconSet = false;
        }
        this.mOldTextViewHoverState = this.mNewTextViewHoverState;
        if (action == 9 || this.mHoverScrollStateChanged) {
            this.mNeedsHoverScroll = true;
            this.mHoverScrollStateChanged = false;
            if (this.mHasNestedScrollRange) {
                adjustNestedScrollRange();
            }
            if (!this.mHoverScrollEnable) {
                this.mNeedsHoverScroll = false;
            }
            if (this.mNeedsHoverScroll && toolType == 2) {
                boolean z3 = Settings.System.getInt(this.mContext.getContentResolver(), gi.k.z(), 0) == 1;
                try {
                    z2 = Settings.System.getInt(this.mContext.getContentResolver(), "car_mode_on") == 1;
                } catch (Settings.SettingNotFoundException unused) {
                    Log.i(TAG, "dispatchHoverEvent car_mode_on SettingNotFoundException");
                }
                if (!z3 || z2) {
                    this.mNeedsHoverScroll = false;
                }
                if (z3 && this.mIsPenDragBlockEnabled && !this.mIsPenSelectPointerSetted && (motionEvent.getButtonState() == 32 || motionEvent.getButtonState() == 2)) {
                    showPointerIcon(motionEvent, xn.s.w());
                    this.mIsPenSelectPointerSetted = true;
                }
            }
            if (this.mNeedsHoverScroll && toolType == 3) {
                this.mNeedsHoverScroll = false;
            }
        } else if (action == 7) {
            if ((this.mIsPenDragBlockEnabled && !this.mIsPenSelectPointerSetted && motionEvent.getToolType(0) == 2 && (motionEvent.getButtonState() == 32 || motionEvent.getButtonState() == 2)) || this.mIsNeedPenSelectIconSet) {
                showPointerIcon(motionEvent, xn.s.w());
                this.mIsPenSelectPointerSetted = true;
            } else if (this.mIsPenDragBlockEnabled && this.mIsPenSelectPointerSetted && motionEvent.getButtonState() != 32 && motionEvent.getButtonState() != 2) {
                showPointerIcon(motionEvent, xn.s.v());
                this.mIsPenSelectPointerSetted = false;
            }
        } else if (action == 10 && this.mIsPenSelectPointerSetted) {
            showPointerIcon(motionEvent, xn.s.v());
            this.mIsPenSelectPointerSetted = false;
        }
        if (!this.mNeedsHoverScroll) {
            return super.dispatchHoverEvent(motionEvent);
        }
        boolean zH = this.mLayout.h();
        int y2 = (int) (zH ? motionEvent.getY() : motionEvent.getX());
        int x2 = (int) (zH ? motionEvent.getX() : motionEvent.getY());
        if (this.mIsEnabledPaddingInHoverScroll) {
            i6 = this.mListPadding.top;
            width = getHeight() - this.mListPadding.bottom;
        } else {
            i6 = this.mExtraPaddingInTopHoverArea;
            width = zH ? getWidth() : getHeight();
        }
        boolean zCanScrollDown = canScrollDown();
        boolean zCanScrollUp = canScrollUp();
        boolean z9 = motionEvent.getToolType(0) == 2;
        if ((x2 <= this.mHoverTopAreaHeight + i6 || x2 >= (width - this.mHoverBottomAreaHeight) - this.mRemainNestedScrollRange) && y2 > 0) {
            if (y2 <= (zH ? getBottom() : getRight()) && ((zCanScrollUp || zCanScrollDown) && (x2 < i6 || x2 > this.mHoverTopAreaHeight + i6 || zCanScrollUp || !this.mIsHoverOverscrolled))) {
                int i14 = width - this.mHoverBottomAreaHeight;
                int i15 = this.mRemainNestedScrollRange;
                if ((x2 < i14 - i15 || x2 > width - i15 || zCanScrollDown || !this.mIsHoverOverscrolled) && ((!z9 || (motionEvent.getButtonState() != 32 && motionEvent.getButtonState() != 2)) && z9 && !isLockScreenMode())) {
                    if (this.mHasNestedScrollRange && (i12 = this.mRemainNestedScrollRange) > 0 && i12 != this.mNestedScrollRange) {
                        adjustNestedScrollRange();
                    }
                    if (!this.mHoverAreaEnter) {
                        this.mHoverScrollStartTime = System.currentTimeMillis();
                    }
                    if (this.mRemainNestedScrollRange != 0) {
                        Rect rect = new Rect();
                        getLocalVisibleRect(rect);
                        if (width <= rect.bottom) {
                            i10 = 0;
                        } else {
                            i10 = this.mRemainNestedScrollRange;
                        }
                    } else {
                        i10 = 0;
                    }
                    if (action != 7) {
                        if (action == 9) {
                            this.mHoverAreaEnter = true;
                            if (x2 < i6 || x2 > i6 + this.mHoverTopAreaHeight) {
                                if (x2 >= (width - this.mHoverBottomAreaHeight) - i10 && x2 <= width - i10 && !this.mHoverHandler.hasMessages(0)) {
                                    this.mHoverRecognitionStartTime = System.currentTimeMillis();
                                    i11 = 1;
                                    showPointerIcon(motionEvent, getRotatedArrowPointerIcon(true, zH));
                                    this.mHoverScrollDirection = 1;
                                    this.mHoverHandler.sendEmptyMessage(0);
                                    return i11;
                                }
                            } else if (!this.mHoverHandler.hasMessages(0)) {
                                this.mHoverRecognitionStartTime = System.currentTimeMillis();
                                showPointerIcon(motionEvent, getRotatedArrowPointerIcon(false, zH));
                                this.mHoverScrollDirection = 2;
                                this.mHoverHandler.sendEmptyMessage(0);
                            }
                        } else if (action == 10) {
                            if (this.mHoverHandler.hasMessages(0)) {
                                this.mHoverHandler.removeMessages(0);
                            }
                            if (this.mScrollState == 1) {
                                setScrollState(0);
                            }
                            showPointerIcon(motionEvent, xn.s.v());
                            this.mHoverRecognitionStartTime = 0L;
                            this.mHoverScrollStartTime = 0L;
                            this.mIsHoverOverscrolled = false;
                            this.mHoverAreaEnter = false;
                            this.mIsSendHoverScrollState = false;
                            if (this.mHoverScrollStateForListener != 0) {
                                this.mHoverScrollStateForListener = 0;
                                c2 c2Var2 = this.mScrollListener;
                                if (c2Var2 != null) {
                                    c2Var2.a(this, 0);
                                }
                            }
                            return super.dispatchHoverEvent(motionEvent);
                        }
                        return true;
                    }
                    if (!this.mHoverAreaEnter) {
                        this.mHoverAreaEnter = true;
                        motionEvent.setAction(10);
                        return super.dispatchHoverEvent(motionEvent);
                    }
                    if (x2 < i6 || x2 > i6 + this.mHoverTopAreaHeight) {
                        if (x2 < (width - this.mHoverBottomAreaHeight) - i10 || x2 > width - i10) {
                            if (this.mHoverHandler.hasMessages(0)) {
                                this.mHoverHandler.removeMessages(0);
                                if (this.mScrollState == 1) {
                                    setScrollState(0);
                                }
                            }
                            showPointerIcon(motionEvent, xn.s.v());
                            this.mHoverRecognitionStartTime = 0L;
                            this.mHoverScrollStartTime = 0L;
                            this.mIsHoverOverscrolled = false;
                            this.mHoverAreaEnter = false;
                            this.mIsSendHoverScrollState = false;
                        } else if (!this.mHoverHandler.hasMessages(0)) {
                            this.mHoverRecognitionStartTime = System.currentTimeMillis();
                            if (!this.mIsHoverOverscrolled || this.mHoverScrollDirection == 2) {
                                i11 = 1;
                                showPointerIcon(motionEvent, getRotatedArrowPointerIcon(true, zH));
                            } else {
                                i11 = 1;
                            }
                            this.mHoverScrollDirection = i11;
                            this.mHoverHandler.sendEmptyMessage(0);
                            if (isSupportGotoTop() && this.mGoToTopState == 2 && !this.mGoToTopRect.contains(y2, x2)) {
                                this.mGoToTopState = i11;
                                this.mGoToTopView.setPressed(false);
                                autoHide(i11);
                            }
                            return i11;
                        }
                    } else if (!this.mHoverHandler.hasMessages(0)) {
                        this.mHoverRecognitionStartTime = System.currentTimeMillis();
                        if (!this.mIsHoverOverscrolled || this.mHoverScrollDirection == 1) {
                            showPointerIcon(motionEvent, getRotatedArrowPointerIcon(false, zH));
                        }
                        this.mHoverScrollDirection = 2;
                        this.mHoverHandler.sendEmptyMessage(0);
                    }
                    return true;
                }
            }
        }
        if (this.mHasNestedScrollRange && (i13 = this.mRemainNestedScrollRange) > 0 && i13 != this.mNestedScrollRange) {
            adjustNestedScrollRange();
        }
        if (this.mHoverHandler.hasMessages(0)) {
            this.mHoverHandler.removeMessages(0);
            showPointerIcon(motionEvent, xn.s.v());
            if (this.mScrollState == 1) {
                setScrollState(0);
            }
        }
        if ((x2 <= i6 + this.mHoverTopAreaHeight || x2 >= (width - this.mHoverBottomAreaHeight) - this.mRemainNestedScrollRange) && y2 > 0) {
            if (y2 > (zH ? getBottom() : getRight())) {
                this.mIsHoverOverscrolled = false;
            }
        } else {
            this.mIsHoverOverscrolled = false;
        }
        if (!this.mHoverAreaEnter) {
            j10 = 0;
            if (this.mHoverScrollStartTime != 0) {
            }
            this.mHoverRecognitionStartTime = j10;
            this.mHoverScrollStartTime = j10;
            this.mHoverAreaEnter = false;
            this.mIsSendHoverScrollState = false;
            if (action == 10) {
                if (this.mHoverScrollStateForListener != 0) {
                    this.mHoverScrollStateForListener = 0;
                    c2Var = this.mScrollListener;
                    if (c2Var != null) {
                        c2Var.a(this, 0);
                    }
                } else {
                    this.mIsHoverOverscrolled = false;
                }
            }
            return super.dispatchHoverEvent(motionEvent);
        }
        j10 = 0;
        showPointerIcon(motionEvent, xn.s.v());
        this.mHoverRecognitionStartTime = j10;
        this.mHoverScrollStartTime = j10;
        this.mHoverAreaEnter = false;
        this.mIsSendHoverScrollState = false;
        if (action == 10) {
            if (this.mHoverScrollStateForListener != 0) {
                this.mHoverScrollStateForListener = 0;
                c2Var = this.mScrollListener;
                if (c2Var != null) {
                    c2Var.a(this, 0);
                }
            } else {
                this.mIsHoverOverscrolled = false;
            }
        }
        return super.dispatchHoverEvent(motionEvent);
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        int keyCode = keyEvent.getKeyCode();
        if ((keyCode == 19 || keyCode == 20) && keyEvent.getAction() == 0) {
            this.mIsArrowKeyPressed = true;
        }
        return super.dispatchKeyEvent(keyEvent);
    }

    public void dispatchLayout() {
        if (this.mAdapter == null) {
            Log.w(TAG, "No adapter attached; skipping layout");
            return;
        }
        if (this.mLayout == null) {
            Log.e(TAG, "No layout manager attached; skipping layout");
            return;
        }
        boolean z2 = false;
        this.mState.f3371i = false;
        boolean z3 = this.mLastAutoMeasureSkippedDueToExact && !(this.mLastAutoMeasureNonExactMeasuredWidth == getWidth() && this.mLastAutoMeasureNonExactMeasuredHeight == getHeight());
        this.mLastAutoMeasureNonExactMeasuredWidth = 0;
        this.mLastAutoMeasureNonExactMeasuredHeight = 0;
        this.mLastAutoMeasureSkippedDueToExact = false;
        if (this.mState.f3366d == 1) {
            dispatchLayoutStep1();
            this.mLayout.y0(this);
            dispatchLayoutStep2();
        } else {
            b bVar = this.mAdapterHelper;
            if (!bVar.f3117c.isEmpty() && !bVar.f3116b.isEmpty()) {
                z2 = true;
            }
            if (z2 || z3 || this.mLayout.f3516t != getWidth() || this.mLayout.f3517u != getHeight()) {
                this.mLayout.y0(this);
                dispatchLayoutStep2();
            } else {
                this.mLayout.y0(this);
            }
        }
        dispatchLayoutStep3();
    }

    @Override // android.view.View
    public boolean dispatchNestedFling(float f10, float f11, boolean z2) {
        return getScrollingChildHelper().a(f10, f11, z2);
    }

    @Override // android.view.View
    public boolean dispatchNestedPreFling(float f10, float f11) {
        return getScrollingChildHelper().b(f10, f11);
    }

    @Override // android.view.View
    public boolean dispatchNestedPreScroll(int i6, int i10, int[] iArr, int[] iArr2) {
        return getScrollingChildHelper().c(i6, i10, iArr, iArr2, 0);
    }

    @Override // android.view.View
    public boolean dispatchNestedScroll(int i6, int i10, int i11, int i12, int[] iArr) {
        return getScrollingChildHelper().e(i6, i10, i11, i12, iArr, 0, null);
    }

    public void dispatchOnScrollStateChanged(int i6) {
        x1 x1Var = this.mLayout;
        if (x1Var != null) {
            x1Var.n0(i6);
        }
        onScrollStateChanged(i6);
        c2 c2Var = this.mScrollListener;
        if (c2Var != null) {
            c2Var.a(this, i6);
        }
        List<c2> list = this.mScrollListeners;
        if (list != null) {
            for (int size = list.size() - 1; size >= 0; size--) {
                this.mScrollListeners.get(size).a(this, i6);
            }
        }
    }

    public void dispatchOnScrolled(int i6, int i10) {
        this.mDispatchScrollCounter++;
        int scrollX = getScrollX();
        int scrollY = getScrollY();
        onScrollChanged(scrollX, scrollY, scrollX - i6, scrollY - i10);
        onScrolled(i6, i10);
        x2 x2Var = this.mFastScroller;
        if (x2Var != null && this.mAdapter != null && (i6 != 0 || i10 != 0)) {
            x2Var.n(findFirstVisibleItemPosition(), getChildCount(), this.mAdapter.getItemCount());
        }
        if (this.mIndexTipEnabled && this.mIndexTip != null) {
            if (this.mScrollState != 0 && getHeight() > this.mSeslOverlayFeatureHeight) {
                q1 q1Var = this.mIndexTip;
                int i11 = this.mScrollState;
                RecyclerView recyclerView = q1Var.J;
                if (i11 == 1 && recyclerView.mRemainNestedScrollRange != 0 && i10 >= 0) {
                    recyclerView.adjustNestedScrollRange();
                } else if (i10 != 0 && !q1Var.f3404z && recyclerView.canScrollUp() && !recyclerView.mGoToToping && !q1Var.A) {
                    q1Var.c();
                    q1Var.f3404z = true;
                }
            }
            this.mIndexTip.invalidate();
        }
        c2 c2Var = this.mScrollListener;
        if (c2Var != null) {
            c2Var.b(this, i6, i10);
        }
        List<c2> list = this.mScrollListeners;
        if (list != null) {
            for (int size = list.size() - 1; size >= 0; size--) {
                this.mScrollListeners.get(size).b(this, i6, i10);
            }
        }
        this.mDispatchScrollCounter--;
    }

    public void dispatchPendingImportantForAccessibilityChanges() {
        int i6;
        for (int size = this.mPendingAccessibilityImportanceChange.size() - 1; size >= 0; size--) {
            t2 t2Var = this.mPendingAccessibilityImportanceChange.get(size);
            if (t2Var.itemView.getParent() == this && !t2Var.shouldIgnore() && (i6 = t2Var.mPendingAccessibilityState) != -1) {
                View view = t2Var.itemView;
                WeakHashMap weakHashMap = y0.y0.f25901a;
                y0.k0.s(view, i6);
                t2Var.mPendingAccessibilityState = -1;
            }
        }
        this.mPendingAccessibilityImportanceChange.clear();
    }

    @Override // android.view.View
    public boolean dispatchPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        onPopulateAccessibilityEvent(accessibilityEvent);
        return true;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void dispatchRestoreInstanceState(SparseArray<Parcelable> sparseArray) {
        dispatchThawSelfOnly(sparseArray);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void dispatchSaveInstanceState(SparseArray<Parcelable> sparseArray) {
        dispatchFreezeSelfOnly(sparseArray);
    }

    /* JADX WARN: Code duplicated, block: B:105:0x0187  */
    /* JADX WARN: Code duplicated, block: B:28:0x0083  */
    /* JADX WARN: Code duplicated, block: B:31:0x0088  */
    /* JADX WARN: Code duplicated, block: B:48:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:55:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:57:0x00d4  */
    /* JADX WARN: Code duplicated, block: B:59:0x00d9  */
    /* JADX WARN: Code duplicated, block: B:61:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:63:0x00e3  */
    /* JADX WARN: Code duplicated, block: B:67:0x00f0  */
    /* JADX WARN: Code duplicated, block: B:73:0x0103  */
    /* JADX WARN: Code duplicated, block: B:75:0x0107  */
    /* JADX WARN: Code duplicated, block: B:77:0x010e  */
    /* JADX WARN: Code duplicated, block: B:79:0x0113  */
    /* JADX WARN: Code duplicated, block: B:81:0x0139  */
    /* JADX WARN: Code duplicated, block: B:83:0x0143  */
    /* JADX WARN: Code duplicated, block: B:87:0x0153  */
    /* JADX WARN: Code duplicated, block: B:96:0x0173  */
    /* JADX WARN: Code duplicated, block: B:98:0x0177  */
    /* JADX WARN: Code duplicated, block: B:99:0x017b  */
    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        int height;
        int i6;
        boolean z2;
        int i10;
        boolean zBooleanValue;
        if (this.mLayout == null) {
            Log.d(TAG, "No layout manager attached; skipping gototop & multiselection");
            return super.dispatchTouchEvent(motionEvent);
        }
        int actionMasked = motionEvent.getActionMasked();
        int x2 = (int) (motionEvent.getX() + 0.5f);
        int y2 = (int) (motionEvent.getY() + 0.5f);
        boolean z3 = motionEvent.getToolType(0) == 2;
        int i11 = Build.VERSION.SDK_INT;
        boolean z9 = (motionEvent.getButtonState() & 32) != 0;
        if (this.mPenDragSelectedItemArray == null) {
            this.mPenDragSelectedItemArray = new ArrayList<>();
        }
        if (this.mIsEnabledPaddingInHoverScroll) {
            i6 = this.mListPadding.top;
            height = getHeight() - this.mListPadding.bottom;
        } else {
            height = getHeight();
            i6 = 0;
        }
        if (this.mIsPenSelectionEnabled) {
            Method methodC = k9.c.C(TextView.class, "hidden_semIsTextSelectionProgressing", new Class[0]);
            if (methodC != null) {
                Object objM0 = k9.c.m0(null, methodC, new Object[0]);
                if (objM0 instanceof Boolean) {
                    zBooleanValue = ((Boolean) objM0).booleanValue();
                } else {
                    zBooleanValue = false;
                }
            } else {
                zBooleanValue = false;
            }
            if (zBooleanValue) {
                z2 = false;
            } else {
                z2 = true;
            }
        } else {
            z2 = false;
        }
        this.mIsNeedPenSelection = z2;
        if (actionMasked == 0) {
            if ((!z3 && actionMasked != MOTION_EVENT_ACTION_PEN_DOWN) || !z9) {
                if (isSupportGotoTop()) {
                    this.mGoToToping = false;
                }
                if (isSupportGotoTop() && this.mGoToTopState != 2 && this.mGoToTopRect.contains(x2, y2)) {
                    setupGoToTop(2);
                    this.mGoToTopView.setPressed(true);
                    return true;
                }
                if (this.mIsCtrlKeyPressed && motionEvent.getToolType(0) == 3) {
                    this.mIsCtrlMultiSelection = true;
                    this.mIsNeedPenSelection = true;
                    multiSelection(x2, y2, i6, height, false);
                    return true;
                }
                if (this.mIsLongPressMultiSelection) {
                    this.mIsLongPressMultiSelection = false;
                }
            } else if (this.mPenDragSelectedItemArray == null) {
                this.mPenDragSelectedItemArray = new ArrayList<>();
            }
        } else if (actionMasked == 1) {
            if (i11 >= 34 || !z3 || !z9) {
                if (this.mIsCtrlMultiSelection) {
                    multiSelectionEnd(x2, y2);
                    this.mIsCtrlMultiSelection = false;
                    return true;
                }
                if (this.mIsLongPressMultiSelection) {
                    this.mIsFirstMultiSelectionMove = true;
                    this.mPenDragSelectedViewPosition = -1;
                    this.mPenDragStartX = 0;
                    this.mPenDragStartY = 0;
                    this.mPenDragEndX = 0;
                    this.mPenDragEndY = 0;
                    this.mPenDragBlockLeft = 0;
                    this.mPenDragBlockTop = 0;
                    this.mPenDragBlockRight = 0;
                    this.mPenDragBlockBottom = 0;
                    this.mPenDragSelectedItemArray.clear();
                    this.mPenTrackedChild = null;
                    this.mPenDistanceFromTrackedChildTop = 0;
                    if (this.mHoverHandler.hasMessages(0)) {
                        this.mHoverHandler.removeMessages(0);
                        if (this.mScrollState == 1) {
                            setScrollState(0);
                        }
                    }
                    this.mIsHoverOverscrolled = false;
                    invalidate();
                    this.mIsLongPressMultiSelection = false;
                }
            }
            if (!isSupportGotoTop() && this.mGoToTopState == 2) {
                if (canScrollUp()) {
                    Log.d(TAG, " can scroll top ");
                    smoothScrollToPositionJumpIfNeeded(0);
                }
                autoHide(0);
                playSoundEffect(0);
                return true;
            }
            if (this.mIsPenPressed) {
                multiSelectionEnd(x2, y2);
                return true;
            }
            multiSelectionEnd(x2, y2);
        } else if (actionMasked == 2) {
            if ((!z3 && z9) || actionMasked == MOTION_EVENT_ACTION_PEN_MOVE) {
                multiSelection(x2, y2, i6, height, false);
            } else {
                if (this.mIsCtrlMultiSelection) {
                    multiSelection(x2, y2, i6, height, false);
                    return true;
                }
                if (this.mIsLongPressMultiSelection) {
                    updateLongPressMultiSelection(x2, y2, true);
                    return true;
                }
                if (isSupportGotoTop() && this.mGoToTopState == 2) {
                    if (!this.mGoToTopRect.contains(x2, y2)) {
                        this.mGoToTopState = 1;
                        this.mGoToTopView.setPressed(false);
                        autoHide(1);
                    }
                    return true;
                }
            }
        } else if (actionMasked != 3) {
            switch (actionMasked) {
                case MOTION_EVENT_ACTION_PEN_DOWN /* 211 */:
                    if (!z3) {
                        if (this.mPenDragSelectedItemArray == null) {
                            this.mPenDragSelectedItemArray = new ArrayList<>();
                        }
                    } else if (this.mPenDragSelectedItemArray == null) {
                        this.mPenDragSelectedItemArray = new ArrayList<>();
                    }
                    break;
                case MOTION_EVENT_ACTION_PEN_UP /* 212 */:
                    if (!isSupportGotoTop()) {
                    }
                    if (this.mIsPenPressed) {
                        multiSelectionEnd(x2, y2);
                        return true;
                    }
                    multiSelectionEnd(x2, y2);
                    break;
                case MOTION_EVENT_ACTION_PEN_MOVE /* 213 */:
                    if (!z3) {
                        if (this.mIsCtrlMultiSelection) {
                            multiSelection(x2, y2, i6, height, false);
                            return true;
                        }
                        if (this.mIsLongPressMultiSelection) {
                            updateLongPressMultiSelection(x2, y2, true);
                            return true;
                        }
                        if (isSupportGotoTop()) {
                            if (!this.mGoToTopRect.contains(x2, y2)) {
                                this.mGoToTopState = 1;
                                this.mGoToTopView.setPressed(false);
                                autoHide(1);
                            }
                            return true;
                        }
                    } else {
                        if (this.mIsCtrlMultiSelection) {
                            multiSelection(x2, y2, i6, height, false);
                            return true;
                        }
                        if (this.mIsLongPressMultiSelection) {
                            updateLongPressMultiSelection(x2, y2, true);
                            return true;
                        }
                        if (isSupportGotoTop()) {
                            if (!this.mGoToTopRect.contains(x2, y2)) {
                                this.mGoToTopState = 1;
                                this.mGoToTopView.setPressed(false);
                                autoHide(1);
                            }
                            return true;
                        }
                    }
            }
        } else {
            if (isSupportGotoTop() && (i10 = this.mGoToTopState) != 0) {
                if (i10 == 2) {
                    this.mGoToTopState = 1;
                }
                this.mGoToTopView.setPressed(false);
            }
            if (i11 >= 34) {
                if (this.mIsCtrlMultiSelection) {
                    multiSelectionEnd(x2, y2);
                    this.mIsCtrlMultiSelection = false;
                    return true;
                }
                if (this.mIsLongPressMultiSelection) {
                    this.mIsFirstMultiSelectionMove = true;
                    this.mPenDragSelectedViewPosition = -1;
                    this.mPenDragStartX = 0;
                    this.mPenDragStartY = 0;
                    this.mPenDragEndX = 0;
                    this.mPenDragEndY = 0;
                    this.mPenDragBlockLeft = 0;
                    this.mPenDragBlockTop = 0;
                    this.mPenDragBlockRight = 0;
                    this.mPenDragBlockBottom = 0;
                    this.mPenDragSelectedItemArray.clear();
                    this.mPenTrackedChild = null;
                    this.mPenDistanceFromTrackedChildTop = 0;
                    if (this.mHoverHandler.hasMessages(0)) {
                        this.mHoverHandler.removeMessages(0);
                        if (this.mScrollState == 1) {
                            setScrollState(0);
                        }
                    }
                    this.mIsHoverOverscrolled = false;
                    invalidate();
                    this.mIsLongPressMultiSelection = false;
                }
            } else {
                if (this.mIsCtrlMultiSelection) {
                    multiSelectionEnd(x2, y2);
                    this.mIsCtrlMultiSelection = false;
                    return true;
                }
                if (this.mIsLongPressMultiSelection) {
                    this.mIsFirstMultiSelectionMove = true;
                    this.mPenDragSelectedViewPosition = -1;
                    this.mPenDragStartX = 0;
                    this.mPenDragStartY = 0;
                    this.mPenDragEndX = 0;
                    this.mPenDragEndY = 0;
                    this.mPenDragBlockLeft = 0;
                    this.mPenDragBlockTop = 0;
                    this.mPenDragBlockRight = 0;
                    this.mPenDragBlockBottom = 0;
                    this.mPenDragSelectedItemArray.clear();
                    this.mPenTrackedChild = null;
                    this.mPenDistanceFromTrackedChildTop = 0;
                    if (this.mHoverHandler.hasMessages(0)) {
                        this.mHoverHandler.removeMessages(0);
                        if (this.mScrollState == 1) {
                            setScrollState(0);
                        }
                    }
                    this.mIsHoverOverscrolled = false;
                    invalidate();
                    this.mIsLongPressMultiSelection = false;
                }
            }
            if (!isSupportGotoTop()) {
            }
            if (this.mIsPenPressed) {
                multiSelectionEnd(x2, y2);
                return true;
            }
            multiSelectionEnd(x2, y2);
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    @Override // android.view.View
    public void draw(Canvas canvas) {
        boolean z2;
        ImageView imageView;
        super.draw(canvas);
        int size = this.mItemDecorations.size();
        for (int i6 = 0; i6 < size; i6++) {
            this.mItemDecorations.get(i6).h(canvas, this);
        }
        EdgeEffect edgeEffect = this.mLeftGlow;
        if (edgeEffect == null || edgeEffect.isFinished()) {
            z2 = false;
        } else {
            int iSave = canvas.save();
            int paddingBottom = this.mClipToPadding ? getPaddingBottom() : 0;
            canvas.rotate(270.0f);
            canvas.translate((-getHeight()) + paddingBottom, 0.0f);
            EdgeEffect edgeEffect2 = this.mLeftGlow;
            z2 = edgeEffect2 != null && edgeEffect2.draw(canvas);
            canvas.restoreToCount(iSave);
        }
        EdgeEffect edgeEffect3 = this.mTopGlow;
        if (edgeEffect3 != null && !edgeEffect3.isFinished()) {
            int iSave2 = canvas.save();
            if (this.mClipToPadding) {
                canvas.translate(getPaddingLeft(), getPaddingTop());
            }
            EdgeEffect edgeEffect4 = this.mTopGlow;
            z2 |= edgeEffect4 != null && edgeEffect4.draw(canvas);
            canvas.restoreToCount(iSave2);
        }
        EdgeEffect edgeEffect5 = this.mRightGlow;
        if (edgeEffect5 != null && !edgeEffect5.isFinished()) {
            int iSave3 = canvas.save();
            int width = getWidth();
            int paddingTop = this.mClipToPadding ? getPaddingTop() : 0;
            canvas.rotate(90.0f);
            canvas.translate(paddingTop, -width);
            EdgeEffect edgeEffect6 = this.mRightGlow;
            z2 |= edgeEffect6 != null && edgeEffect6.draw(canvas);
            canvas.restoreToCount(iSave3);
        }
        EdgeEffect edgeEffect7 = this.mBottomGlow;
        if (edgeEffect7 != null && !edgeEffect7.isFinished()) {
            int iSave4 = canvas.save();
            canvas.rotate(180.0f);
            if (this.mClipToPadding) {
                canvas.translate(getPaddingRight() + (-getWidth()), getPaddingBottom() + (-getHeight()));
            } else {
                canvas.translate(-getWidth(), -getHeight());
            }
            EdgeEffect edgeEffect8 = this.mBottomGlow;
            z2 |= edgeEffect8 != null && edgeEffect8.draw(canvas);
            canvas.restoreToCount(iSave4);
        }
        if ((z2 || this.mItemAnimator == null || this.mItemDecorations.size() <= 0 || !this.mItemAnimator.j()) ? z2 : true) {
            WeakHashMap weakHashMap = y0.y0.f25901a;
            y0.k0.k(this);
        }
        if (this.mEnableGoToTop) {
            drawGoToTop();
        }
        if (!isGoToTopAvailableEnvironment() && (imageView = this.mGoToTopView) != null && imageView.getAlpha() != 0.0f) {
            this.mGoToTopView.setAlpha(0.0f);
        }
        if (!this.mIsPenDragBlockEnabled || this.mIsLongPressMultiSelection || this.mLayout == null) {
            return;
        }
        if (this.mPenDragBlockLeft == 0 && this.mPenDragBlockTop == 0) {
            return;
        }
        int iFindFirstVisibleItemPosition = findFirstVisibleItemPosition();
        int iFindLastVisibleItemPosition = findLastVisibleItemPosition();
        int i10 = this.mPenTrackedChildPosition;
        if (i10 >= iFindFirstVisibleItemPosition && i10 <= iFindLastVisibleItemPosition) {
            View viewU = this.mLayout.u(i10);
            this.mPenTrackedChild = viewU;
            this.mPenDragStartY = (viewU != null ? viewU.getTop() : 0) + this.mPenDistanceFromTrackedChildTop;
        }
        int i11 = this.mPenDragStartY;
        int i12 = this.mPenDragEndY;
        int i13 = i11 < i12 ? i11 : i12;
        this.mPenDragBlockTop = i13;
        if (i12 > i11) {
            i11 = i12;
        }
        this.mPenDragBlockBottom = i11;
        this.mPenDragBlockRect.set(this.mPenDragBlockLeft, i13, this.mPenDragBlockRight, i11);
        this.mPenDragBlockImage.setBounds(this.mPenDragBlockRect);
        this.mPenDragBlockImage.draw(canvas);
    }

    @Override // android.view.ViewGroup
    public boolean drawChild(Canvas canvas, View view, long j10) {
        return super.drawChild(canvas, view, j10);
    }

    public void ensureBottomGlow() {
        if (this.mBottomGlow != null) {
            return;
        }
        ((q2) this.mEdgeEffectFactory).getClass();
        EdgeEffect edgeEffect = new EdgeEffect(getContext());
        this.mBottomGlow = edgeEffect;
        if (this.mClipToPadding) {
            edgeEffect.setSize((getMeasuredWidth() - getPaddingLeft()) - getPaddingRight(), (getMeasuredHeight() - getPaddingTop()) - getPaddingBottom());
        } else {
            edgeEffect.setSize(getMeasuredWidth(), getMeasuredHeight());
        }
    }

    public void ensureLeftGlow() {
        if (this.mLeftGlow != null) {
            return;
        }
        ((q2) this.mEdgeEffectFactory).getClass();
        EdgeEffect edgeEffect = new EdgeEffect(getContext());
        this.mLeftGlow = edgeEffect;
        if (this.mClipToPadding) {
            edgeEffect.setSize((getMeasuredHeight() - getPaddingTop()) - getPaddingBottom(), (getMeasuredWidth() - getPaddingLeft()) - getPaddingRight());
        } else {
            edgeEffect.setSize(getMeasuredHeight(), getMeasuredWidth());
        }
    }

    public void ensureRightGlow() {
        if (this.mRightGlow != null) {
            return;
        }
        ((q2) this.mEdgeEffectFactory).getClass();
        EdgeEffect edgeEffect = new EdgeEffect(getContext());
        this.mRightGlow = edgeEffect;
        if (this.mClipToPadding) {
            edgeEffect.setSize((getMeasuredHeight() - getPaddingTop()) - getPaddingBottom(), (getMeasuredWidth() - getPaddingLeft()) - getPaddingRight());
        } else {
            edgeEffect.setSize(getMeasuredHeight(), getMeasuredWidth());
        }
    }

    public void ensureTopGlow() {
        if (this.mTopGlow != null) {
            return;
        }
        ((q2) this.mEdgeEffectFactory).getClass();
        EdgeEffect edgeEffect = new EdgeEffect(getContext());
        this.mTopGlow = edgeEffect;
        if (this.mClipToPadding) {
            edgeEffect.setSize((getMeasuredWidth() - getPaddingLeft()) - getPaddingRight(), (getMeasuredHeight() - getPaddingTop()) - getPaddingBottom());
        } else {
            edgeEffect.setSize(getMeasuredWidth(), getMeasuredHeight());
        }
    }

    public String exceptionLabel() {
        return " " + super.toString() + ", adapter:" + this.mAdapter + ", layout:" + this.mLayout + ", context:" + getContext();
    }

    public final void fillRemainingScrollValues(p2 p2Var) {
        if (getScrollState() != 2) {
            p2Var.getClass();
            return;
        }
        OverScroller overScroller = this.mViewFlinger.f3441i;
        overScroller.getFinalX();
        overScroller.getCurrX();
        p2Var.getClass();
        overScroller.getFinalY();
        overScroller.getCurrY();
    }

    public View findChildViewUnder(float f10, float f11) {
        for (int iE = this.mChildHelper.e() - 1; iE >= 0; iE--) {
            View viewD = this.mChildHelper.d(iE);
            float translationX = viewD.getTranslationX();
            float translationY = viewD.getTranslationY();
            if (f10 >= viewD.getLeft() + translationX && f10 <= viewD.getRight() + translationX && f11 >= viewD.getTop() + translationY && f11 <= viewD.getBottom() + translationY) {
                return viewD;
            }
        }
        return null;
    }

    public View findContainingItemView(View view) {
        ViewParent parent = view.getParent();
        while (parent != null && parent != this && (parent instanceof View)) {
            view = parent;
            parent = view.getParent();
        }
        if (parent == this) {
            return view;
        }
        return null;
    }

    public t2 findContainingViewHolder(View view) {
        View viewFindContainingItemView = findContainingItemView(view);
        if (viewFindContainingItemView == null) {
            return null;
        }
        return getChildViewHolder(viewFindContainingItemView);
    }

    public int findFirstVisibleItemPosition() {
        x1 x1Var = this.mLayout;
        if (x1Var instanceof LinearLayoutManager) {
            return ((LinearLayoutManager) x1Var).T0();
        }
        if (x1Var instanceof StaggeredGridLayoutManager) {
            return ((StaggeredGridLayoutManager) x1Var).R0()[0];
        }
        return -1;
    }

    public int findLastVisibleItemPosition() {
        x1 x1Var = this.mLayout;
        if (x1Var instanceof LinearLayoutManager) {
            return ((LinearLayoutManager) x1Var).V0();
        }
        if (!(x1Var instanceof StaggeredGridLayoutManager)) {
            return -1;
        }
        StaggeredGridLayoutManager staggeredGridLayoutManager = (StaggeredGridLayoutManager) x1Var;
        int[] iArr = new int[staggeredGridLayoutManager.f3094v];
        for (int i6 = 0; i6 < staggeredGridLayoutManager.f3094v; i6++) {
            e3 e3Var = staggeredGridLayoutManager.w[i6];
            boolean z2 = e3Var.f3203f.C;
            ArrayList arrayList = e3Var.f3198a;
            iArr[i6] = z2 ? e3Var.e(0, arrayList.size(), true, false) : e3Var.e(arrayList.size() - 1, -1, true, false);
        }
        return iArr[0];
    }

    public t2 findViewHolderForAdapterPosition(int i6) {
        t2 t2Var = null;
        if (this.mDataSetHasChangedAfterLayout) {
            return null;
        }
        int iH = this.mChildHelper.h();
        for (int i10 = 0; i10 < iH; i10++) {
            t2 childViewHolderInt = getChildViewHolderInt(this.mChildHelper.g(i10));
            if (childViewHolderInt != null && !childViewHolderInt.isRemoved() && getAdapterPositionInRecyclerView(childViewHolderInt) == i6) {
                if (!this.mChildHelper.j(childViewHolderInt.itemView)) {
                    return childViewHolderInt;
                }
                t2Var = childViewHolderInt;
            }
        }
        return t2Var;
    }

    public t2 findViewHolderForItemId(long j10) {
        k1 k1Var = this.mAdapter;
        t2 t2Var = null;
        if (k1Var != null && k1Var.hasStableIds()) {
            int iH = this.mChildHelper.h();
            for (int i6 = 0; i6 < iH; i6++) {
                t2 childViewHolderInt = getChildViewHolderInt(this.mChildHelper.g(i6));
                if (childViewHolderInt != null && !childViewHolderInt.isRemoved() && childViewHolderInt.getItemId() == j10) {
                    if (!this.mChildHelper.j(childViewHolderInt.itemView)) {
                        return childViewHolderInt;
                    }
                    t2Var = childViewHolderInt;
                }
            }
        }
        return t2Var;
    }

    public t2 findViewHolderForLayoutPosition(int i6) {
        return findViewHolderForPosition(i6, false);
    }

    @Deprecated
    public t2 findViewHolderForPosition(int i6) {
        return findViewHolderForPosition(i6, false);
    }

    /* JADX WARN: Code duplicated, block: B:157:0x01fb  */
    /* JADX WARN: Code duplicated, block: B:160:0x01ff  */
    /* JADX WARN: Code duplicated, block: B:164:0x020b  */
    /* JADX WARN: Code duplicated, block: B:43:0x0084  */
    /* JADX WARN: Code duplicated, block: B:61:0x00c6  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v1, types: [boolean] */
    /* JADX WARN: Type inference failed for: r1v6 */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v2, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r2v3 */
    public boolean fling(int i6, int i10) {
        int iMax;
        int i11;
        ?? r10;
        boolean z2;
        int minFlingVelocity;
        boolean z3;
        int iK;
        a1 a1VarF;
        PointF pointFA;
        int i12;
        x1 x1Var = this.mLayout;
        if (x1Var == null) {
            Log.e(TAG, "Cannot fling without a LayoutManager set. Call setLayoutManager with a non-null argument.");
            return false;
        }
        if (this.mLayoutSuppressed) {
            return false;
        }
        int iH = x1Var.h();
        boolean zI = this.mLayout.i();
        int i13 = (iH == 0 || Math.abs(i6) < this.mMinFlingVelocity) ? 0 : i6;
        int iMax2 = (!zI || Math.abs(i10) < this.mMinFlingVelocity) ? 0 : i10;
        if (i13 == 0 && iMax2 == 0) {
            return false;
        }
        if (i13 == 0) {
            iMax = 0;
        } else {
            EdgeEffect edgeEffect = this.mLeftGlow;
            if (edgeEffect == null || zn.a.t(edgeEffect) == 0.0f) {
                EdgeEffect edgeEffect2 = this.mRightGlow;
                if (edgeEffect2 == null || zn.a.t(edgeEffect2) == 0.0f) {
                    iMax = 0;
                } else if (shouldAbsorb(this.mRightGlow, i13, getWidth())) {
                    this.mRightGlow.onAbsorb(i13);
                    i13 = 0;
                }
            } else {
                int i14 = -i13;
                if (shouldAbsorb(this.mLeftGlow, i14, getWidth())) {
                    this.mLeftGlow.onAbsorb(i14);
                    i13 = 0;
                }
            }
            iMax = i13;
            i13 = 0;
        }
        if (iMax2 == 0) {
            i11 = iMax2;
            iMax2 = 0;
        } else {
            EdgeEffect edgeEffect3 = this.mTopGlow;
            if (edgeEffect3 == null || zn.a.t(edgeEffect3) == 0.0f) {
                EdgeEffect edgeEffect4 = this.mBottomGlow;
                if (edgeEffect4 == null || zn.a.t(edgeEffect4) == 0.0f) {
                    i11 = iMax2;
                    iMax2 = 0;
                } else if (shouldAbsorb(this.mBottomGlow, iMax2, getHeight())) {
                    this.mBottomGlow.onAbsorb(iMax2);
                    iMax2 = 0;
                }
            } else {
                int i15 = -iMax2;
                if (shouldAbsorb(this.mTopGlow, i15, getHeight())) {
                    this.mTopGlow.onAbsorb(i15);
                    iMax2 = 0;
                }
            }
            i11 = 0;
        }
        if (iMax != 0 || iMax2 != 0) {
            int i16 = this.mMaxFlingVelocity;
            iMax = Math.max(-i16, Math.min(iMax, i16));
            int i17 = this.mMaxFlingVelocity;
            iMax2 = Math.max(-i17, Math.min(iMax2, i17));
            this.mViewFlinger.a(iMax, iMax2);
        }
        int i18 = 1;
        if (i13 == 0 && i11 == 0) {
            return (iMax == 0 && iMax2 == 0) ? false : true;
        }
        float f10 = i13;
        float f11 = i11;
        if (dispatchNestedPreFling(f10, f11)) {
            return false;
        }
        boolean z9 = iH != 0 || zI;
        dispatchNestedFling(f10, f11, z9);
        a2 a2Var = this.mOnFlingListener;
        if (a2Var != null) {
            b1 b1Var = (b1) a2Var;
            x1 layoutManager = b1Var.f3123a.getLayoutManager();
            if (layoutManager == 0 || b1Var.f3123a.getAdapter() == null || (Math.abs(i11) <= (minFlingVelocity = b1Var.f3123a.getMinFlingVelocity()) && Math.abs(i13) <= minFlingVelocity)) {
                z2 = false;
            } else {
                boolean z10 = layoutManager instanceof o2;
                if (z10) {
                    t0 t0Var = !z10 ? null : new t0(b1Var, b1Var.f3123a.getContext(), i18);
                    if (t0Var != null) {
                        int iD = layoutManager.D();
                        if (iD != 0) {
                            if (layoutManager.i()) {
                                a1VarF = b1Var.g(layoutManager);
                            } else {
                                a1VarF = layoutManager.h() ? b1Var.f(layoutManager) : null;
                            }
                            if (a1VarF == null) {
                                iK = -1;
                            } else {
                                int iA = layoutManager.A();
                                int i19 = 0;
                                int i20 = Integer.MIN_VALUE;
                                int i21 = Integer.MAX_VALUE;
                                View view = null;
                                View view2 = null;
                                while (i19 < iA) {
                                    View viewZ = layoutManager.z(i19);
                                    if (viewZ == null) {
                                        i12 = iA;
                                    } else {
                                        i12 = iA;
                                        int iC = b1.c(viewZ, a1VarF);
                                        if (iC <= 0 && iC > i20) {
                                            view2 = viewZ;
                                            i20 = iC;
                                        }
                                        if (iC >= 0 && iC < i21) {
                                            view = viewZ;
                                            i21 = iC;
                                        }
                                    }
                                    i19++;
                                    iA = i12;
                                }
                                boolean z11 = !layoutManager.h() ? i11 <= 0 : i13 <= 0;
                                if (z11 && view != null) {
                                    iK = x1.K(view);
                                } else if (z11 || view2 == null) {
                                    if (z11) {
                                        view = view2;
                                    }
                                    if (view == null) {
                                        iK = -1;
                                    } else {
                                        iK = ((z10 && (pointFA = ((o2) layoutManager).a(layoutManager.D() - 1)) != null && ((pointFA.x > 0.0f ? 1 : (pointFA.x == 0.0f ? 0 : -1)) < 0 || (pointFA.y > 0.0f ? 1 : (pointFA.y == 0.0f ? 0 : -1)) < 0)) == z11 ? -1 : 1) + x1.K(view);
                                        if (iK < 0 || iK >= iD) {
                                            iK = -1;
                                        }
                                    }
                                } else {
                                    iK = x1.K(view2);
                                }
                            }
                        } else {
                            iK = -1;
                        }
                        if (iK == -1) {
                            z3 = false;
                        } else {
                            t0Var.f3461a = iK;
                            layoutManager.H0(t0Var);
                            z3 = true;
                        }
                    } else {
                        z3 = false;
                    }
                } else {
                    z3 = false;
                }
                if (z3) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            }
            r10 = 1;
            if (z2) {
                return true;
            }
        } else {
            r10 = 1;
        }
        if (!z9) {
            return false;
        }
        if (zI) {
            iH = (iH == true ? 1 : 0) | 2;
        }
        startNestedScroll(iH, r10);
        int i22 = this.mMaxFlingVelocity;
        int iMax3 = Math.max(-i22, Math.min(i13, i22));
        int i23 = this.mMaxFlingVelocity;
        this.mViewFlinger.a(iMax3, Math.max(-i23, Math.min(i11, i23)));
        return r10;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public View focusSearch(View view, int i6) {
        View viewY;
        int i10;
        int top;
        int top2;
        boolean z2;
        this.mLayout.getClass();
        boolean z3 = (this.mAdapter == null || this.mLayout == null || isComputingLayout() || this.mLayoutSuppressed) ? false : true;
        FocusFinder focusFinder = FocusFinder.getInstance();
        if (z3 && (i6 == 2 || i6 == 1)) {
            if (this.mLayout.i()) {
                int i11 = i6 == 2 ? 130 : 33;
                z2 = focusFinder.findNextFocus(this, view, i11) == null;
                if (FORCE_ABS_FOCUS_SEARCH_DIRECTION) {
                    i6 = i11;
                }
            } else {
                z2 = false;
            }
            if (!z2 && this.mLayout.h()) {
                int i12 = (this.mLayout.E() == 1) ^ (i6 == 2) ? 66 : 17;
                boolean z9 = focusFinder.findNextFocus(this, view, i12) == null;
                if (FORCE_ABS_FOCUS_SEARCH_DIRECTION) {
                    i6 = i12;
                }
                z2 = z9;
            }
            if (z2) {
                consumePendingUpdateOperations();
                if (findContainingItemView(view) == null) {
                    return null;
                }
                startInterceptRequestLayout();
                this.mLayout.Y(view, i6, this.mRecycler, this.mState);
                stopInterceptRequestLayout(false);
            }
            viewY = focusFinder.findNextFocus(this, view, i6);
        } else {
            View viewFindNextFocus = focusFinder.findNextFocus(this, view, i6);
            if (viewFindNextFocus == null && z3) {
                consumePendingUpdateOperations();
                if (findContainingItemView(view) == null) {
                    return null;
                }
                startInterceptRequestLayout();
                viewY = this.mLayout.Y(view, i6, this.mRecycler, this.mState);
                stopInterceptRequestLayout(false);
            } else {
                viewY = viewFindNextFocus;
            }
        }
        if (viewY != null && !viewY.hasFocusable()) {
            if (getFocusedChild() == null || (i6 == 33 && view != null && view.getBottom() < viewY.getBottom() && !canScrollVertically(-1))) {
                return super.focusSearch(view, i6);
            }
            requestChildOnScreen(viewY, null);
            return view;
        }
        if (!isPreferredNextFocus(view, viewY, i6)) {
            viewY = super.focusSearch(view, i6);
        }
        if (this.mIsArrowKeyPressed && viewY == null && (this.mLayout instanceof StaggeredGridLayoutManager)) {
            if (i6 == 130) {
                top = getFocusedChild().getBottom();
                top2 = getBottom();
            } else {
                if (i6 == 33) {
                    top = getFocusedChild().getTop();
                    top2 = getTop();
                } else {
                    i10 = 0;
                }
                ((StaggeredGridLayoutManager) this.mLayout).j1(i10, this.mRecycler, this.mState);
                this.mIsArrowKeyPressed = false;
            }
            i10 = top - top2;
            ((StaggeredGridLayoutManager) this.mLayout).j1(i10, this.mRecycler, this.mState);
            this.mIsArrowKeyPressed = false;
        }
        return viewY;
    }

    @Override // android.view.ViewGroup
    public ViewGroup.LayoutParams generateDefaultLayoutParams() {
        x1 x1Var = this.mLayout;
        if (x1Var != null) {
            return x1Var.v();
        }
        throw new IllegalStateException(android.support.v4.media.e.k(this, new StringBuilder("RecyclerView has no LayoutManager")));
    }

    @Override // android.view.ViewGroup
    public ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        x1 x1Var = this.mLayout;
        if (x1Var != null) {
            return x1Var.w(getContext(), attributeSet);
        }
        throw new IllegalStateException(android.support.v4.media.e.k(this, new StringBuilder("RecyclerView has no LayoutManager")));
    }

    @Override // android.view.ViewGroup, android.view.View
    public CharSequence getAccessibilityClassName() {
        return "androidx.recyclerview.widget.RecyclerView";
    }

    public k1 getAdapter() {
        return this.mAdapter;
    }

    public int getAdapterPositionInRecyclerView(t2 t2Var) {
        if (t2Var.hasAnyOfTheFlags(524) || !t2Var.isBound()) {
            return -1;
        }
        b bVar = this.mAdapterHelper;
        int i6 = t2Var.mPosition;
        ArrayList arrayList = bVar.f3116b;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            a aVar = (a) arrayList.get(i10);
            int i11 = aVar.f3098a;
            if (i11 != 1) {
                if (i11 == 2) {
                    int i12 = aVar.f3099b;
                    if (i12 <= i6) {
                        int i13 = aVar.f3101d;
                        if (i12 + i13 > i6) {
                            return -1;
                        }
                        i6 -= i13;
                    } else {
                        continue;
                    }
                } else if (i11 == 8) {
                    int i14 = aVar.f3099b;
                    if (i14 == i6) {
                        i6 = aVar.f3101d;
                    } else {
                        if (i14 < i6) {
                            i6--;
                        }
                        if (aVar.f3101d <= i6) {
                            i6++;
                        }
                    }
                }
            } else if (aVar.f3099b <= i6) {
                i6 += aVar.f3101d;
            }
        }
        return i6;
    }

    @Override // android.view.View
    public int getBaseline() {
        x1 x1Var = this.mLayout;
        if (x1Var == null) {
            return super.getBaseline();
        }
        x1Var.getClass();
        return -1;
    }

    public long getChangedHolderKey(t2 t2Var) {
        return this.mAdapter.hasStableIds() ? t2Var.getItemId() : t2Var.mPosition;
    }

    public int getChildAdapterPosition(View view) {
        t2 childViewHolderInt = getChildViewHolderInt(view);
        if (childViewHolderInt != null) {
            return childViewHolderInt.getAbsoluteAdapterPosition();
        }
        return -1;
    }

    @Override // android.view.ViewGroup
    public int getChildDrawingOrder(int i6, int i10) {
        n1 n1Var = this.mChildDrawingOrderCallback;
        if (n1Var == null) {
            return super.getChildDrawingOrder(i6, i10);
        }
        n0 n0Var = (n0) ((y0) n1Var).f3551e;
        View view = n0Var.w;
        if (view == null) {
            return i10;
        }
        int iIndexOfChild = n0Var.f3326x;
        if (iIndexOfChild == -1) {
            iIndexOfChild = n0Var.f3321r.indexOfChild(view);
            n0Var.f3326x = iIndexOfChild;
        }
        if (i10 == i6 - 1) {
            return iIndexOfChild;
        }
        return i10 < iIndexOfChild ? i10 : i10 + 1;
    }

    public long getChildItemId(View view) {
        t2 childViewHolderInt;
        k1 k1Var = this.mAdapter;
        if (k1Var == null || !k1Var.hasStableIds() || (childViewHolderInt = getChildViewHolderInt(view)) == null) {
            return -1L;
        }
        return childViewHolderInt.getItemId();
    }

    public int getChildLayoutPosition(View view) {
        t2 childViewHolderInt = getChildViewHolderInt(view);
        if (childViewHolderInt != null) {
            return childViewHolderInt.getLayoutPosition();
        }
        return -1;
    }

    @Deprecated
    public int getChildPosition(View view) {
        return getChildAdapterPosition(view);
    }

    public t2 getChildViewHolder(View view) {
        ViewParent parent = view.getParent();
        if (parent == null || parent == this) {
            return getChildViewHolderInt(view);
        }
        throw new IllegalArgumentException("View " + view + " is not a direct child of " + this);
    }

    @Override // android.view.ViewGroup
    public boolean getClipToPadding() {
        return this.mClipToPadding;
    }

    public v2 getCompatAccessibilityDelegate() {
        return this.mAccessibilityDelegate;
    }

    public void getDecoratedBoundsWithMargins(View view, Rect rect) {
        getDecoratedBoundsWithMarginsInt(view, rect);
    }

    public o1 getEdgeEffectFactory() {
        return this.mEdgeEffectFactory;
    }

    public t1 getItemAnimator() {
        return this.mItemAnimator;
    }

    public Rect getItemDecorInsetsForChild(View view) {
        y1 y1Var = (y1) view.getLayoutParams();
        boolean z2 = y1Var.f3554i;
        Rect rect = y1Var.f3553h;
        if (!z2) {
            return rect;
        }
        if (this.mState.f3369g && (y1Var.b() || y1Var.f3552e.isInvalid())) {
            return rect;
        }
        rect.set(0, 0, 0, 0);
        int size = this.mItemDecorations.size();
        for (int i6 = 0; i6 < size; i6++) {
            this.mTempRect.set(0, 0, 0, 0);
            this.mItemDecorations.get(i6).f(this.mTempRect, view, this, this.mState);
            int i10 = rect.left;
            Rect rect2 = this.mTempRect;
            rect.left = i10 + rect2.left;
            rect.top += rect2.top;
            rect.right += rect2.right;
            rect.bottom += rect2.bottom;
        }
        y1Var.f3554i = false;
        return rect;
    }

    public u1 getItemDecorationAt(int i6) {
        int itemDecorationCount = getItemDecorationCount();
        if (i6 >= 0 && i6 < itemDecorationCount) {
            return this.mItemDecorations.get(i6);
        }
        throw new IndexOutOfBoundsException(i6 + " is an invalid index for size " + itemDecorationCount);
    }

    public int getItemDecorationCount() {
        return this.mItemDecorations.size();
    }

    public x1 getLayoutManager() {
        return this.mLayout;
    }

    public final k2 getLongPressMultiSelectionListener() {
        return null;
    }

    public int getMaxFlingVelocity() {
        return this.mMaxFlingVelocity;
    }

    public int getMinFlingVelocity() {
        return this.mMinFlingVelocity;
    }

    public long getNanoTime() {
        if (ALLOW_THREAD_GAP_WORK) {
            return System.nanoTime();
        }
        return 0L;
    }

    public a2 getOnFlingListener() {
        return this.mOnFlingListener;
    }

    public boolean getPreserveFocusAfterLayout() {
        return this.mPreserveFocusAfterLayout;
    }

    public e2 getRecycledViewPool() {
        return this.mRecycler.c();
    }

    public int getScrollState() {
        return this.mScrollState;
    }

    public boolean hasFixedSize() {
        return this.mHasFixedSize;
    }

    @Override // android.view.View
    public boolean hasNestedScrollingParent() {
        return getScrollingChildHelper().g(0);
    }

    public boolean hasPendingAdapterUpdates() {
        return !this.mFirstLayoutComplete || this.mDataSetHasChangedAfterLayout || this.mAdapterHelper.g();
    }

    public void initAdapterManager() {
        this.mAdapterHelper = new b(new c1(this));
    }

    public void initFastScroller(StateListDrawable stateListDrawable, Drawable drawable, StateListDrawable stateListDrawable2, Drawable drawable2) {
        if (stateListDrawable == null || drawable == null || stateListDrawable2 == null || drawable2 == null) {
            throw new IllegalArgumentException(android.support.v4.media.e.k(this, new StringBuilder("Trying to set fast scroller without both required drawables.")));
        }
        Resources resources = getContext().getResources();
        new c0(this, stateListDrawable, drawable, stateListDrawable2, drawable2, resources.getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.fastscroll_default_thickness), resources.getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.fastscroll_minimum_range), resources.getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.fastscroll_margin));
    }

    public void invalidateGlows() {
        this.mBottomGlow = null;
        this.mTopGlow = null;
        this.mRightGlow = null;
        this.mLeftGlow = null;
    }

    public void invalidateItemDecorations() {
        if (this.mItemDecorations.size() == 0) {
            return;
        }
        x1 x1Var = this.mLayout;
        if (x1Var != null) {
            x1Var.f("Cannot invalidate item decorations during a scroll or layout");
        }
        markItemDecorInsetsDirty();
        requestLayout();
    }

    public boolean isAccessibilityEnabled() {
        AccessibilityManager accessibilityManager = this.mAccessibilityManager;
        return accessibilityManager != null && accessibilityManager.isEnabled();
    }

    public boolean isAnimating() {
        t1 t1Var = this.mItemAnimator;
        return t1Var != null && t1Var.j();
    }

    @Override // android.view.View
    public boolean isAttachedToWindow() {
        return this.mIsAttached;
    }

    public boolean isComputingLayout() {
        return this.mLayoutOrScrollCounter > 0;
    }

    @Deprecated
    public boolean isLayoutFrozen() {
        return isLayoutSuppressed();
    }

    @Override // android.view.ViewGroup
    public final boolean isLayoutSuppressed() {
        return this.mLayoutSuppressed;
    }

    @Override // android.view.View
    public boolean isNestedScrollingEnabled() {
        return getScrollingChildHelper().f25891d;
    }

    @Override // android.view.View
    public boolean isVerticalScrollBarEnabled() {
        x2 x2Var = this.mFastScroller;
        if (x2Var != null) {
            return !x2Var.j() && super.isVerticalScrollBarEnabled();
        }
        return super.isVerticalScrollBarEnabled();
    }

    public void jumpToPositionForSmoothScroller(int i6) {
        if (this.mLayout == null) {
            return;
        }
        setScrollState(2);
        this.mLayout.w0(i6);
        awakenScrollBars();
    }

    public void markItemDecorInsetsDirty() {
        int iH = this.mChildHelper.h();
        for (int i6 = 0; i6 < iH; i6++) {
            ((y1) this.mChildHelper.g(i6).getLayoutParams()).f3554i = true;
        }
        ArrayList arrayList = this.mRecycler.f3215c;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            y1 y1Var = (y1) ((t2) arrayList.get(i10)).itemView.getLayoutParams();
            if (y1Var != null) {
                y1Var.f3554i = true;
            }
        }
    }

    public void markKnownViewsInvalid() {
        int iH = this.mChildHelper.h();
        for (int i6 = 0; i6 < iH; i6++) {
            t2 childViewHolderInt = getChildViewHolderInt(this.mChildHelper.g(i6));
            if (childViewHolderInt != null && !childViewHolderInt.shouldIgnore()) {
                childViewHolderInt.addFlags(6);
            }
        }
        markItemDecorInsetsDirty();
        f2 f2Var = this.mRecycler;
        ArrayList arrayList = f2Var.f3215c;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            t2 t2Var = (t2) arrayList.get(i10);
            if (t2Var != null) {
                t2Var.addFlags(6);
                t2Var.addChangePayload(null);
            }
        }
        k1 k1Var = f2Var.f3220h.mAdapter;
        if (k1Var == null || !k1Var.hasStableIds()) {
            f2Var.h();
        }
    }

    public void nestedScrollBy(int i6, int i10) {
        nestedScrollByInternal(i6, i10, null, 1);
    }

    public void offsetChildrenHorizontal(int i6) {
        int iE = this.mChildHelper.e();
        for (int i10 = 0; i10 < iE; i10++) {
            this.mChildHelper.d(i10).offsetLeftAndRight(i6);
        }
    }

    public void offsetChildrenVertical(int i6) {
        int iE = this.mChildHelper.e();
        for (int i10 = 0; i10 < iE; i10++) {
            this.mChildHelper.d(i10).offsetTopAndBottom(i6);
        }
    }

    public void offsetPositionRecordsForInsert(int i6, int i10) {
        int iH = this.mChildHelper.h();
        for (int i11 = 0; i11 < iH; i11++) {
            t2 childViewHolderInt = getChildViewHolderInt(this.mChildHelper.g(i11));
            if (childViewHolderInt != null && !childViewHolderInt.shouldIgnore() && childViewHolderInt.mPosition >= i6) {
                childViewHolderInt.offsetPosition(i10, false);
                this.mState.f3368f = true;
            }
        }
        ArrayList arrayList = this.mRecycler.f3215c;
        int size = arrayList.size();
        for (int i12 = 0; i12 < size; i12++) {
            t2 t2Var = (t2) arrayList.get(i12);
            if (t2Var != null && t2Var.mPosition >= i6) {
                t2Var.offsetPosition(i10, true);
            }
        }
        requestLayout();
    }

    public void offsetPositionRecordsForMove(int i6, int i10) {
        int i11;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int iH = this.mChildHelper.h();
        int i18 = -1;
        if (i6 < i10) {
            i12 = i6;
            i11 = i10;
            i13 = -1;
        } else {
            i11 = i6;
            i12 = i10;
            i13 = 1;
        }
        for (int i19 = 0; i19 < iH; i19++) {
            t2 childViewHolderInt = getChildViewHolderInt(this.mChildHelper.g(i19));
            if (childViewHolderInt != null && (i17 = childViewHolderInt.mPosition) >= i12 && i17 <= i11) {
                if (i17 == i6) {
                    childViewHolderInt.offsetPosition(i10 - i6, false);
                } else {
                    childViewHolderInt.offsetPosition(i13, false);
                }
                this.mState.f3368f = true;
            }
        }
        f2 f2Var = this.mRecycler;
        f2Var.getClass();
        if (i6 < i10) {
            i15 = i6;
            i14 = i10;
        } else {
            i14 = i6;
            i18 = 1;
            i15 = i10;
        }
        ArrayList arrayList = f2Var.f3215c;
        int size = arrayList.size();
        for (int i20 = 0; i20 < size; i20++) {
            t2 t2Var = (t2) arrayList.get(i20);
            if (t2Var != null && (i16 = t2Var.mPosition) >= i15 && i16 <= i14) {
                if (i16 == i6) {
                    t2Var.offsetPosition(i10 - i6, false);
                } else {
                    t2Var.offsetPosition(i18, false);
                }
            }
        }
        requestLayout();
    }

    public void offsetPositionRecordsForRemove(int i6, int i10, boolean z2) {
        int i11 = i6 + i10;
        int iH = this.mChildHelper.h();
        for (int i12 = 0; i12 < iH; i12++) {
            t2 childViewHolderInt = getChildViewHolderInt(this.mChildHelper.g(i12));
            if (childViewHolderInt != null && !childViewHolderInt.shouldIgnore()) {
                int i13 = childViewHolderInt.mPosition;
                if (i13 >= i11) {
                    childViewHolderInt.offsetPosition(-i10, z2);
                    this.mState.f3368f = true;
                } else if (i13 >= i6) {
                    childViewHolderInt.flagRemovedAndOffsetPosition(i6 - 1, -i10, z2);
                    this.mState.f3368f = true;
                }
            }
        }
        f2 f2Var = this.mRecycler;
        ArrayList arrayList = f2Var.f3215c;
        int size = arrayList.size();
        while (true) {
            size--;
            if (size < 0) {
                requestLayout();
                return;
            }
            t2 t2Var = (t2) arrayList.get(size);
            if (t2Var != null) {
                int i14 = t2Var.mPosition;
                if (i14 >= i11) {
                    t2Var.offsetPosition(-i10, z2);
                } else if (i14 >= i6) {
                    t2Var.addFlags(8);
                    f2Var.i(size);
                }
            }
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        x2 x2Var;
        super.onAttachedToWindow();
        this.mLayoutOrScrollCounter = 0;
        this.mIsAttached = true;
        this.mFirstLayoutComplete = this.mFirstLayoutComplete && !isLayoutRequested();
        this.mRecycler.f();
        x1 x1Var = this.mLayout;
        if (x1Var != null) {
            x1Var.f3509m = true;
            x1Var.W(this);
        }
        this.mPostedAnimatorRunner = false;
        if (ALLOW_THREAD_GAP_WORK) {
            ThreadLocal threadLocal = f0.f3205k;
            f0 f0Var = (f0) threadLocal.get();
            this.mGapWorker = f0Var;
            if (f0Var == null) {
                this.mGapWorker = new f0();
                WeakHashMap weakHashMap = y0.y0.f25901a;
                Display displayB = y0.l0.b(this);
                float f10 = 60.0f;
                if (!isInEditMode() && displayB != null) {
                    float refreshRate = displayB.getRefreshRate();
                    f10 = refreshRate >= 30.0f ? refreshRate : 60.0f;
                    if (this.mIsNeedCheckLatency) {
                        this.mFrameLatency = 1000.0f / f10;
                        this.mIsNeedCheckLatency = false;
                    }
                }
                f0 f0Var2 = this.mGapWorker;
                f0Var2.f3209i = (long) (1.0E9f / f10);
                threadLocal.set(f0Var2);
            }
            this.mGapWorker.f3207e.add(this);
            x1 x1Var2 = this.mLayout;
            if (x1Var2 == null || x1Var2.E() != 1 || (x2Var = this.mFastScroller) == null) {
                return;
            }
            x2Var.s(getVerticalScrollbarPosition());
        }
    }

    public void onChildAttachedToWindow(View view) {
    }

    public void onChildDetachedFromWindow(View view) {
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        q1 q1Var;
        f0 f0Var;
        super.onDetachedFromWindow();
        t1 t1Var = this.mItemAnimator;
        if (t1Var != null) {
            t1Var.g();
        }
        stopScroll();
        this.mIsAttached = false;
        x1 x1Var = this.mLayout;
        if (x1Var != null) {
            x1Var.f3509m = false;
            x1Var.X(this);
        }
        this.mPendingAccessibilityImportanceChange.clear();
        removeCallbacks(this.mItemAnimatorRunner);
        this.mViewInfoStore.getClass();
        while (h3.f3246d.a() != null) {
        }
        f2 f2Var = this.mRecycler;
        int i6 = 0;
        while (true) {
            ArrayList arrayList = f2Var.f3215c;
            if (i6 >= arrayList.size()) {
                break;
            }
            gi.k.f(((t2) arrayList.get(i6)).itemView);
            i6++;
        }
        f2Var.g(f2Var.f3220h.mAdapter, false);
        for (View view : k9.a.B(this)) {
            e1.a aVar = (e1.a) view.getTag(com.sec.android.app.launcher.R.id.pooling_container_listener_holder_tag);
            if (aVar == null) {
                aVar = new e1.a();
                view.setTag(com.sec.android.app.launcher.R.id.pooling_container_listener_holder_tag, aVar);
            }
            ArrayList arrayList2 = aVar.f9181a;
            int iF = uh.a.F(arrayList2);
            if (-1 < iF) {
                android.support.v4.media.e.w(arrayList2.get(iF));
                throw null;
            }
        }
        if (ALLOW_THREAD_GAP_WORK && (f0Var = this.mGapWorker) != null) {
            f0Var.f3207e.remove(this);
            this.mGapWorker = null;
        }
        if (this.mIndexTipEnabled && (q1Var = this.mIndexTip) != null) {
            q1Var.f3404z = false;
            q1Var.removeCallbacks(q1Var.I);
            q1Var.setAlpha(0.0f);
            q1Var.invalidate();
        }
        this.mIsNeedCheckLatency = true;
    }

    @Override // android.view.View
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        int size = this.mItemDecorations.size();
        for (int i6 = 0; i6 < size; i6++) {
            this.mItemDecorations.get(i6).g(canvas, this);
        }
        if (this.mIsNeedCheckLatency) {
            WeakHashMap weakHashMap = y0.y0.f25901a;
            Display displayB = y0.l0.b(this);
            if (displayB != null) {
                this.mFrameLatency = 1000.0f / displayB.getRefreshRate();
            } else {
                this.mFrameLatency = FRAME_LATENCY_LIMIT;
            }
            this.mIsNeedCheckLatency = false;
        }
    }

    public void onEnterLayoutOrScroll() {
        this.mLayoutOrScrollCounter++;
    }

    public void onExitLayoutOrScroll() {
        onExitLayoutOrScroll(true);
    }

    /* JADX WARN: Code duplicated, block: B:28:0x0062  */
    @Override // android.view.View
    public boolean onGenericMotionEvent(MotionEvent motionEvent) {
        float f10;
        float axisValue;
        if (this.mLayout != null && !this.mLayoutSuppressed && motionEvent.getAction() == 8) {
            if ((motionEvent.getSource() & 2) != 0) {
                f10 = this.mLayout.i() ? -motionEvent.getAxisValue(9) : 0.0f;
                axisValue = this.mLayout.h() ? motionEvent.getAxisValue(10) : 0.0f;
            } else if ((motionEvent.getSource() & AppTransitionParams.TransitionParams.FLAG_WIDGET_WINDOW) != 0) {
                float axisValue2 = motionEvent.getAxisValue(26);
                if (this.mLayout.i()) {
                    f10 = -axisValue2;
                } else if (this.mLayout.h()) {
                    axisValue = axisValue2;
                    f10 = 0.0f;
                } else {
                    f10 = 0.0f;
                    axisValue = 0.0f;
                }
            } else {
                f10 = 0.0f;
                axisValue = 0.0f;
            }
            if (f10 != 0.0f || axisValue != 0.0f) {
                startNestedScroll(f10 == 0.0f ? 1 : 2, 1);
                if (!dispatchNestedPreScroll((int) (this.mScaledHorizontalScrollFactor * axisValue), (int) (this.mScaledVerticalScrollFactor * f10), null, null, 1)) {
                    nestedScrollByInternal((int) (axisValue * this.mScaledHorizontalScrollFactor), (int) (f10 * this.mScaledVerticalScrollFactor), motionEvent, 1);
                }
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:108:0x01bc  */
    /* JADX WARN: Code duplicated, block: B:116:0x01cd  */
    /* JADX WARN: Code duplicated, block: B:119:0x01ed  */
    /* JADX WARN: Code duplicated, block: B:121:0x01f5  */
    /* JADX WARN: Code duplicated, block: B:122:0x01fa  */
    /* JADX WARN: Code duplicated, block: B:125:0x0204  */
    /* JADX WARN: Code duplicated, block: B:127:0x0208  */
    /* JADX WARN: Code duplicated, block: B:130:0x021f  */
    /* JADX WARN: Code duplicated, block: B:133:0x0226  */
    /* JADX WARN: Code duplicated, block: B:16:0x0025  */
    /* JADX WARN: Code duplicated, block: B:32:0x0069  */
    /* JADX WARN: Code duplicated, block: B:79:0x0161  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        int i6;
        boolean z2;
        boolean zP;
        if (this.mLayoutSuppressed) {
            return false;
        }
        this.mInterceptingOnItemTouchListener = null;
        if (findInterceptingOnItemTouchListener(motionEvent)) {
            cancelScroll();
            return true;
        }
        if (this.mLayout == null) {
            return false;
        }
        x2 x2Var = this.mFastScroller;
        if (x2Var != null) {
            if (x2Var.j()) {
                int actionMasked = motionEvent.getActionMasked();
                if (actionMasked != 0) {
                    if (actionMasked == 1) {
                        x2Var.O = -1L;
                        zP = false;
                    } else {
                        if (actionMasked != 2) {
                            if (actionMasked == 3) {
                                x2Var.O = -1L;
                            }
                        } else if (x2Var.k(motionEvent.getX(), motionEvent.getY())) {
                            long j10 = x2Var.O;
                            if (j10 >= 0 && j10 <= SystemClock.uptimeMillis()) {
                                x2Var.b();
                                float fG = x2Var.g(0.0f);
                                x2Var.V = fG;
                                x2Var.r(fG);
                                zP = x2Var.p(motionEvent);
                            }
                        } else {
                            x2Var.O = -1L;
                        }
                        zP = false;
                    }
                } else if (x2Var.k(motionEvent.getX(), motionEvent.getY())) {
                    x2Var.f3527d.performHapticFeedback(x2Var.Z);
                    zP = true;
                } else {
                    zP = false;
                }
            } else {
                zP = false;
            }
            if (zP) {
                return true;
            }
        }
        MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
        boolean zH = this.mLayout.h();
        boolean zI = this.mLayout.i();
        if (this.mVelocityTracker == null) {
            this.mVelocityTracker = VelocityTracker.obtain();
        }
        this.mVelocityTracker.addMovement(motionEvent);
        int actionMasked2 = motionEvent.getActionMasked();
        int actionIndex = motionEvent.getActionIndex();
        boolean z3 = motionEvent.getToolType(0) == 2;
        boolean z9 = (motionEvent.getButtonState() & 32) != 0;
        if (actionMasked2 == 0) {
            if ((z3 || !z9) && actionMasked2 != MOTION_EVENT_ACTION_PEN_DOWN) {
                if (this.mIgnoreMotionEventTillDown) {
                    this.mIgnoreMotionEventTillDown = false;
                }
                this.mScrollPointerId = motionEvent.getPointerId(0);
                int x2 = (int) (motionEvent.getX() + 0.5f);
                this.mLastTouchX = x2;
                this.mInitialTouchX = x2;
                int y2 = (int) (motionEvent.getY() + 0.5f);
                this.mLastTouchY = y2;
                this.mInitialTouchY = y2;
                if (this.mUsePagingTouchSlopForStylus) {
                    if (motionEvent.isFromSource(16386)) {
                        this.mTouchSlop = this.mPagingTouchSlop;
                    } else {
                        this.mTouchSlop = this.mTouchSlop2;
                    }
                }
                if (stopGlowAnimations(motionEvent) || this.mScrollState == 2) {
                    getParent().requestDisallowInterceptTouchEvent(true);
                    setScrollState(1);
                    stopNestedScroll(1);
                }
                int[] iArr = this.mNestedOffsets;
                iArr[1] = 0;
                iArr[0] = 0;
                if (this.mHasNestedScrollRange) {
                    adjustNestedScrollRange();
                }
                this.mPreventFirstGlow = false;
                i6 = zH;
                if (zI) {
                    i6 = (zH ? 1 : 0) | 2;
                }
                startNestedScroll(i6, 0);
                this.mIsSkipMoveEvent = false;
            } else if (this.mIgnoreMotionEventTillDown) {
                this.mIgnoreMotionEventTillDown = false;
            }
        } else if (actionMasked2 == 1) {
            this.mVelocityTracker.clear();
            stopNestedScroll(0);
        } else if (actionMasked2 != 2) {
            if (actionMasked2 == 3) {
                cancelScroll();
            } else if (actionMasked2 == 5) {
                this.mScrollPointerId = motionEvent.getPointerId(actionIndex);
                int x10 = (int) (motionEvent.getX(actionIndex) + 0.5f);
                this.mLastTouchX = x10;
                this.mInitialTouchX = x10;
                int y10 = (int) (motionEvent.getY(actionIndex) + 0.5f);
                this.mLastTouchY = y10;
                this.mInitialTouchY = y10;
            } else if (actionMasked2 == 6) {
                onPointerUp(motionEvent);
            } else if (actionMasked2 == MOTION_EVENT_ACTION_PEN_DOWN) {
                if (z3) {
                    if (this.mIgnoreMotionEventTillDown) {
                        this.mIgnoreMotionEventTillDown = false;
                    }
                    this.mScrollPointerId = motionEvent.getPointerId(0);
                    int x11 = (int) (motionEvent.getX() + 0.5f);
                    this.mLastTouchX = x11;
                    this.mInitialTouchX = x11;
                    int y11 = (int) (motionEvent.getY() + 0.5f);
                    this.mLastTouchY = y11;
                    this.mInitialTouchY = y11;
                    if (this.mUsePagingTouchSlopForStylus) {
                        if (motionEvent.isFromSource(16386)) {
                            this.mTouchSlop = this.mPagingTouchSlop;
                        } else {
                            this.mTouchSlop = this.mTouchSlop2;
                        }
                    }
                    if (stopGlowAnimations(motionEvent)) {
                        getParent().requestDisallowInterceptTouchEvent(true);
                        setScrollState(1);
                        stopNestedScroll(1);
                    } else {
                        getParent().requestDisallowInterceptTouchEvent(true);
                        setScrollState(1);
                        stopNestedScroll(1);
                    }
                    int[] iArr2 = this.mNestedOffsets;
                    iArr2[1] = 0;
                    iArr2[0] = 0;
                    if (this.mHasNestedScrollRange) {
                        adjustNestedScrollRange();
                    }
                    this.mPreventFirstGlow = false;
                    i6 = zH;
                    if (zI) {
                        i6 = (zH ? 1 : 0) | 2;
                    }
                    startNestedScroll(i6, 0);
                    this.mIsSkipMoveEvent = false;
                } else {
                    if (this.mIgnoreMotionEventTillDown) {
                        this.mIgnoreMotionEventTillDown = false;
                    }
                    this.mScrollPointerId = motionEvent.getPointerId(0);
                    int x12 = (int) (motionEvent.getX() + 0.5f);
                    this.mLastTouchX = x12;
                    this.mInitialTouchX = x12;
                    int y12 = (int) (motionEvent.getY() + 0.5f);
                    this.mLastTouchY = y12;
                    this.mInitialTouchY = y12;
                    if (this.mUsePagingTouchSlopForStylus) {
                        if (motionEvent.isFromSource(16386)) {
                            this.mTouchSlop = this.mPagingTouchSlop;
                        } else {
                            this.mTouchSlop = this.mTouchSlop2;
                        }
                    }
                    if (stopGlowAnimations(motionEvent)) {
                        getParent().requestDisallowInterceptTouchEvent(true);
                        setScrollState(1);
                        stopNestedScroll(1);
                    } else {
                        getParent().requestDisallowInterceptTouchEvent(true);
                        setScrollState(1);
                        stopNestedScroll(1);
                    }
                    int[] iArr3 = this.mNestedOffsets;
                    iArr3[1] = 0;
                    iArr3[0] = 0;
                    if (this.mHasNestedScrollRange) {
                        adjustNestedScrollRange();
                    }
                    this.mPreventFirstGlow = false;
                    i6 = zH;
                    if (zI) {
                        i6 = (zH ? 1 : 0) | 2;
                    }
                    startNestedScroll(i6, 0);
                    this.mIsSkipMoveEvent = false;
                }
            }
        } else if (z3 && z9) {
            this.mLastTouchX = (int) (motionEvent.getX(actionIndex) + 0.5f);
            this.mLastTouchY = (int) (motionEvent.getY(actionIndex) + 0.5f);
        } else {
            int iFindPointerIndex = motionEvent.findPointerIndex(this.mScrollPointerId);
            if (iFindPointerIndex < 0) {
                Log.e(TAG, "Error processing scroll; pointer index for id " + this.mScrollPointerId + " not found. Did any MotionEvents get skipped?");
                motionEventObtain.recycle();
                return false;
            }
            int x13 = (int) (motionEvent.getX(iFindPointerIndex) + 0.5f);
            int y13 = (int) (motionEvent.getY(iFindPointerIndex) + 0.5f);
            int i10 = this.mLastTouchX - x13;
            int i11 = this.mLastTouchY - y13;
            if (this.mScrollState != 1) {
                if (zH) {
                    int iAbs = Math.abs(i10);
                    int i12 = this.mTouchSlop;
                    if (iAbs > i12) {
                        i10 = i10 > 0 ? i10 - i12 : i10 + i12;
                        this.mLastTouchX = x13;
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                } else {
                    z2 = false;
                }
                if (zI) {
                    int iAbs2 = Math.abs(i11);
                    int i13 = this.mTouchSlop;
                    if (iAbs2 > i13) {
                        i11 = i11 > 0 ? i11 - i13 : i11 + i13;
                        this.mPreventFirstGlow = true;
                        this.mLastTouchY = y13;
                        z2 = true;
                    }
                }
                if (z2) {
                    setScrollState(1);
                }
            }
            if (this.mScrollState == 1) {
                int[] iArr4 = this.mScrollOffset;
                this.mLastTouchX = x13 - iArr4[0];
                this.mLastTouchY = y13 - iArr4[1];
                if (scrollByInternal(zH ? i10 : 0, zI ? i11 : 0, motionEventObtain, 0)) {
                    getParent().requestDisallowInterceptTouchEvent(true);
                }
                f0 f0Var = this.mGapWorker;
                if (f0Var != null && (i10 != 0 || i11 != 0)) {
                    f0Var.a(this, i10, i11);
                }
            }
            adjustNestedScrollRangeBy(i11);
        }
        motionEventObtain.recycle();
        return this.mScrollState == 1;
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i6, KeyEvent keyEvent) {
        if (i6 != 92) {
            if (i6 != 93) {
                if (i6 == 113 || i6 == 114) {
                    this.mIsCtrlKeyPressed = true;
                } else if (i6 != 122) {
                    if (i6 == 123 && keyEvent.hasNoModifiers()) {
                        pageScroll(3);
                    }
                } else if (keyEvent.hasNoModifiers()) {
                    pageScroll(2);
                }
            } else if (keyEvent.hasNoModifiers()) {
                pageScroll(1);
            }
        } else if (keyEvent.hasNoModifiers()) {
            pageScroll(0);
        }
        return super.onKeyDown(i6, keyEvent);
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i6, KeyEvent keyEvent) {
        if (i6 == 113 || i6 == 114) {
            this.mIsCtrlKeyPressed = false;
        }
        return super.onKeyUp(i6, keyEvent);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        q1 q1Var;
        u0.m.a(TRACE_ON_LAYOUT_TAG);
        dispatchLayout();
        u0.m.b();
        this.mFirstLayoutComplete = true;
        x2 x2Var = this.mFastScroller;
        if (x2Var != null && this.mAdapter != null) {
            int childCount = getChildCount();
            int itemCount = this.mAdapter.getItemCount();
            int i13 = x2Var.R;
            RecyclerView recyclerView = x2Var.f3527d;
            if (i13 == 0) {
                x2Var.R = recyclerView.getChildCount();
            }
            if (x2Var.Q != itemCount || x2Var.R != childCount) {
                x2Var.Q = itemCount;
                x2Var.R = childCount;
                if ((itemCount - childCount > 0) && x2Var.F != 2) {
                    x2Var.u(x2Var.f(recyclerView.findFirstVisibleItemPosition(), childCount, itemCount));
                }
                x2Var.y(childCount);
            }
        }
        if (z2) {
            this.mSizeChnage = true;
            this.mSeslOverlayFeatureHeight = getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_recyclerview_overlay_feature_hidden_height);
            seslSetImmersiveScrollBottomPadding(0);
            setupGoToTop(-1);
            autoHide(1);
            x1 x1Var = this.mLayout;
            if (x1Var == null || x1Var.h()) {
                x1 x1Var2 = this.mLayout;
                if (x1Var2 != null && x1Var2.h()) {
                    getLocationInWindow(this.mWindowOffsets);
                    this.mRemainNestedScrollRange = 0;
                    this.mNestedScrollRange = 0;
                    this.mInitialTopOffsetOfScreen = this.mWindowOffsets[0];
                }
            } else {
                this.mHasNestedScrollRange = false;
                for (ViewParent parent = getParent(); parent != null && (parent instanceof ViewGroup); parent = parent.getParent()) {
                    if ((parent instanceof y0.u) && findSuperClass(parent, "CoordinatorLayout")) {
                        ViewGroup viewGroup = (ViewGroup) parent;
                        viewGroup.getLocationInWindow(this.mWindowOffsets);
                        int height = viewGroup.getHeight() + this.mWindowOffsets[1];
                        getLocationInWindow(this.mWindowOffsets);
                        this.mInitialTopOffsetOfScreen = this.mWindowOffsets[1];
                        int height2 = getHeight() - (height - this.mInitialTopOffsetOfScreen);
                        this.mRemainNestedScrollRange = height2;
                        if (height2 < 0) {
                            this.mRemainNestedScrollRange = 0;
                        }
                        this.mNestedScrollRange = this.mRemainNestedScrollRange;
                        this.mHasNestedScrollRange = true;
                        break;
                    }
                }
                if (!this.mHasNestedScrollRange) {
                    this.mInitialTopOffsetOfScreen = 0;
                    this.mRemainNestedScrollRange = 0;
                    this.mNestedScrollRange = 0;
                }
            }
            if (!this.mIndexTipEnabled || (q1Var = this.mIndexTip) == null) {
                return;
            }
            q1.a(q1Var, i11 - i6, i12 - i10, getPaddingLeft(), getPaddingRight());
        }
    }

    @Override // android.view.View
    public void onMeasure(int i6, int i10) {
        if (this.mLayout == null) {
            defaultOnMeasure(i6, i10);
            return;
        }
        this.mListPadding.set(getPaddingLeft(), getPaddingTop(), getPaddingRight(), getPaddingBottom());
        boolean z2 = false;
        if (this.mLayout.Q()) {
            int mode = View.MeasureSpec.getMode(i6);
            int mode2 = View.MeasureSpec.getMode(i10);
            this.mLayout.f3504h.defaultOnMeasure(i6, i10);
            if (mode == 1073741824 && mode2 == 1073741824) {
                z2 = true;
            }
            this.mLastAutoMeasureSkippedDueToExact = z2;
            if (z2 || this.mAdapter == null) {
                return;
            }
            if (this.mState.f3366d == 1) {
                dispatchLayoutStep1();
            }
            this.mLayout.z0(i6, i10);
            this.mState.f3371i = true;
            dispatchLayoutStep2();
            this.mLayout.B0(i6, i10);
            if (this.mLayout.E0()) {
                this.mLayout.z0(View.MeasureSpec.makeMeasureSpec(getMeasuredWidth(), 1073741824), View.MeasureSpec.makeMeasureSpec(getMeasuredHeight(), 1073741824));
                this.mState.f3371i = true;
                dispatchLayoutStep2();
                this.mLayout.B0(i6, i10);
            }
            this.mLastAutoMeasureNonExactMeasuredWidth = getMeasuredWidth();
            this.mLastAutoMeasureNonExactMeasuredHeight = getMeasuredHeight();
            return;
        }
        if (this.mHasFixedSize) {
            this.mLayout.f3504h.defaultOnMeasure(i6, i10);
            return;
        }
        if (this.mAdapterUpdateDuringMeasure) {
            startInterceptRequestLayout();
            onEnterLayoutOrScroll();
            processAdapterUpdatesAndSetAnimationFlags();
            onExitLayoutOrScroll();
            p2 p2Var = this.mState;
            if (p2Var.f3373k) {
                p2Var.f3369g = true;
            } else {
                this.mAdapterHelper.c();
                this.mState.f3369g = false;
            }
            this.mAdapterUpdateDuringMeasure = false;
            stopInterceptRequestLayout(false);
        } else if (this.mState.f3373k) {
            setMeasuredDimension(getMeasuredWidth(), getMeasuredHeight());
            return;
        }
        k1 k1Var = this.mAdapter;
        if (k1Var != null) {
            this.mState.f3367e = k1Var.getItemCount();
        } else {
            this.mState.f3367e = 0;
        }
        startInterceptRequestLayout();
        this.mLayout.f3504h.defaultOnMeasure(i6, i10);
        stopInterceptRequestLayout(false);
        this.mState.f3369g = false;
    }

    @Override // android.view.ViewGroup
    public boolean onRequestFocusInDescendants(int i6, Rect rect) {
        if (isComputingLayout()) {
            return false;
        }
        return super.onRequestFocusInDescendants(i6, rect);
    }

    @Override // android.view.View
    public void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof i2)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        i2 i2Var = (i2) parcelable;
        this.mPendingSavedState = i2Var;
        super.onRestoreInstanceState(i2Var.f10140e);
        requestLayout();
    }

    @Override // android.view.View
    public Parcelable onSaveInstanceState() {
        this.mIsNeedCheckLatency = true;
        i2 i2Var = new i2(super.onSaveInstanceState());
        i2 i2Var2 = this.mPendingSavedState;
        if (i2Var2 != null) {
            i2Var.f3255i = i2Var2.f3255i;
        } else {
            x1 x1Var = this.mLayout;
            if (x1Var != null) {
                i2Var.f3255i = x1Var.m0();
            } else {
                i2Var.f3255i = null;
            }
        }
        return i2Var;
    }

    public void onScrollStateChanged(int i6) {
    }

    public void onScrolled(int i6, int i10) {
    }

    @Override // android.view.View
    public void onSizeChanged(int i6, int i10, int i11, int i12) {
        super.onSizeChanged(i6, i10, i11, i12);
        if (i6 == i11 && i10 == i12) {
            return;
        }
        x2 x2Var = this.mFastScroller;
        if (x2Var != null) {
            boolean z2 = true;
            if (!x2Var.c(1) && !x2Var.c(-1)) {
                z2 = false;
            }
            x2Var.C = z2;
            x2Var.x();
        }
        invalidateGlows();
    }

    /* JADX WARN: Code duplicated, block: B:64:0x0107 A[PHI: r0
      0x0107: PHI (r0v41 int) = (r0v29 int), (r0v45 int) binds: [B:58:0x00f0, B:62:0x0103] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v0, types: [boolean] */
    /* JADX WARN: Type inference failed for: r10v2 */
    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        Object[] objArr;
        boolean z2 = false;
        if (this.mLayoutSuppressed || this.mIgnoreMotionEventTillDown) {
            return false;
        }
        if (dispatchToOnItemTouchListeners(motionEvent)) {
            cancelScroll();
            return true;
        }
        x1 x1Var = this.mLayout;
        if (x1Var == null) {
            return false;
        }
        int iH = x1Var.h();
        boolean zI = this.mLayout.i();
        if (this.mVelocityTracker == null) {
            this.mVelocityTracker = VelocityTracker.obtain();
        }
        int actionMasked = motionEvent.getActionMasked();
        int actionIndex = motionEvent.getActionIndex();
        if (actionMasked == 0) {
            int[] iArr = this.mNestedOffsets;
            iArr[1] = 0;
            iArr[0] = 0;
        }
        MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
        int[] iArr2 = this.mNestedOffsets;
        motionEventObtain.offsetLocation(iArr2[0], iArr2[1]);
        Object[] objArr2 = motionEvent.getToolType(0) == 2;
        Object[] objArr3 = (motionEvent.getButtonState() & 32) != 0;
        x2 x2Var = this.mFastScroller;
        if (x2Var != null && x2Var.p(motionEvent)) {
            motionEventObtain.recycle();
            return true;
        }
        if (actionMasked == 0) {
            this.mScrollPointerId = motionEvent.getPointerId(0);
            int x2 = (int) (motionEvent.getX() + 0.5f);
            this.mLastTouchX = x2;
            this.mInitialTouchX = x2;
            int y2 = (int) (motionEvent.getY() + 0.5f);
            this.mLastTouchY = y2;
            this.mInitialTouchY = y2;
            if (this.mHasNestedScrollRange) {
                adjustNestedScrollRange();
            }
            if (zI) {
                iH = (iH == true ? 1 : 0) | 2;
            }
            startNestedScroll(iH, 0);
        } else if (actionMasked == 1) {
            this.mVelocityTracker.addMovement(motionEventObtain);
            this.mVelocityTracker.computeCurrentVelocity(1000, this.mMaxFlingVelocity);
            float f10 = iH != 0 ? -this.mVelocityTracker.getXVelocity(this.mScrollPointerId) : 0.0f;
            float f11 = zI ? -this.mVelocityTracker.getYVelocity(this.mScrollPointerId) : 0.0f;
            if ((f10 == 0.0f && f11 == 0.0f) || !fling((int) f10, (int) f11)) {
                setScrollState(0);
            }
            Log.i(TAG, "onTouchUp() velocity : " + f11 + ", last move skip : " + this.mIsSkipMoveEvent + "(" + this.mFrameLatency + "), use scroller : " + this.mViewFlinger.f3441i.getClass().getName());
            resetScroll();
            z2 = true;
        } else if (actionMasked != 2) {
            if (actionMasked == 3) {
                cancelScroll();
            } else if (actionMasked == 5) {
                this.mScrollPointerId = motionEvent.getPointerId(actionIndex);
                int x10 = (int) (motionEvent.getX(actionIndex) + 0.5f);
                this.mLastTouchX = x10;
                this.mInitialTouchX = x10;
                int y10 = (int) (motionEvent.getY(actionIndex) + 0.5f);
                this.mLastTouchY = y10;
                this.mInitialTouchY = y10;
            } else if (actionMasked == 6) {
                onPointerUp(motionEvent);
            }
        } else if (objArr2 == false || objArr3 == false) {
            int iFindPointerIndex = motionEvent.findPointerIndex(this.mScrollPointerId);
            if (iFindPointerIndex < 0) {
                Log.e(TAG, "Error processing scroll; pointer index for id " + this.mScrollPointerId + " not found. Did any MotionEvents get skipped?");
                motionEventObtain.recycle();
                return false;
            }
            int x11 = (int) (motionEvent.getX(iFindPointerIndex) + 0.5f);
            int y11 = (int) (motionEvent.getY(iFindPointerIndex) + 0.5f);
            int iMax = this.mLastTouchX - x11;
            int iMax2 = this.mLastTouchY - y11;
            if (this.mScrollState != 1) {
                if (iH == 0) {
                    objArr = false;
                } else {
                    iMax = iMax > 0 ? Math.max(0, iMax - this.mTouchSlop) : Math.min(0, iMax + this.mTouchSlop);
                    if (iMax != 0) {
                        objArr = true;
                    } else {
                        objArr = false;
                    }
                }
                if (zI) {
                    iMax2 = iMax2 > 0 ? Math.max(0, iMax2 - this.mTouchSlop) : Math.min(0, iMax2 + this.mTouchSlop);
                    if (iMax2 != 0) {
                        objArr = true;
                    }
                }
                if (objArr != false) {
                    setScrollState(1);
                }
            }
            if (this.mScrollState == 1) {
                int[] iArr3 = this.mReusableIntPair;
                iArr3[0] = 0;
                iArr3[1] = 0;
                int iReleaseHorizontalGlow = iMax - releaseHorizontalGlow(iMax, motionEvent.getY());
                int iReleaseVerticalGlow = iMax2 - releaseVerticalGlow(iMax2, motionEvent.getX());
                if (dispatchNestedPreScroll(iH != 0 ? iReleaseHorizontalGlow : 0, zI ? iReleaseVerticalGlow : 0, this.mReusableIntPair, this.mScrollOffset, 0)) {
                    int[] iArr4 = this.mReusableIntPair;
                    iReleaseHorizontalGlow -= iArr4[0];
                    iReleaseVerticalGlow -= iArr4[1];
                    int[] iArr5 = this.mNestedOffsets;
                    int i6 = iArr5[0];
                    int[] iArr6 = this.mScrollOffset;
                    iArr5[0] = i6 + iArr6[0];
                    iArr5[1] = iArr5[1] + iArr6[1];
                    getParent().requestDisallowInterceptTouchEvent(true);
                }
                int i10 = iReleaseVerticalGlow;
                int[] iArr7 = this.mScrollOffset;
                this.mLastTouchX = x11 - iArr7[0];
                this.mLastTouchY = y11 - iArr7[1];
                if ((motionEvent.getFlags() & MediaHttpDownloader.MAXIMUM_CHUNK_SIZE) != 0) {
                    this.mVelocityTracker.addMovement(motionEventObtain);
                    this.mIsSkipMoveEvent = true;
                    motionEventObtain.recycle();
                    return false;
                }
                if (scrollByInternal(iH != 0 ? iReleaseHorizontalGlow : 0, zI ? i10 : 0, motionEvent, 0)) {
                    getParent().requestDisallowInterceptTouchEvent(true);
                }
                f0 f0Var = this.mGapWorker;
                if (f0Var != null && (iReleaseHorizontalGlow != 0 || i10 != 0)) {
                    f0Var.a(this, iReleaseHorizontalGlow, i10);
                }
            }
        }
        if (!z2) {
            this.mVelocityTracker.addMovement(motionEventObtain);
        }
        motionEventObtain.recycle();
        return true;
    }

    public void postAnimationRunner() {
        if (this.mPostedAnimatorRunner || !this.mIsAttached) {
            return;
        }
        Runnable runnable = this.mItemAnimatorRunner;
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.k0.m(this, runnable);
        this.mPostedAnimatorRunner = true;
    }

    public void processDataSetCompletelyChanged(boolean z2) {
        this.mDispatchItemsChangedEvent = z2 | this.mDispatchItemsChangedEvent;
        this.mDataSetHasChangedAfterLayout = true;
        markKnownViewsInvalid();
    }

    public void recordAnimationInfoIfBouncedHiddenView(t2 t2Var, s1 s1Var) {
        t2Var.setFlags(0, AppTransitionParams.TransitionParams.FLAG_CROP);
        if (this.mState.f3370h && t2Var.isUpdated() && !t2Var.isRemoved() && !t2Var.shouldIgnore()) {
            this.mViewInfoStore.f3263b.e(t2Var, getChangedHolderKey(t2Var));
        }
        androidx.collection.k kVar = this.mViewInfoStore.f3262a;
        h3 h3VarA = (h3) kVar.get(t2Var);
        if (h3VarA == null) {
            h3VarA = h3.a();
            kVar.put(t2Var, h3VarA);
        }
        h3VarA.f3248b = s1Var;
        h3VarA.f3247a |= 4;
    }

    public void removeAndRecycleViews() {
        t1 t1Var = this.mItemAnimator;
        if (t1Var != null) {
            t1Var.g();
        }
        x1 x1Var = this.mLayout;
        if (x1Var != null) {
            x1Var.q0(this.mRecycler);
        }
        x1 x1Var2 = this.mLayout;
        if (x1Var2 != null) {
            x1Var2.r0(this.mRecycler);
        }
        f2 f2Var = this.mRecycler;
        f2Var.f3213a.clear();
        f2Var.h();
    }

    /* JADX WARN: Code duplicated, block: B:11:0x002a  */
    public boolean removeAnimatingView(View view) {
        boolean z2;
        startInterceptRequestLayout();
        j jVar = this.mChildHelper;
        c1 c1Var = jVar.f3256a;
        int iIndexOfChild = c1Var.f3157a.indexOfChild(view);
        if (iIndexOfChild != -1) {
            i iVar = jVar.f3257b;
            if (iVar.d(iIndexOfChild)) {
                iVar.f(iIndexOfChild);
                jVar.k(view);
                c1Var.c(iIndexOfChild);
            } else {
                z2 = false;
            }
            if (z2) {
                t2 childViewHolderInt = getChildViewHolderInt(view);
                this.mRecycler.n(childViewHolderInt);
                this.mRecycler.k(childViewHolderInt);
            }
            stopInterceptRequestLayout(!z2);
            return z2;
        }
        jVar.k(view);
        z2 = true;
        if (z2) {
            t2 childViewHolderInt2 = getChildViewHolderInt(view);
            this.mRecycler.n(childViewHolderInt2);
            this.mRecycler.k(childViewHolderInt2);
        }
        stopInterceptRequestLayout(!z2);
        return z2;
    }

    @Override // android.view.ViewGroup
    public void removeDetachedView(View view, boolean z2) {
        t2 childViewHolderInt = getChildViewHolderInt(view);
        if (childViewHolderInt != null) {
            if (childViewHolderInt.isTmpDetached()) {
                childViewHolderInt.clearTmpDetachFlag();
            } else if (!childViewHolderInt.shouldIgnore()) {
                StringBuilder sb2 = new StringBuilder("Called removeDetachedView with a view which is not flagged as tmp detached.");
                sb2.append(childViewHolderInt);
                throw new IllegalArgumentException(android.support.v4.media.e.k(this, sb2));
            }
        }
        view.clearAnimation();
        dispatchChildDetached(view);
        super.removeDetachedView(view, z2);
    }

    public void removeItemDecoration(u1 u1Var) {
        x1 x1Var = this.mLayout;
        if (x1Var != null) {
            x1Var.f("Cannot remove item decoration during a scroll  or layout");
        }
        this.mItemDecorations.remove(u1Var);
        if (this.mItemDecorations.isEmpty()) {
            setWillNotDraw(getOverScrollMode() == 2);
        }
        markItemDecorInsetsDirty();
        requestLayout();
    }

    public void removeItemDecorationAt(int i6) {
        int itemDecorationCount = getItemDecorationCount();
        if (i6 >= 0 && i6 < itemDecorationCount) {
            removeItemDecoration(getItemDecorationAt(i6));
            return;
        }
        throw new IndexOutOfBoundsException(i6 + " is an invalid index for size " + itemDecorationCount);
    }

    public void removeOnChildAttachStateChangeListener(z1 z1Var) {
        List<z1> list = this.mOnChildAttachStateListeners;
        if (list == null) {
            return;
        }
        list.remove(z1Var);
    }

    public void removeOnItemTouchListener(b2 b2Var) {
        this.mOnItemTouchListeners.remove(b2Var);
        if (this.mInterceptingOnItemTouchListener == b2Var) {
            this.mInterceptingOnItemTouchListener = null;
        }
    }

    public void removeOnScrollListener(c2 c2Var) {
        List<c2> list = this.mScrollListeners;
        if (list != null) {
            list.remove(c2Var);
        }
    }

    public void removeRecyclerListener(g2 g2Var) {
        this.mRecyclerListeners.remove(g2Var);
    }

    public void repositionShadowingViews() {
        t2 t2Var;
        int iE = this.mChildHelper.e();
        for (int i6 = 0; i6 < iE; i6++) {
            View viewD = this.mChildHelper.d(i6);
            t2 childViewHolder = getChildViewHolder(viewD);
            if (childViewHolder != null && (t2Var = childViewHolder.mShadowingHolder) != null) {
                View view = t2Var.itemView;
                int left = viewD.getLeft();
                int top = viewD.getTop();
                if (left != view.getLeft() || top != view.getTop()) {
                    view.layout(left, top, view.getWidth() + left, view.getHeight() + top);
                }
            }
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void requestChildFocus(View view, View view2) {
        u0 u0Var = this.mLayout.f3507k;
        boolean z2 = true;
        if (!(u0Var != null && u0Var.f3465e) && !isComputingLayout()) {
            z2 = false;
        }
        if (!z2 && view2 != null) {
            requestChildOnScreen(view, view2);
        }
        super.requestChildFocus(view, view2);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public boolean requestChildRectangleOnScreen(View view, Rect rect, boolean z2) {
        return this.mLayout.t0(this, view, rect, z2, false);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void requestDisallowInterceptTouchEvent(boolean z2) {
        int size = this.mOnItemTouchListeners.size();
        for (int i6 = 0; i6 < size; i6++) {
            this.mOnItemTouchListeners.get(i6).e(z2);
        }
        super.requestDisallowInterceptTouchEvent(z2);
    }

    @Override // android.view.View, android.view.ViewParent
    public void requestLayout() {
        if (this.mInterceptRequestLayoutDepth != 0 || this.mLayoutSuppressed) {
            this.mLayoutWasDefered = true;
        } else {
            super.requestLayout();
        }
    }

    public void saveOldPositions() {
        int iH = this.mChildHelper.h();
        for (int i6 = 0; i6 < iH; i6++) {
            t2 childViewHolderInt = getChildViewHolderInt(this.mChildHelper.g(i6));
            if (!childViewHolderInt.shouldIgnore()) {
                childViewHolderInt.saveOldPosition();
            }
        }
    }

    @Override // android.view.View
    public void scrollBy(int i6, int i10) {
        x1 x1Var = this.mLayout;
        if (x1Var == null) {
            Log.e(TAG, "Cannot scroll without a LayoutManager set. Call setLayoutManager with a non-null argument.");
            return;
        }
        if (this.mLayoutSuppressed) {
            return;
        }
        boolean zH = x1Var.h();
        boolean zI = this.mLayout.i();
        if (zH || zI) {
            if (!zH) {
                i6 = 0;
            }
            if (!zI) {
                i10 = 0;
            }
            scrollByInternal(i6, i10, null, 0);
        }
    }

    public boolean scrollByInternal(int i6, int i10, MotionEvent motionEvent, int i11) {
        int i12;
        int i13;
        int i14;
        int i15;
        consumePendingUpdateOperations();
        if (this.mAdapter != null) {
            int[] iArr = this.mReusableIntPair;
            iArr[0] = 0;
            iArr[1] = 0;
            scrollStep(i6, i10, iArr);
            int[] iArr2 = this.mReusableIntPair;
            int i16 = iArr2[0];
            int i17 = iArr2[1];
            i12 = i17;
            i13 = i16;
            i14 = i6 - i16;
            i15 = i10 - i17;
        } else {
            i12 = 0;
            i13 = 0;
            i14 = 0;
            i15 = 0;
        }
        if (!this.mItemDecorations.isEmpty()) {
            invalidate();
        }
        int[] iArr3 = this.mReusableIntPair;
        iArr3[0] = 0;
        iArr3[1] = 0;
        if (!seslDispatchNestedScroll(i13, i12, i14, i15, this.mScrollOffset, i11, iArr3)) {
            int[] iArr4 = this.mScrollOffset;
            iArr4[0] = 0;
            iArr4[1] = 0;
        }
        int[] iArr5 = this.mReusableIntPair;
        int i18 = iArr5[0];
        int i19 = i14 - i18;
        int i20 = iArr5[1];
        int i21 = i15 - i20;
        boolean z2 = (i18 == 0 && i20 == 0) ? false : true;
        int i22 = this.mLastTouchX;
        int[] iArr6 = this.mScrollOffset;
        int i23 = iArr6[0];
        this.mLastTouchX = i22 - i23;
        int i24 = this.mLastTouchY;
        int i25 = iArr6[1];
        this.mLastTouchY = i24 - i25;
        int[] iArr7 = this.mNestedOffsets;
        iArr7[0] = iArr7[0] + i23;
        iArr7[1] = iArr7[1] + i25;
        if (!this.mPreventFirstGlow && getOverScrollMode() != 2) {
            if (motionEvent != null && !tm.a.U(motionEvent, 8194)) {
                pullGlows(motionEvent.getX(), i19, motionEvent.getY(), i21);
            }
            considerReleasingGlowsOnScroll(i6, i10);
        }
        if (i13 != 0 || i12 != 0) {
            dispatchOnScrolled(i13, i12);
        }
        if (!awakenScrollBars()) {
            invalidate();
        }
        if ((this.mLayout instanceof StaggeredGridLayoutManager) && (!canScrollVertically(-1) || !canScrollVertically(1))) {
            this.mLayout.n0(0);
        }
        this.mPreventFirstGlow = false;
        return (!z2 && i13 == 0 && i12 == 0) ? false : true;
    }

    public void scrollStep(int i6, int i10, int[] iArr) {
        int iX0;
        startInterceptRequestLayout();
        onEnterLayoutOrScroll();
        u0.m.a(TRACE_SCROLL_TAG);
        fillRemainingScrollValues(this.mState);
        int iV0 = i6 != 0 ? this.mLayout.v0(i6, this.mRecycler, this.mState) : 0;
        if (i10 != 0) {
            iX0 = this.mLayout.x0(i10, this.mRecycler, this.mState);
            if (this.mGoToTopState == 0) {
                setupGoToTop(1);
                autoHide(1);
            }
        } else {
            iX0 = 0;
        }
        u0.m.b();
        repositionShadowingViews();
        onExitLayoutOrScroll();
        stopInterceptRequestLayout(false);
        if (iArr != null) {
            iArr[0] = iV0;
            iArr[1] = iX0;
        }
    }

    @Override // android.view.View
    public void scrollTo(int i6, int i10) {
        Log.w(TAG, "RecyclerView does not support scrolling to an absolute position. Use scrollToPosition instead");
    }

    public void scrollToPosition(int i6) {
        if (this.mLayoutSuppressed) {
            return;
        }
        stopScroll();
        x1 x1Var = this.mLayout;
        if (x1Var == null) {
            Log.e(TAG, "Cannot scroll to position a LayoutManager set. Call setLayoutManager with a non-null argument.");
            return;
        }
        x1Var.w0(i6);
        awakenScrollBars();
        x2 x2Var = this.mFastScroller;
        if (x2Var == null || this.mAdapter == null) {
            return;
        }
        x2Var.n(findFirstVisibleItemPosition(), getChildCount(), this.mAdapter.getItemCount());
    }

    @Override // android.view.View, android.view.accessibility.AccessibilityEventSource
    public void sendAccessibilityEventUnchecked(AccessibilityEvent accessibilityEvent) {
        if (shouldDeferAccessibilityEvent(accessibilityEvent)) {
            return;
        }
        super.sendAccessibilityEventUnchecked(accessibilityEvent);
    }

    public View seslFindNearChildViewUnder(float f10, float f11) {
        int i6 = (int) (f10 + 0.5f);
        int i10 = (int) (0.5f + f11);
        int iE = this.mChildHelper.e() - 1;
        int i11 = 0;
        int i12 = i10;
        int i13 = Integer.MAX_VALUE;
        for (int i14 = iE; i14 >= 0; i14--) {
            View childAt = getChildAt(i14);
            if (childAt != null) {
                int bottom = (childAt.getBottom() + childAt.getTop()) / 2;
                if (i11 != bottom) {
                    int iAbs = Math.abs(i10 - bottom);
                    if (iAbs < i13) {
                        i13 = iAbs;
                        i11 = bottom;
                        i12 = i11;
                    } else {
                        if (!(this.mLayout instanceof StaggeredGridLayoutManager)) {
                            break;
                        }
                        i11 = bottom;
                    }
                } else {
                    continue;
                }
            }
        }
        int i15 = -1;
        int i16 = Integer.MAX_VALUE;
        int i17 = Integer.MAX_VALUE;
        int i18 = -1;
        while (iE >= 0) {
            View childAt2 = getChildAt(iE);
            if (childAt2 != null) {
                int top = childAt2.getTop();
                int bottom2 = childAt2.getBottom();
                int left = childAt2.getLeft();
                int right = childAt2.getRight();
                if (i12 >= top && i12 <= bottom2) {
                    int iAbs2 = Math.abs(i6 - left);
                    int iAbs3 = Math.abs(i6 - right);
                    if (iAbs2 <= i16) {
                        i15 = iE;
                        i16 = iAbs2;
                    }
                    if (iAbs3 <= i17) {
                        i18 = iE;
                        i17 = iAbs3;
                    }
                }
                if (i12 > bottom2 || iE == 0) {
                    return i16 < i17 ? this.mChildHelper.d(i15) : this.mChildHelper.d(i18);
                }
            }
            iE--;
        }
        Log.e(TAG, "findNearChildViewUnder didn't find valid child view! " + f10 + ", " + f11);
        return null;
    }

    public int seslGetGoToTopBottomPadding() {
        return this.mGoToTopBottomPadding;
    }

    public int seslGetHoverBottomPadding() {
        return this.mHoverBottomAreaHeight;
    }

    public int seslGetHoverTopPadding() {
        return this.mHoverTopAreaHeight;
    }

    public final m2 seslGetOnMultiSelectedListener() {
        return null;
    }

    public void seslInitConfigurations(Context context) {
        ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
        Resources resources = context.getResources();
        this.mTouchSlop = viewConfiguration.getScaledTouchSlop();
        this.mTouchSlop2 = viewConfiguration.getScaledTouchSlop();
        this.mPagingTouchSlop = viewConfiguration.getScaledPagingTouchSlop();
        this.mScaledHorizontalScrollFactor = y0.z0.a(viewConfiguration);
        this.mScaledVerticalScrollFactor = y0.z0.b(viewConfiguration);
        this.mMinFlingVelocity = viewConfiguration.getScaledMinimumFlingVelocity();
        this.mMaxFlingVelocity = viewConfiguration.getScaledMaximumFlingVelocity();
        this.mHoverTopAreaHeight = (int) (TypedValue.applyDimension(1, 25.0f, resources.getDisplayMetrics()) + 0.5f);
        this.mHoverBottomAreaHeight = (int) (TypedValue.applyDimension(1, 25.0f, resources.getDisplayMetrics()) + 0.5f);
        this.mGoToTopBottomPadding = resources.getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_go_to_top_scrollable_view_gap);
        this.mGoToTopImmersiveBottomPadding = 0;
        this.mGoToTopSize = resources.getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_go_to_top_scrollable_view_size);
        this.mGoToTopElevation = resources.getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_go_to_top_elevation);
    }

    public boolean seslIsFastScrollerEnabled() {
        x2 x2Var = this.mFastScroller;
        return x2Var != null && x2Var.j();
    }

    public boolean seslIsIndexTipEnabled() {
        return this.mIndexTipEnabled;
    }

    public boolean seslIsPagingTouchSlopForStylusEnabled() {
        return this.mUsePagingTouchSlopForStylus;
    }

    public void seslSetCtrlkeyPressed(boolean z2) {
        this.mIsCtrlKeyPressed = z2;
    }

    public void seslSetFastScrollerAdditionalPadding(int i6, int i10) {
        x2 x2Var = this.mFastScroller;
        if (x2Var != null) {
            x2Var.f3539p = i6;
            x2Var.f3538o = i10;
            x2Var.x();
        }
    }

    public void seslSetFastScrollerEnabled(boolean z2) {
        x2 x2Var = this.mFastScroller;
        boolean z3 = true;
        if (x2Var != null) {
            z3 = z2 != x2Var.j();
            x2 x2Var2 = this.mFastScroller;
            if (x2Var2.K != z2) {
                x2Var2.K = z2;
                x2Var2.o();
            }
        } else if (z2) {
            x2 x2Var3 = new x2(this);
            this.mFastScroller = x2Var3;
            if (!x2Var3.K) {
                x2Var3.K = true;
                x2Var3.o();
            }
            this.mFastScroller.s(getVerticalScrollbarPosition());
        } else {
            z3 = false;
        }
        x2 x2Var4 = this.mFastScroller;
        if (x2Var4 != null && z3) {
            x2Var4.x();
        }
        if (this.mLayout instanceof StaggeredGridLayoutManager) {
            Log.w(TAG, "FastScroller cannot be used with StaggeredGridLayoutManager.");
        }
    }

    public void seslSetFastScrollerEventListener(j2 j2Var) {
    }

    public void seslSetFastScrollerThreshold(float f10) {
        x2 x2Var = this.mFastScroller;
        if (x2Var == null || f10 < 0.0f) {
            return;
        }
        x2Var.getClass();
        Log.d("SeslFastScroller", "FastScroller setThreshold called = " + f10);
        x2Var.W = f10;
    }

    public void seslSetFillBottomColor(int i6) {
        this.mRectPaint.setColor(i6);
        this.mRoundedCorner.c(12, i6);
    }

    public void seslSetFillBottomEnabled(boolean z2) {
        if (this.mLayout instanceof LinearLayoutManager) {
            this.mDrawRect = z2;
            requestLayout();
        }
    }

    public void seslSetGoToTopBottomPadding(int i6) {
        this.mGoToTopBottomPadding = i6;
    }

    public void seslSetGoToTopEnabled(boolean z2) {
        initGoToTop(z2, k9.a.a0(this.mContext));
    }

    public void seslSetHoverBottomPadding(int i6) {
        this.mHoverBottomAreaHeight = i6;
    }

    public void seslSetHoverScrollEnabled(boolean z2) {
        this.mHoverScrollEnable = z2;
        this.mHoverScrollStateChanged = true;
    }

    public void seslSetHoverTopPadding(int i6) {
        this.mHoverTopAreaHeight = i6;
    }

    public void seslSetImmersiveScrollBottomPadding(int i6) {
        if (i6 >= 0) {
            if (this.mEnableGoToTop) {
                int height = ((getHeight() - this.mGoToTopSize) - this.mGoToTopBottomPadding) - i6;
                if (height < 0) {
                    this.mGoToTopImmersiveBottomPadding = 0;
                    Log.e(TAG, "The Immersive padding value (" + i6 + ") was too large to draw GoToTop.");
                    return;
                }
                this.mGoToTopImmersiveBottomPadding = i6;
                if (this.mGoToTopState != 0) {
                    int width = (((getWidth() - getPaddingLeft()) - getPaddingRight()) / 2) + getPaddingLeft();
                    Rect rect = this.mGoToTopRect;
                    int i10 = this.mGoToTopSize;
                    rect.set(width - (i10 / 2), height, (i10 / 2) + width, i10 + height);
                    ImageView imageView = this.mGoToTopView;
                    Rect rect2 = this.mGoToTopRect;
                    imageView.layout(rect2.left, rect2.top, rect2.right, rect2.bottom);
                }
            }
            x2 x2Var = this.mFastScroller;
            if (x2Var == null || this.mAdapter == null) {
                return;
            }
            x2Var.f3540q = i6;
            x2Var.z();
        }
    }

    public void seslSetIndexTipEnabled(boolean z2) {
        if (!(this.mAdapter instanceof SectionIndexer)) {
            throw new IllegalStateException("In order to use Index Tip, your Adapter has to implements SectionIndexer. or check if setAdapter is preceded.");
        }
        if (z2) {
            q1 q1Var = this.mIndexTip;
            if (q1Var == null) {
                this.mIndexTip = new q1(this, this.mContext);
            } else {
                q1Var.b();
            }
            if (!this.mIndexTipEnabled) {
                getOverlay().add(this.mIndexTip);
            }
            q1.a(this.mIndexTip, getRight(), getBottom(), getPaddingLeft(), getPaddingRight());
        } else if (this.mIndexTipEnabled) {
            getOverlay().remove(this.mIndexTip);
        }
        this.mIndexTipEnabled = z2;
    }

    public void seslSetLastRoundedCorner(boolean z2) {
        this.mDrawLastRoundedCorner = z2;
    }

    public void seslSetLongPressMultiSelectionListener(k2 k2Var) {
    }

    public void seslSetOnGoToTopClickListener(l2 l2Var) {
    }

    public void seslSetOnMultiSelectedListener(m2 m2Var) {
    }

    public void seslSetPagingTouchSlopForStylus(boolean z2) {
        this.mUsePagingTouchSlopForStylus = z2;
    }

    public void seslSetPenSelectionEnabled(boolean z2) {
        this.mIsPenSelectionEnabled = z2;
    }

    public void seslSetPointerIconRotation(float f10) {
        this.mPointerIconRotation = f10;
    }

    public void seslSetSmoothScrollEnabled(boolean z2) {
        s2 s2Var = this.mViewFlinger;
        if (s2Var != null) {
            OverScroller overScroller = s2Var.f3441i;
            Method methodC = k9.c.C(OverScroller.class, "semSetSmoothScrollEnabled", Boolean.TYPE);
            if (methodC != null) {
                k9.c.m0(overScroller, methodC, Boolean.valueOf(z2));
            }
        }
    }

    public void seslShowGoToTopEdge(float f10, float f11, int i6) {
        removeCallbacks(this.mGoToTopEdgeEffectRunnable);
        postDelayed(this.mGoToTopEdgeEffectRunnable, i6);
    }

    public void seslSnapScrollToPosition(int i6) {
        g1 g1Var = new g1(this, this.mContext, computeHorizontalScrollRange() * 0.2f);
        g1Var.f3461a = i6;
        if (getLayoutManager() != null) {
            getLayoutManager().H0(g1Var);
        }
    }

    public void seslStartLongPressMultiSelection() {
        this.mIsLongPressMultiSelection = true;
    }

    public void seslUpdateIndexTipPosition() {
        q1 q1Var = this.mIndexTip;
        if (q1Var != null) {
            if (q1Var.E != 1) {
                q1Var.f3388i = false;
            } else {
                q1Var.f3388i = true;
                q1Var.invalidate();
            }
        }
    }

    public void setAccessibilityDelegateCompat(v2 v2Var) {
        this.mAccessibilityDelegate = v2Var;
        y0.y0.j(this, v2Var);
    }

    public void setAdapter(k1 k1Var) {
        setLayoutFrozen(false);
        setAdapterInternal(k1Var, false, true);
        processDataSetCompletelyChanged(false);
        requestLayout();
    }

    public void setChildDrawingOrderCallback(n1 n1Var) {
        if (n1Var == this.mChildDrawingOrderCallback) {
            return;
        }
        this.mChildDrawingOrderCallback = n1Var;
        setChildrenDrawingOrderEnabled(n1Var != null);
    }

    public boolean setChildImportantForAccessibilityInternal(t2 t2Var, int i6) {
        if (isComputingLayout()) {
            t2Var.mPendingAccessibilityState = i6;
            this.mPendingAccessibilityImportanceChange.add(t2Var);
            return false;
        }
        View view = t2Var.itemView;
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.k0.s(view, i6);
        return true;
    }

    @Override // android.view.ViewGroup
    public void setClipToPadding(boolean z2) {
        if (z2 != this.mClipToPadding) {
            invalidateGlows();
        }
        this.mClipToPadding = z2;
        super.setClipToPadding(z2);
        if (this.mFirstLayoutComplete) {
            requestLayout();
        }
    }

    public void setEdgeEffectFactory(o1 o1Var) {
        o1Var.getClass();
        this.mEdgeEffectFactory = o1Var;
        invalidateGlows();
    }

    public void setHasFixedSize(boolean z2) {
        this.mHasFixedSize = z2;
    }

    public void setItemAnimator(t1 t1Var) {
        t1 t1Var2 = this.mItemAnimator;
        if (t1Var2 != null) {
            t1Var2.g();
            this.mItemAnimator.f3455e = null;
        }
        this.mItemAnimator = t1Var;
        if (t1Var != null) {
            t1Var.f3455e = this.mItemAnimatorListener;
            t1Var.f3457i = this;
        }
    }

    public void setItemViewCacheSize(int i6) {
        f2 f2Var = this.mRecycler;
        f2Var.f3217e = i6;
        f2Var.o();
    }

    @Deprecated
    public void setLayoutFrozen(boolean z2) {
        suppressLayout(z2);
    }

    public void setLayoutManager(x1 x1Var) {
        c1 c1Var;
        RecyclerView recyclerView;
        if (x1Var == this.mLayout) {
            return;
        }
        boolean z2 = x1Var instanceof LinearLayoutManager;
        int i6 = 0;
        this.mDrawRect = this.mDrawRect && z2;
        this.mDrawLastRoundedCorner = this.mDrawLastRoundedCorner && z2;
        stopScroll();
        if (this.mLayout != null) {
            t1 t1Var = this.mItemAnimator;
            if (t1Var != null) {
                t1Var.g();
            }
            this.mLayout.q0(this.mRecycler);
            this.mLayout.r0(this.mRecycler);
            f2 f2Var = this.mRecycler;
            f2Var.f3213a.clear();
            f2Var.h();
            if (this.mIsAttached) {
                x1 x1Var2 = this.mLayout;
                x1Var2.f3509m = false;
                x1Var2.X(this);
            }
            this.mLayout.C0(null);
            this.mLayout = null;
        } else {
            f2 f2Var2 = this.mRecycler;
            f2Var2.f3213a.clear();
            f2Var2.h();
        }
        j jVar = this.mChildHelper;
        jVar.f3257b.g();
        ArrayList arrayList = jVar.f3258c;
        int size = arrayList.size();
        while (true) {
            size--;
            c1Var = jVar.f3256a;
            if (size < 0) {
                break;
            }
            View view = (View) arrayList.get(size);
            c1Var.getClass();
            t2 childViewHolderInt = getChildViewHolderInt(view);
            if (childViewHolderInt != null) {
                childViewHolderInt.onLeftHiddenState(c1Var.f3157a);
            }
            arrayList.remove(size);
        }
        int iB = c1Var.b();
        while (true) {
            recyclerView = c1Var.f3157a;
            if (i6 >= iB) {
                break;
            }
            View childAt = recyclerView.getChildAt(i6);
            recyclerView.dispatchChildDetached(childAt);
            childAt.clearAnimation();
            i6++;
        }
        recyclerView.removeAllViews();
        this.mLayout = x1Var;
        if (x1Var != null) {
            if (x1Var.f3504h != null) {
                StringBuilder sb2 = new StringBuilder("LayoutManager ");
                sb2.append(x1Var);
                sb2.append(" is already attached to a RecyclerView:");
                throw new IllegalArgumentException(android.support.v4.media.e.k(x1Var.f3504h, sb2));
            }
            x1Var.C0(this);
            if (this.mIsAttached) {
                x1 x1Var3 = this.mLayout;
                x1Var3.f3509m = true;
                x1Var3.W(this);
            }
        }
        this.mRecycler.o();
        requestLayout();
    }

    @Override // android.view.ViewGroup
    @Deprecated
    public void setLayoutTransition(LayoutTransition layoutTransition) {
        if (layoutTransition != null) {
            throw new IllegalArgumentException("Providing a LayoutTransition into RecyclerView is not supported. Please use setItemAnimator() instead for animating changes to the items in this RecyclerView");
        }
        super.setLayoutTransition(null);
    }

    @Override // android.view.View
    public void setNestedScrollingEnabled(boolean z2) {
        y0.t scrollingChildHelper = getScrollingChildHelper();
        if (scrollingChildHelper.f25891d) {
            WeakHashMap weakHashMap = y0.y0.f25901a;
            y0.q0.z(scrollingChildHelper.f25890c);
        }
        scrollingChildHelper.f25891d = z2;
    }

    public void setOnFlingListener(a2 a2Var) {
        this.mOnFlingListener = a2Var;
    }

    @Deprecated
    public void setOnScrollListener(c2 c2Var) {
        this.mScrollListener = c2Var;
    }

    public void setPreserveFocusAfterLayout(boolean z2) {
        this.mPreserveFocusAfterLayout = z2;
    }

    public void setRecycledViewPool(e2 e2Var) {
        f2 f2Var = this.mRecycler;
        RecyclerView recyclerView = f2Var.f3220h;
        f2Var.g(recyclerView.mAdapter, false);
        e2 e2Var2 = f2Var.f3219g;
        if (e2Var2 != null) {
            e2Var2.f3196b--;
        }
        f2Var.f3219g = e2Var;
        if (e2Var != null && recyclerView.getAdapter() != null) {
            f2Var.f3219g.f3196b++;
        }
        f2Var.f();
    }

    @Deprecated
    public void setRecyclerListener(g2 g2Var) {
        this.mRecyclerListener = g2Var;
    }

    void setScrollState(int i6) {
        q1 q1Var;
        if (i6 == this.mScrollState) {
            return;
        }
        StringBuilder sbF = androidx.appcompat.widget.b3.f("setting scroll state to ", i6, " from ");
        sbF.append(this.mScrollState);
        Log.d(TAG, sbF.toString());
        this.mScrollState = i6;
        if (i6 != 2) {
            stopScrollersInternal();
        }
        dispatchOnScrollStateChanged(i6);
        if (i6 == 1) {
            this.mEdgeEffectByDragging = false;
        }
        if (i6 == 0 && this.mIndexTipEnabled && (q1Var = this.mIndexTip) != null) {
            q1Var.b();
        }
    }

    public void setScrollingTouchSlop(int i6) {
        ViewConfiguration viewConfiguration = ViewConfiguration.get(getContext());
        Log.d(TAG, "setScrollingTouchSlop(): slopConstant[" + i6 + "]");
        seslSetPagingTouchSlopForStylus(false);
        if (i6 != 0) {
            if (i6 == 1) {
                this.mTouchSlop = viewConfiguration.getScaledPagingTouchSlop();
                return;
            }
            Log.w(TAG, "setScrollingTouchSlop(): bad argument constant " + i6 + "; using default value");
        }
        this.mTouchSlop = viewConfiguration.getScaledTouchSlop();
    }

    public void setViewCacheExtension(r2 r2Var) {
        this.mRecycler.getClass();
    }

    public boolean shouldDeferAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        if (!isComputingLayout()) {
            return false;
        }
        int iA = accessibilityEvent != null ? z0.b.a(accessibilityEvent) : 0;
        this.mEatenAccessibilityChangeFlags |= iA != 0 ? iA : 0;
        return true;
    }

    public void showGoToTop() {
        if (this.mEnableGoToTop && canScrollUp() && this.mGoToTopState != 2) {
            setupGoToTop(1);
            autoHide(1);
        }
    }

    public boolean showPointerIcon(MotionEvent motionEvent, int i6) {
        uh.a.X(motionEvent.getDevice(), i6);
        return true;
    }

    public void smoothScrollBy(int i6, int i10) {
        smoothScrollBy(i6, i10, null);
    }

    public void smoothScrollToPosition(int i6) {
        if (this.mLayoutSuppressed) {
            return;
        }
        x1 x1Var = this.mLayout;
        if (x1Var == null) {
            Log.e(TAG, "Cannot smooth scroll without a LayoutManager set. Call setLayoutManager with a non-null argument.");
        } else {
            x1Var.G0(this, this.mState, i6);
        }
    }

    public void smoothScrollToPositionJumpIfNeeded(int i6) {
        int iFindFirstVisibleItemPosition = findFirstVisibleItemPosition();
        boolean z2 = iFindFirstVisibleItemPosition > i6;
        int iFindLastVisibleItemPosition = z2 ? iFindFirstVisibleItemPosition : findLastVisibleItemPosition();
        int iAbs = Math.abs(((z2 ? 1 : -1) * i6) + (getChildCount() * 2));
        if (computeVerticalScrollOffset() != 0) {
            stopScroll();
        }
        if (Settings.System.getInt(getContext().getContentResolver(), "remove_animations", 0) == 1) {
            scrollToPosition(0);
            return;
        }
        x1 x1Var = this.mLayout;
        if (x1Var instanceof StaggeredGridLayoutManager) {
            ((StaggeredGridLayoutManager) x1Var).k1(i6, false);
            return;
        }
        if (iFindFirstVisibleItemPosition > 0 && ((z2 && iAbs > 0 && iAbs < iFindLastVisibleItemPosition) || (!z2 && iAbs > 0 && iAbs > iFindLastVisibleItemPosition))) {
            jumpToPosition(iAbs);
        }
        post(new d1(this, i6));
    }

    public void startInterceptRequestLayout() {
        int i6 = this.mInterceptRequestLayoutDepth + 1;
        this.mInterceptRequestLayoutDepth = i6;
        if (i6 != 1 || this.mLayoutSuppressed) {
            return;
        }
        this.mLayoutWasDefered = false;
    }

    @Override // android.view.View
    public boolean startNestedScroll(int i6) {
        return getScrollingChildHelper().h(i6, 0);
    }

    public void stopInterceptRequestLayout(boolean z2) {
        if (this.mInterceptRequestLayoutDepth < 1) {
            this.mInterceptRequestLayoutDepth = 1;
        }
        if (!z2 && !this.mLayoutSuppressed) {
            this.mLayoutWasDefered = false;
        }
        if (this.mInterceptRequestLayoutDepth == 1) {
            if (z2 && this.mLayoutWasDefered && !this.mLayoutSuppressed && this.mLayout != null && this.mAdapter != null) {
                dispatchLayout();
            }
            if (!this.mLayoutSuppressed) {
                this.mLayoutWasDefered = false;
            }
        }
        this.mInterceptRequestLayoutDepth--;
    }

    @Override // android.view.View
    public void stopNestedScroll() {
        getScrollingChildHelper().i(0);
    }

    public void stopScroll() {
        setScrollState(0);
        stopScrollersInternal();
    }

    @Override // android.view.ViewGroup
    public final void suppressLayout(boolean z2) {
        if (z2 != this.mLayoutSuppressed) {
            assertNotInLayoutOrScroll("Do not suppressLayout in layout or scroll");
            if (z2) {
                long jUptimeMillis = SystemClock.uptimeMillis();
                onTouchEvent(MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 3, 0.0f, 0.0f, 0));
                this.mLayoutSuppressed = true;
                this.mIgnoreMotionEventTillDown = true;
                stopScroll();
                return;
            }
            this.mLayoutSuppressed = false;
            if (this.mLayoutWasDefered && this.mLayout != null && this.mAdapter != null) {
                requestLayout();
            }
            this.mLayoutWasDefered = false;
        }
    }

    public void swapAdapter(k1 k1Var, boolean z2) {
        setLayoutFrozen(false);
        setAdapterInternal(k1Var, true, z2);
        processDataSetCompletelyChanged(true);
        requestLayout();
    }

    @Override // android.view.View
    public boolean verifyDrawable(Drawable drawable) {
        return this.mGoToTopImage == drawable || super.verifyDrawable(drawable);
    }

    public void viewRangeUpdate(int i6, int i10, Object obj) {
        int i11;
        int i12;
        int iH = this.mChildHelper.h();
        int i13 = i10 + i6;
        for (int i14 = 0; i14 < iH; i14++) {
            View viewG = this.mChildHelper.g(i14);
            t2 childViewHolderInt = getChildViewHolderInt(viewG);
            if (childViewHolderInt != null && !childViewHolderInt.shouldIgnore() && (i12 = childViewHolderInt.mPosition) >= i6 && i12 < i13) {
                childViewHolderInt.addFlags(2);
                childViewHolderInt.addChangePayload(obj);
                ((y1) viewG.getLayoutParams()).f3554i = true;
            }
        }
        f2 f2Var = this.mRecycler;
        ArrayList arrayList = f2Var.f3215c;
        int size = arrayList.size();
        while (true) {
            size--;
            if (size < 0) {
                return;
            }
            t2 t2Var = (t2) arrayList.get(size);
            if (t2Var != null && (i11 = t2Var.mPosition) >= i6 && i11 < i13) {
                t2Var.addFlags(2);
                f2Var.i(size);
            }
        }
    }

    public RecyclerView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, com.sec.android.app.launcher.R.attr.recyclerViewStyle);
    }

    /* JADX WARN: Code duplicated, block: B:15:0x002a  */
    /* JADX WARN: Code duplicated, block: B:17:0x0034  */
    /* JADX WARN: Code duplicated, block: B:22:0x0036 A[SYNTHETIC] */
    public t2 findViewHolderForPosition(int i6, boolean z2) {
        int iH = this.mChildHelper.h();
        t2 t2Var = null;
        for (int i10 = 0; i10 < iH; i10++) {
            t2 childViewHolderInt = getChildViewHolderInt(this.mChildHelper.g(i10));
            if (childViewHolderInt != null && !childViewHolderInt.isRemoved()) {
                if (z2) {
                    if (childViewHolderInt.mPosition != i6) {
                        continue;
                    } else {
                        if (this.mChildHelper.j(childViewHolderInt.itemView)) {
                            return childViewHolderInt;
                        }
                        t2Var = childViewHolderInt;
                    }
                } else if (childViewHolderInt.getLayoutPosition() != i6) {
                    continue;
                } else {
                    if (this.mChildHelper.j(childViewHolderInt.itemView)) {
                        return childViewHolderInt;
                    }
                    t2Var = childViewHolderInt;
                }
            }
        }
        return t2Var;
    }

    public void onExitLayoutOrScroll(boolean z2) {
        int i6 = this.mLayoutOrScrollCounter - 1;
        this.mLayoutOrScrollCounter = i6;
        if (i6 < 1) {
            this.mLayoutOrScrollCounter = 0;
            if (z2) {
                dispatchContentChangedIfNecessary();
                dispatchPendingImportantForAccessibilityChanges();
            }
        }
    }

    public void seslSetGoToTopEnabled(boolean z2, boolean z3) {
        initGoToTop(z2, z3);
    }

    public void smoothScrollBy(int i6, int i10, Interpolator interpolator) {
        smoothScrollBy(i6, i10, interpolator, Integer.MIN_VALUE);
    }

    public RecyclerView(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6);
        this.mObserver = new h2(this);
        this.mRecycler = new f2(this);
        this.mViewInfoStore = new j3();
        this.mUpdateChildViewsRunnable = new h1(this, 0);
        this.mTempRect = new Rect();
        this.mTempRect2 = new Rect();
        this.mTempRectF = new RectF();
        this.mRecyclerListeners = new ArrayList();
        this.mItemDecorations = new ArrayList<>();
        this.mOnItemTouchListeners = new ArrayList<>();
        this.mInterceptRequestLayoutDepth = 0;
        this.mDataSetHasChangedAfterLayout = false;
        this.mDispatchItemsChangedEvent = false;
        this.mLayoutOrScrollCounter = 0;
        this.mDispatchScrollCounter = 0;
        this.mEdgeEffectFactory = sDefaultEdgeEffectFactory;
        this.mItemAnimator = new r();
        this.mScrollState = 0;
        this.mScrollPointerId = -1;
        this.mScaledHorizontalScrollFactor = Float.MIN_VALUE;
        this.mScaledVerticalScrollFactor = Float.MIN_VALUE;
        int i10 = 1;
        this.mPreserveFocusAfterLayout = true;
        this.mViewFlinger = new s2(this);
        this.mPrefetchRegistry = ALLOW_THREAD_GAP_WORK ? new d0() : null;
        this.mState = new p2();
        this.mItemsAddedOrRemoved = false;
        this.mItemsChanged = false;
        this.mItemAnimatorListener = new c1(this);
        this.mPostedAnimatorRunner = false;
        int i11 = 2;
        this.mMinMaxLayoutPositions = new int[2];
        this.mScrollOffset = new int[2];
        this.mNestedOffsets = new int[2];
        this.mWindowOffsets = new int[2];
        this.mEdgeEffectByDragging = false;
        this.ON_ABSORB_VELOCITY = 10000;
        this.mIndexTipEnabled = false;
        this.mRecyclerViewOffsets = new int[2];
        this.mMotionEventUpPendingFlag = MediaHttpDownloader.MAXIMUM_CHUNK_SIZE;
        this.mIsSkipMoveEvent = false;
        this.mFrameLatency = FRAME_LATENCY_LIMIT;
        this.mIsNeedCheckLatency = true;
        this.mLastItemAddRemoveAnim = null;
        this.mIsSetOnlyAddAnim = false;
        this.mIsSetOnlyRemoveAnim = false;
        this.mLastItemAnimTop = -1;
        this.mPreventFirstGlow = false;
        this.mAnimListener = new f1(this, i10);
        this.mReusableIntPair = new int[2];
        this.mTouchSlop2 = 0;
        this.mPagingTouchSlop = 0;
        this.mUsePagingTouchSlopForStylus = false;
        this.mGoToToFadeOutRunnable = new h1(this, 4);
        this.mGoToToFadeInRunnable = new h1(this, 5);
        this.mAutoHide = new h1(this, 6);
        this.mEnableGoToTop = false;
        this.mSizeChnage = false;
        this.mGoToToping = false;
        this.mSeslOverlayFeatureHeight = 0;
        this.mGoToTopRect = new Rect();
        this.mGoToTopState = 0;
        this.mGoToTopLastState = 0;
        this.mShowFadeOutGTP = 0;
        this.mIsPenSelectionEnabled = true;
        this.mIsPenPressed = false;
        this.mIsFirstPenMoveEvent = true;
        this.mIsNeedPenSelection = false;
        this.mPenDragSelectedViewPosition = -1;
        this.mIsPenDragBlockEnabled = true;
        this.mPenDragStartX = 0;
        this.mPenDragStartY = 0;
        this.mPenDragEndX = 0;
        this.mPenDragEndY = 0;
        this.mPenDragBlockLeft = 0;
        this.mPenDragBlockTop = 0;
        this.mPenDragBlockRight = 0;
        this.mPenDragBlockBottom = 0;
        this.mPenTrackedChild = null;
        this.mPenTrackedChildPosition = -1;
        this.mPenDistanceFromTrackedChildTop = 0;
        this.mPenDragBlockRect = new Rect();
        this.mInitialTopOffsetOfScreen = 0;
        this.mRemainNestedScrollRange = 0;
        this.mNestedScrollRange = 0;
        this.mHasNestedScrollRange = false;
        this.mIsCtrlKeyPressed = false;
        this.mIsLongPressMultiSelection = false;
        this.mIsFirstMultiSelectionMove = true;
        this.mIsCtrlMultiSelection = false;
        this.mDrawRect = false;
        this.mDrawLastRoundedCorner = true;
        this.mDrawReverse = false;
        this.mBlackTop = -1;
        this.mLastBlackTop = -1;
        this.mAnimatedBlackTop = -1;
        this.mRectPaint = new Paint();
        this.mIsPenHovered = false;
        this.mRootViewCheckForDialog = null;
        this.mIsPenSelectPointerSetted = false;
        this.mIsNeedPenSelectIconSet = false;
        this.mOldTextViewHoverState = false;
        this.mNewTextViewHoverState = false;
        this.mHoverScrollSpeed = 0;
        this.mPointerIconRotation = 0.0f;
        int[] iArr = new int[4];
        iArr[0] = xn.s.y();
        Method methodD = k9.c.D("android.view.PointerIcon", "hidden_SEM_TYPE_STYLUS_SCROLL_RIGHT", new Class[0]);
        Object objM0 = methodD != null ? k9.c.m0(null, methodD, new Object[0]) : null;
        iArr[1] = objM0 instanceof Integer ? ((Integer) objM0).intValue() : 13;
        iArr[2] = xn.s.x();
        Method methodD2 = k9.c.D("android.view.PointerIcon", "hidden_SEM_TYPE_STYLUS_SCROLL_LEFT", new Class[0]);
        Object objM1 = methodD2 != null ? k9.c.m0(null, methodD2, new Object[0]) : null;
        iArr[3] = objM1 instanceof Integer ? ((Integer) objM1).intValue() : 17;
        this.mHoverScrollArrows = iArr;
        this.mHoverRecognitionDurationTime = 0L;
        this.mHoverRecognitionCurrentTime = 0L;
        this.mHoverRecognitionStartTime = 0L;
        this.mHoverScrollTimeInterval = 300L;
        this.mPenDragScrollTimeInterval = 500L;
        this.mHoverScrollStartTime = 0L;
        this.mHoverScrollDirection = -1;
        this.mIsHoverOverscrolled = false;
        this.mIsSendHoverScrollState = false;
        this.mHoverScrollStateForListener = 0;
        this.mIsEnabledPaddingInHoverScroll = false;
        this.mHoverAreaEnter = false;
        this.mSelectorRect = new Rect();
        this.mHoverScrollEnable = true;
        this.mHoverScrollStateChanged = false;
        this.mNeedsHoverScroll = false;
        this.mHoverTopAreaHeight = 0;
        this.mHoverBottomAreaHeight = 0;
        this.mListPadding = new Rect();
        this.mChildBound = new Rect();
        this.mExtraPaddingInTopHoverArea = 0;
        this.mExtraPaddingInBottomHoverArea = 0;
        this.mIsCloseChildSetted = false;
        this.mOldHoverScrollDirection = -1;
        this.mCloseChildByTop = null;
        this.mCloseChildPositionByTop = -1;
        this.mDistanceFromCloseChildTop = 0;
        this.mCloseChildByBottom = null;
        this.mCloseChildPositionByBottom = -1;
        this.mDistanceFromCloseChildBottom = 0;
        this.mHoverHandler = new i1(this, Looper.getMainLooper());
        this.mPendingAccessibilityImportanceChange = new ArrayList();
        this.mItemAnimatorRunner = new h1(this, i10);
        this.mLastAutoMeasureNonExactMeasuredWidth = 0;
        this.mLastAutoMeasureNonExactMeasuredHeight = 0;
        this.mViewInfoProcessCallback = new c1(this);
        this.mGoToTopEdgeEffectRunnable = new h1(this, i11);
        setScrollContainer(true);
        setFocusableInTouchMode(true);
        this.mContext = context;
        seslInitConfigurations(context);
        this.mPhysicalCoef = context.getResources().getDisplayMetrics().density * 160.0f * 386.0878f * 0.84f;
        setWillNotDraw(getOverScrollMode() == 2);
        this.mItemAnimator.f3455e = this.mItemAnimatorListener;
        initAdapterManager();
        initChildrenHelper();
        initAutofill();
        WeakHashMap weakHashMap = y0.y0.f25901a;
        if (y0.k0.c(this) == 0) {
            y0.k0.s(this, 1);
        }
        this.mAccessibilityManager = (AccessibilityManager) getContext().getSystemService("accessibility");
        setAccessibilityDelegateCompat(new v2(this));
        int[] iArr2 = u2.a.f23490b;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, iArr2, i6, 0);
        y0.v0.c(this, context, iArr2, attributeSet, typedArrayObtainStyledAttributes, i6, 0);
        String string = typedArrayObtainStyledAttributes.getString(8);
        if (typedArrayObtainStyledAttributes.getInt(2, -1) == -1) {
            setDescendantFocusability(262144);
        }
        this.mClipToPadding = typedArrayObtainStyledAttributes.getBoolean(1, true);
        boolean z2 = typedArrayObtainStyledAttributes.getBoolean(3, false);
        this.mEnableFastScroller = z2;
        if (z2) {
            initFastScroller((StateListDrawable) typedArrayObtainStyledAttributes.getDrawable(6), typedArrayObtainStyledAttributes.getDrawable(7), (StateListDrawable) typedArrayObtainStyledAttributes.getDrawable(4), typedArrayObtainStyledAttributes.getDrawable(5));
        }
        typedArrayObtainStyledAttributes.recycle();
        createLayoutManager(context, string, attributeSet, i6, 0);
        int[] iArr3 = NESTED_SCROLLING_ATTRS;
        TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(attributeSet, iArr3, i6, 0);
        y0.v0.c(this, context, iArr3, attributeSet, typedArrayObtainStyledAttributes2, i6, 0);
        boolean z3 = typedArrayObtainStyledAttributes2.getBoolean(0, true);
        typedArrayObtainStyledAttributes2.recycle();
        Resources resources = context.getResources();
        TypedValue typedValue = new TypedValue();
        this.mPenDragBlockImage = resources.getDrawable(com.sec.android.app.launcher.R.drawable.sesl_pen_block_selection);
        context.getTheme().resolveAttribute(com.sec.android.app.launcher.R.attr.roundedCornerColor, typedValue, true);
        int i12 = typedValue.resourceId;
        if (i12 > 0) {
            this.mRectColor = resources.getColor(i12);
        }
        this.mRectPaint.setColor(this.mRectColor);
        this.mRectPaint.setStyle(Paint.Style.FILL_AND_STROKE);
        this.mItemAnimator.f3457i = this;
        i.c cVar = new i.c(getContext());
        this.mRoundedCorner = cVar;
        cVar.d(12);
        setNestedScrollingEnabled(z3);
        setTag(com.sec.android.app.launcher.R.id.is_pooling_container_tag, Boolean.TRUE);
    }

    public boolean dispatchNestedPreScroll(int i6, int i10, int[] iArr, int[] iArr2, int i11) {
        return getScrollingChildHelper().c(i6, i10, iArr, iArr2, i11);
    }

    public boolean dispatchNestedScroll(int i6, int i10, int i11, int i12, int[] iArr, int i13) {
        return getScrollingChildHelper().e(i6, i10, i11, i12, iArr, i13, null);
    }

    public boolean hasNestedScrollingParent(int i6) {
        return getScrollingChildHelper().g(i6);
    }

    public void smoothScrollBy(int i6, int i10, Interpolator interpolator, int i11) {
        smoothScrollBy(i6, i10, interpolator, i11, false);
    }

    public boolean startNestedScroll(int i6, int i10) {
        return getScrollingChildHelper().h(i6, i10);
    }

    @Override // y0.r
    public void stopNestedScroll(int i6) {
        getScrollingChildHelper().i(i6);
    }

    public void smoothScrollBy(int i6, int i10, Interpolator interpolator, int i11, boolean z2) {
        x1 x1Var = this.mLayout;
        if (x1Var == null) {
            Log.e(TAG, "Cannot smooth scroll without a LayoutManager set. Call setLayoutManager with a non-null argument.");
            return;
        }
        if (this.mLayoutSuppressed) {
            return;
        }
        if (!x1Var.h()) {
            i6 = 0;
        }
        if (!this.mLayout.i()) {
            i10 = 0;
        }
        if (i6 == 0 && i10 == 0) {
            return;
        }
        if (i11 == Integer.MIN_VALUE || i11 > 0) {
            if (z2) {
                int i12 = i6 != 0 ? 1 : 0;
                if (i10 != 0) {
                    i12 |= 2;
                }
                startNestedScroll(i12, 1);
            }
            this.mViewFlinger.c(i6, i10, interpolator, i11);
            showGoToTop();
            return;
        }
        scrollBy(i6, i10);
    }

    public final void dispatchNestedScroll(int i6, int i10, int i11, int i12, int[] iArr, int i13, int[] iArr2) {
        getScrollingChildHelper().e(i6, i10, i11, i12, iArr, i13, iArr2);
    }

    public void addItemDecoration(u1 u1Var) {
        addItemDecoration(u1Var, -1);
    }

    @Override // android.view.ViewGroup
    public ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        x1 x1Var = this.mLayout;
        if (x1Var != null) {
            return x1Var.x(layoutParams);
        }
        throw new IllegalStateException(android.support.v4.media.e.k(this, new StringBuilder("RecyclerView has no LayoutManager")));
    }

    public void seslSetIndexTipEnabled(boolean z2, int i6) {
        seslSetIndexTipEnabled(z2);
        this.mIndexTip.f3391l = i6;
    }
}
