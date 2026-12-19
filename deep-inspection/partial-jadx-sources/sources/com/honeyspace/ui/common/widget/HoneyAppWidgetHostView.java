package com.honeyspace.ui.common.widget;

import android.appwidget.AppWidgetHostView;
import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Outline;
import android.graphics.Path;
import android.graphics.Point;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.os.SystemClock;
import android.os.UserHandle;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.AdapterView;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.RemoteViews;
import android.widget.StackView;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.ComponentConstants;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.transition.AnimatableWidgetView;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.DualAppUtils;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.drag.DragOutlineGenerator;
import com.honeyspace.ui.common.drag.OutlineBitmapProvider;
import com.honeyspace.ui.common.reflection.AppWidgetHostViewReflection;
import com.honeyspace.ui.common.trace.TraceUtils;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchEvent;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchInfo;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchOperable;
import com.honeyspace.ui.common.util.BitmapUtils;
import com.honeyspace.ui.common.util.FileUtils;
import com.samsung.android.knox.SemPersonaManager;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import mm.n;
import um.g;

/* JADX INFO: loaded from: classes2.dex */
public class HoneyAppWidgetHostView extends AppWidgetHostView implements View.OnLongClickListener, WidgetDropAcceptable, SpannableView, AnimatableWidgetView, OutlineBitmapProvider, UniversalSwitchOperable, LogTag {
    public static final Companion Companion = new Companion(null);
    private static final int POOL_SIZE;
    private static final ThreadPoolExecutor THREAD_POOL_EXECUTOR;
    private static final int UPDATE_LOCK_TIMEOUT_MILLIS = 1000;
    private ImageView cachedImageView;
    private boolean childrenFocused;
    private final int containerId;
    private int containerItemId;
    private final ViewOutlineProvider cornerRadiusEnforcementOutline;
    private RemoteViews deferredRemoteViews;
    private long deferringUpdatesTimeLimit;
    private final int dropTargetType;
    private boolean enableExecutor;
    private float enforcedCornerRadius;
    private final Rect enforcedRectangle;
    private View initialWidgetView;
    private boolean isForWallPaperPreview;
    private boolean isScrollable;
    private boolean isScrolling;
    private final boolean isStackedWidget;
    private int itemId;
    private final LayoutInflater layoutInflater;
    private CheckLongPressHelper longPressHelper;
    private boolean moveToOther;
    private ResizeResult resizeResult;
    private boolean restored;
    private final String tag;
    private final PointF touchDownCoordinate;
    private UniversalSwitchInfo universalSwitchInfo;
    private final View view;
    private final WidgetLoggingHelper widgetLoggingHelper;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final ThreadPoolExecutor getTHREAD_POOL_EXECUTOR() {
            return HoneyAppWidgetHostView.THREAD_POOL_EXECUTOR;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.widget.HoneyAppWidgetHostView$addView$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.widget.HoneyAppWidgetHostView$addView$2", f = "HoneyAppWidgetHostView.kt", i = {}, l = {315}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements um.e {
        final /* synthetic */ View $child;
        int label;
        final /* synthetic */ HoneyAppWidgetHostView this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(View view, HoneyAppWidgetHostView honeyAppWidgetHostView, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$child = view;
            this.this$0 = honeyAppWidgetHostView;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$child, this.this$0, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                View view = this.$child;
                if (view != null) {
                    view.setVisibility(4);
                }
                this.label = 1;
                if (DelayKt.delay(3000L, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            View view2 = this.$child;
            if (view2 != null) {
                view2.setVisibility(0);
            }
            HoneyAppWidgetHostView honeyAppWidgetHostView = this.this$0;
            honeyAppWidgetHostView.removeView(honeyAppWidgetHostView.cachedImageView);
            this.this$0.cachedImageView = null;
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.widget.HoneyAppWidgetHostView$setAppWidget$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements um.a {
        final /* synthetic */ int $appWidgetId;
        final /* synthetic */ AppWidgetProviderInfo $info;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(int i6, AppWidgetProviderInfo appWidgetProviderInfo) {
            super(0);
            this.$appWidgetId = i6;
            this.$info = appWidgetProviderInfo;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m177invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m177invoke() {
            HoneyAppWidgetHostView.super.setAppWidget(this.$appWidgetId, this.$info);
            WidgetSizeUtil.Companion companion = WidgetSizeUtil.Companion;
            Context context = HoneyAppWidgetHostView.this.getContext();
            gi.k.l(context, "context");
            Rect defaultWidgetPadding$default = WidgetSizeUtil.Companion.getDefaultWidgetPadding$default(companion, context, 0.0f, 2, null);
            HoneyAppWidgetHostView.this.setPadding(defaultWidgetPadding$default.left, defaultWidgetPadding$default.top, defaultWidgetPadding$default.right, defaultWidgetPadding$default.bottom);
        }
    }

    static {
        int iMax = Math.max(Runtime.getRuntime().availableProcessors(), 2);
        POOL_SIZE = iMax;
        THREAD_POOL_EXECUTOR = new ThreadPoolExecutor(iMax, iMax, 1L, TimeUnit.SECONDS, new LinkedBlockingQueue());
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HoneyAppWidgetHostView(Context context) {
        super(context);
        gi.k.m(context, "context");
        this.tag = "HoneyAppWidgetHostView";
        this.view = this;
        this.containerId = -1;
        this.containerItemId = -1;
        this.itemId = -1;
        this.layoutInflater = LayoutInflater.from(context);
        this.enforcedRectangle = new Rect();
        this.enforcedCornerRadius = context.getResources().getDimension(R.dimen.enforced_rounded_corner_max_radius);
        this.cornerRadiusEnforcementOutline = new ViewOutlineProvider() { // from class: com.honeyspace.ui.common.widget.HoneyAppWidgetHostView$cornerRadiusEnforcementOutline$1
            @Override // android.view.ViewOutlineProvider
            public void getOutline(View view, Outline outline) {
                gi.k.m(view, "view");
                gi.k.m(outline, "outline");
                if (this.this$0.enforcedRectangle.isEmpty() || this.this$0.getEnforcedCornerRadius() <= 0.0f) {
                    outline.setEmpty();
                } else {
                    outline.setAlpha(0.0f);
                    outline.setRoundRect(this.this$0.enforcedRectangle, this.this$0.getEnforcedCornerRadius());
                }
            }
        };
        this.widgetLoggingHelper = new WidgetLoggingHelper(ContextExtensionKt.getHomeAppContext(context));
        this.touchDownCoordinate = new PointF();
        makeLongPressHelper();
        setExecutor(THREAD_POOL_EXECUTOR);
        setFocusable(1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean addView$lambda$4$lambda$3(HoneyAppWidgetHostView honeyAppWidgetHostView, View view, MotionEvent motionEvent) {
        gi.k.m(honeyAppWidgetHostView, "this$0");
        if (motionEvent.getAction() != 0) {
            return false;
        }
        LogTagBuildersKt.info(honeyAppWidgetHostView, "User's ACTION_DOWN while isCachedImageApplied. " + honeyAppWidgetHostView.getAppWidgetId());
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(honeyAppWidgetHostView), null, null, new HoneyAppWidgetHostView$addView$1$1$1(honeyAppWidgetHostView, null), 3, null);
        return false;
    }

    private final boolean checkChildrenViews(ViewGroup viewGroup) {
        int childCount = viewGroup.getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = viewGroup.getChildAt(i6);
            if ((childAt instanceof ViewGroup) && checkScrollableRecursively((ViewGroup) childAt)) {
                return true;
            }
        }
        return false;
    }

    private final boolean checkScrollableRecursively(ViewGroup viewGroup) {
        if (viewGroup instanceof StackView) {
            return true;
        }
        return ((viewGroup instanceof AdapterView) && (viewGroup.canScrollVertically(1) || viewGroup.canScrollVertically(-1))) || checkChildrenViews(viewGroup);
    }

    private final boolean checkSkipRoundedCorners() {
        AppWidgetProviderInfo appWidgetInfo = getAppWidgetInfo();
        if (appWidgetInfo != null && appWidgetInfo.getProfile() != null) {
            DualAppUtils dualAppUtils = DualAppUtils.INSTANCE;
            UserHandle profile = appWidgetInfo.getProfile();
            gi.k.l(profile, "info.profile");
            if (dualAppUtils.isDualAppId(profile) || SemPersonaManager.isKnoxId(appWidgetInfo.getProfile().semGetIdentifier())) {
                return true;
            }
        }
        return false;
    }

    private final void clipRoundedView(Canvas canvas) {
        RectF rectF = new RectF(getPaddingLeft(), getPaddingTop(), getWidth() - getPaddingRight(), getHeight() - getPaddingBottom());
        Path path = new Path();
        path.addRoundRect(rectF, getEnforcedCornerRadius(), getEnforcedCornerRadius(), Path.Direction.CW);
        canvas.clipPath(path);
    }

    private final void dispatchChildFocus(boolean z2) {
        setSelected(z2);
    }

    private final void enforceRoundedCorners() {
        if (checkSkipRoundedCorners()) {
            return;
        }
        if (getEnforcedCornerRadius() <= 0.0f) {
            resetRoundedCorners();
            return;
        }
        RoundedCornerEnforcement.Companion companion = RoundedCornerEnforcement.Companion;
        View viewFindBackground = companion.findBackground(this);
        if (viewFindBackground == null || companion.hasAppWidgetOptedOut(viewFindBackground)) {
            resetRoundedCorners();
            return;
        }
        companion.computeRoundedRectangle(this, viewFindBackground, this.enforcedRectangle);
        setOutlineProvider(this.cornerRadiusEnforcementOutline);
        setClipToOutline(true);
        invalidateOutline();
    }

    private final ViewGroup findParentRecursively(ViewGroup viewGroup) {
        for (int i6 = 0; i6 < 10; i6++) {
            if (viewGroup instanceof ScrollableTouchCatchableView) {
                return viewGroup;
            }
            if (!(viewGroup.getParent() instanceof ViewGroup)) {
                return null;
            }
            ViewParent parent = viewGroup.getParent();
            gi.k.k(parent, "null cannot be cast to non-null type android.view.ViewGroup");
            viewGroup = (ViewGroup) parent;
        }
        return null;
    }

    private final String getCachedFileName(int i6) {
        return i6 + "_thumb";
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final HoneyState getCurrentHoneyState(ViewGroup viewGroup) {
        int i6 = 0;
        View view = viewGroup;
        while (i6 < 10) {
            if (view instanceof ScrollableTouchCatchableView) {
                return ((ScrollableTouchCatchableView) view).getChangedHoneyState();
            }
            if (!(view.getParent() instanceof ViewGroup)) {
                return null;
            }
            ViewParent parent = view.getParent();
            gi.k.k(parent, "null cannot be cast to non-null type android.view.ViewGroup");
            i6++;
            view = (ViewGroup) parent;
        }
        return null;
    }

    private final int getDefaultSpanValue() {
        LogTagBuildersKt.info(this, "appWidgetInfo for " + getAppWidgetId() + " is null");
        return 1;
    }

    private final boolean isCachedImageApplied() {
        return this.cachedImageView != null;
    }

    private final boolean isDeferringUpdates() {
        return SystemClock.uptimeMillis() < this.deferringUpdatesTimeLimit;
    }

    private final boolean isScrollableSkipCondition() {
        ComponentName componentName;
        String packageName;
        AppWidgetProviderInfo appWidgetInfo = getAppWidgetInfo();
        if (appWidgetInfo == null || (componentName = appWidgetInfo.provider) == null || (packageName = componentName.getPackageName()) == null) {
            return false;
        }
        return ComponentConstants.INSTANCE.isEquals(ComponentConstants.EASY_WIDGET_PACKAGE_NAME, packageName);
    }

    private final boolean isVerticalScroll(float f10) {
        return Math.abs(this.touchDownCoordinate.y - f10) > ((float) ViewConfiguration.get(getContext()).getScaledTouchSlop());
    }

    private final boolean isViewModeContent() {
        return AppWidgetHostViewReflection.INSTANCE.getRemoteViewMode(this) == 1;
    }

    private final boolean isViewModeDefault() {
        return AppWidgetHostViewReflection.INSTANCE.getRemoteViewMode(this) == 3;
    }

    private final void resetRoundedCorners() {
        setOutlineProvider(ViewOutlineProvider.BACKGROUND);
        setClipToOutline(false);
    }

    @Override // android.view.ViewGroup
    public void addView(View view) {
        if (!isCachedImageApplied()) {
            super.addView(view);
            return;
        }
        if (!isViewModeDefault()) {
            if (isViewModeContent()) {
                LogTagBuildersKt.info(this, "Change from CachedImage to normal widget. " + getAppWidgetId());
                super.addView(view);
                BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new AnonymousClass2(view, this, null), 3, null);
                return;
            }
            return;
        }
        LogTagBuildersKt.info(this, "This widget is isCachedImageApplied and isViewModeDefault. " + getAppWidgetId());
        this.initialWidgetView = view;
        if (view != null) {
            view.setAlpha(0.0f);
        }
        super.addView(view);
        AppWidgetProviderInfo appWidgetInfo = getAppWidgetInfo();
        if (appWidgetInfo == null || appWidgetInfo.configure == null) {
            return;
        }
        LogTagBuildersKt.info(this, "The configure of this widget is not null. " + getAppWidgetId());
        ImageView imageView = this.cachedImageView;
        if (imageView != null) {
            imageView.setOnTouchListener(new androidx.picker.features.composable.widget.b(5, this));
        }
    }

    @Override // com.honeyspace.sdk.transition.AnimatableWidgetView
    public void beginDeferringUpdates() {
        this.deferringUpdatesTimeLimit = SystemClock.uptimeMillis() + ((long) 1000);
    }

    @Override // android.view.View
    public void cancelLongPress() {
        super.cancelLongPress();
        CheckLongPressHelper checkLongPressHelper = this.longPressHelper;
        if (checkLongPressHelper != null) {
            checkLongPressHelper.cancelLongPress();
        }
    }

    public final void captureWidgetView() throws IOException {
        Bitmap bitmapViewToBitmap;
        if (hasEnforcedCornerRadius()) {
            RectF rectF = new RectF();
            rectF.left = 0.0f;
            rectF.right = getView().getWidth();
            rectF.top = 0.0f;
            rectF.bottom = getView().getHeight();
            Path path = new Path();
            path.addRoundRect(rectF, getEnforcedCornerRadius(), getEnforcedCornerRadius(), Path.Direction.CW);
            BitmapUtils bitmapUtils = BitmapUtils.INSTANCE;
            View childAt = getChildAt(0);
            gi.k.l(childAt, "this.getChildAt(0)");
            bitmapViewToBitmap = bitmapUtils.outlineViewToBitmap(childAt, path);
        } else {
            BitmapUtils bitmapUtils2 = BitmapUtils.INSTANCE;
            View childAt2 = getChildAt(0);
            gi.k.l(childAt2, "this.getChildAt(0)");
            bitmapViewToBitmap = bitmapUtils2.viewToBitmap(childAt2);
        }
        if (bitmapViewToBitmap != null) {
            FileUtils fileUtils = FileUtils.INSTANCE;
            Context context = getContext();
            gi.k.l(context, "context");
            BitmapUtils.INSTANCE.saveBitmapToPngFile(new File(fileUtils.getTargetDir(context, WidgetConstant.BOOT_CACHE_WIDGET_FOLDER_NAME), getCachedFileName(getAppWidgetId())), bitmapViewToBitmap);
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void clearChildFocus(View view) {
        super.clearChildFocus(view);
        dispatchChildFocus(false);
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        gi.k.m(keyEvent, "event");
        if (!this.childrenFocused || ((keyEvent.getKeyCode() != 111 && keyEvent.getKeyCode() != 4) || keyEvent.getAction() != 1)) {
            return super.dispatchKeyEvent(keyEvent);
        }
        this.childrenFocused = false;
        requestFocus();
        return true;
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchUnhandledMove(View view, int i6) {
        return this.childrenFocused;
    }

    @Override // android.view.View
    public void draw(Canvas canvas) {
        Integer numValueOf;
        gi.k.m(canvas, "canvas");
        if (!this.isForWallPaperPreview || checkSkipRoundedCorners()) {
            numValueOf = null;
        } else {
            numValueOf = Integer.valueOf(canvas.save());
            clipRoundedView(canvas);
        }
        super.draw(canvas);
        if (numValueOf != null) {
            canvas.restoreToCount(numValueOf.intValue());
        }
        this.isForWallPaperPreview = false;
    }

    @Override // com.honeyspace.sdk.transition.AnimatableWidgetView
    public void endDeferringUpdates() {
        this.deferringUpdatesTimeLimit = 0L;
        RemoteViews remoteViews = this.deferredRemoteViews;
        if (remoteViews != null) {
            updateAppWidget(remoteViews);
        }
        this.deferredRemoteViews = null;
    }

    @Override // com.honeyspace.sdk.transition.AnimatableWidgetView
    public View findBackground() {
        return AnimatableWidgetView.DefaultImpls.findBackground(this);
    }

    @Override // com.honeyspace.ui.common.drag.OutlineBitmapProvider
    public Point getCenterPosition() {
        return new Point(getMeasuredWidth() / 2, getMeasuredHeight() / 2);
    }

    public final boolean getChildrenFocused() {
        return this.childrenFocused;
    }

    @Override // com.honeyspace.ui.common.widget.WidgetDropAcceptable
    public int getContainerId() {
        return this.containerId;
    }

    @Override // com.honeyspace.sdk.transition.SearchableView
    public int getContainerItemId() {
        return this.containerItemId;
    }

    @Override // android.appwidget.AppWidgetHostView
    public View getDefaultView() {
        if (this.restored) {
            View viewInflate = this.layoutInflater.inflate(R.layout.restored_widget, (ViewGroup) this, false);
            gi.k.l(viewInflate, "{\n        layoutInflater…idget, this, false)\n    }");
            return viewInflate;
        }
        View defaultView = super.getDefaultView();
        gi.k.l(defaultView, "super.getDefaultView()");
        return defaultView;
    }

    @Override // android.view.ViewGroup
    public int getDescendantFocusability() {
        if (this.childrenFocused) {
            return AppTransitionParams.TransitionParams.FLAG_WIDGET_BACKGROUND;
        }
        return 393216;
    }

    @Override // com.honeyspace.ui.common.widget.WidgetDropAcceptable
    public int getDropTargetType() {
        return this.dropTargetType;
    }

    public final boolean getEnableExecutor() {
        return this.enableExecutor;
    }

    @Override // com.honeyspace.sdk.transition.AnimatableWidgetView
    public float getEnforcedCornerRadius() {
        return this.enforcedCornerRadius;
    }

    @Override // com.honeyspace.sdk.transition.SearchableView
    public int getItemId() {
        return this.itemId;
    }

    @Override // com.honeyspace.ui.common.widget.SpannableView
    public int getMaxSpanX() {
        AppWidgetProviderInfo appWidgetInfo = getAppWidgetInfo();
        HoneyAppWidgetProviderInfo honeyAppWidgetProviderInfo = appWidgetInfo instanceof HoneyAppWidgetProviderInfo ? (HoneyAppWidgetProviderInfo) appWidgetInfo : null;
        return honeyAppWidgetProviderInfo != null ? honeyAppWidgetProviderInfo.getMaxSpanX() : getDefaultSpanValue();
    }

    @Override // com.honeyspace.ui.common.widget.SpannableView
    public int getMaxSpanY() {
        AppWidgetProviderInfo appWidgetInfo = getAppWidgetInfo();
        HoneyAppWidgetProviderInfo honeyAppWidgetProviderInfo = appWidgetInfo instanceof HoneyAppWidgetProviderInfo ? (HoneyAppWidgetProviderInfo) appWidgetInfo : null;
        return honeyAppWidgetProviderInfo != null ? honeyAppWidgetProviderInfo.getMaxSpanY() : getDefaultSpanValue();
    }

    @Override // com.honeyspace.ui.common.widget.SpannableView
    public int getMinSpanX() {
        AppWidgetProviderInfo appWidgetInfo = getAppWidgetInfo();
        HoneyAppWidgetProviderInfo honeyAppWidgetProviderInfo = appWidgetInfo instanceof HoneyAppWidgetProviderInfo ? (HoneyAppWidgetProviderInfo) appWidgetInfo : null;
        return honeyAppWidgetProviderInfo != null ? honeyAppWidgetProviderInfo.getMinSpanX() : getDefaultSpanValue();
    }

    @Override // com.honeyspace.ui.common.widget.SpannableView
    public int getMinSpanY() {
        AppWidgetProviderInfo appWidgetInfo = getAppWidgetInfo();
        HoneyAppWidgetProviderInfo honeyAppWidgetProviderInfo = appWidgetInfo instanceof HoneyAppWidgetProviderInfo ? (HoneyAppWidgetProviderInfo) appWidgetInfo : null;
        return honeyAppWidgetProviderInfo != null ? honeyAppWidgetProviderInfo.getMinSpanY() : getDefaultSpanValue();
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchOperable
    public boolean getMoveToOther() {
        return this.moveToOther;
    }

    @Override // com.honeyspace.ui.common.drag.OutlineBitmapProvider
    public Bitmap getOutlineBitmap(int i6) {
        if (getMeasuredHeight() <= 0 || getMeasuredWidth() <= 0) {
            return null;
        }
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(getMeasuredWidth(), getMeasuredHeight(), Bitmap.Config.ARGB_8888);
        draw(new Canvas(bitmapCreateBitmap));
        DragOutlineGenerator dragOutlineGenerator = DragOutlineGenerator.INSTANCE;
        int dimensionPixelSize = getContext().getResources().getDimensionPixelSize(R.dimen.app_widget_drag_preview_radius);
        float f10 = getContext().getResources().getDisplayMetrics().density;
        gi.k.l(bitmapCreateBitmap, "bitmap");
        return dragOutlineGenerator.createWidgetDragOutline(i6, dimensionPixelSize, f10, bitmapCreateBitmap);
    }

    public final Path getOutlinePath() {
        if (!hasEnforcedCornerRadius()) {
            return null;
        }
        Outline outline = new Outline();
        getOutlineProvider().getOutline(this, outline);
        Rect rect = new Rect();
        outline.getRect(rect);
        Path path = new Path();
        path.addRoundRect(new RectF(rect), outline.getRadius(), outline.getRadius(), Path.Direction.CW);
        return path;
    }

    @Override // com.honeyspace.ui.common.drag.OutlineBitmapProvider
    public Bitmap getRequestedSizeOutlineBitmap(int i6, int i10, int i11) {
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(i6, i10, Bitmap.Config.ARGB_8888);
        draw(new Canvas(bitmapCreateBitmap));
        DragOutlineGenerator dragOutlineGenerator = DragOutlineGenerator.INSTANCE;
        int dimensionPixelSize = getContext().getResources().getDimensionPixelSize(R.dimen.app_widget_drag_preview_radius);
        float f10 = getContext().getResources().getDisplayMetrics().density;
        gi.k.l(bitmapCreateBitmap, "bitmap");
        return dragOutlineGenerator.createWidgetDragOutline(i11, dimensionPixelSize, f10, bitmapCreateBitmap);
    }

    public final ResizeResult getResizeResult() {
        return this.resizeResult;
    }

    @Override // com.honeyspace.sdk.transition.AnimatableWidgetView
    public float getScaleToResize() {
        ResizeResult resizeResult = this.resizeResult;
        if (resizeResult != null) {
            return resizeResult.getScaleToResize();
        }
        return 1.0f;
    }

    @Override // com.honeyspace.ui.common.widget.SpannableView
    public ArrayList<Integer> getSmartSuggestionWidgetIds() {
        ArrayList<Integer> arrayList = new ArrayList<>();
        if (isSmartSuggestion()) {
            arrayList.add(Integer.valueOf(getAppWidgetId()));
        }
        return arrayList;
    }

    @Override // android.view.View, com.honeyspace.ui.common.universalswitch.UniversalSwitchOperable, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchOperable
    public UniversalSwitchInfo getUniversalSwitchInfo() {
        return this.universalSwitchInfo;
    }

    @Override // com.honeyspace.ui.common.widget.WidgetDropAcceptable, com.honeyspace.ui.common.widget.SpannableView
    public View getView() {
        return this.view;
    }

    @Override // com.honeyspace.sdk.transition.AnimatableWidgetView
    public boolean hasEnforcedCornerRadius() {
        return getClipToOutline();
    }

    @Override // com.honeyspace.ui.common.widget.WidgetDropAcceptable
    public boolean isDropAcceptable() {
        return WidgetDropAcceptable.DefaultImpls.isDropAcceptable(this);
    }

    @Override // com.honeyspace.ui.common.widget.SpannableView
    public boolean isHorizontallyResizable(int i6) {
        AppWidgetProviderInfo appWidgetInfo = getAppWidgetInfo();
        HoneyAppWidgetProviderInfo honeyAppWidgetProviderInfo = appWidgetInfo instanceof HoneyAppWidgetProviderInfo ? (HoneyAppWidgetProviderInfo) appWidgetInfo : null;
        if (honeyAppWidgetProviderInfo != null) {
            return (((AppWidgetProviderInfo) honeyAppWidgetProviderInfo).resizeMode & 1) != 0 && honeyAppWidgetProviderInfo.getMinSpanX() < i6 && honeyAppWidgetProviderInfo.getMinSpanX() < honeyAppWidgetProviderInfo.getMaxSpanX();
        }
        LogTagBuildersKt.info(this, "appWidgetInfo for " + getAppWidgetId() + " is null");
        return false;
    }

    public final boolean isScrollable() {
        return this.isScrollable;
    }

    public final boolean isSmartSuggestion() {
        ComponentName componentName;
        AppWidgetProviderInfo appWidgetInfo = getAppWidgetInfo();
        return gi.k.d((appWidgetInfo == null || (componentName = appWidgetInfo.provider) == null) ? null : componentName.getClassName(), ComponentConstants.INSTANCE.getComponent(ComponentConstants.SMART_SUGGESTION_WIDGET_CLASS_NAME));
    }

    @Override // com.honeyspace.sdk.transition.AnimatableWidgetView
    public boolean isStackedWidget() {
        return this.isStackedWidget;
    }

    @Override // com.honeyspace.ui.common.widget.SpannableView
    public boolean isVerticallyResizable(int i6) {
        AppWidgetProviderInfo appWidgetInfo = getAppWidgetInfo();
        HoneyAppWidgetProviderInfo honeyAppWidgetProviderInfo = appWidgetInfo instanceof HoneyAppWidgetProviderInfo ? (HoneyAppWidgetProviderInfo) appWidgetInfo : null;
        if (honeyAppWidgetProviderInfo != null) {
            return (((AppWidgetProviderInfo) honeyAppWidgetProviderInfo).resizeMode & 2) != 0 && honeyAppWidgetProviderInfo.getMinSpanY() < i6 && honeyAppWidgetProviderInfo.getMinSpanY() < honeyAppWidgetProviderInfo.getMaxSpanY();
        }
        LogTagBuildersKt.info(this, "appWidgetInfo for " + getAppWidgetId() + " is null");
        return false;
    }

    public void makeLongPressHelper() {
        this.longPressHelper = new CheckLongPressHelper(this, this);
    }

    @Override // android.view.View
    public void onFocusChanged(boolean z2, int i6, Rect rect) {
        if (z2) {
            this.childrenFocused = false;
            dispatchChildFocus(false);
        }
        super.onFocusChanged(z2, i6, rect);
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        Bundle extras;
        if (accessibilityNodeInfo != null && (extras = accessibilityNodeInfo.getExtras()) != null) {
            extras.putString(UniversalSwitchEvent.KEY_TYPE, UniversalSwitchEvent.TYPE_WIDGET);
        }
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        ComponentName componentName;
        gi.k.m(motionEvent, "ev");
        if (gi.k.d(getCurrentHoneyState(this), HomeScreen.Select.INSTANCE) || gi.k.d(getCurrentHoneyState(this), HomeScreen.Drag.INSTANCE)) {
            return true;
        }
        if (motionEvent.getAction() == 0) {
            this.touchDownCoordinate.x = motionEvent.getRawX();
            this.touchDownCoordinate.y = motionEvent.getRawY();
            boolean z2 = !isScrollableSkipCondition() && checkScrollableRecursively(this);
            this.isScrollable = z2;
            this.isScrolling = z2;
            if (z2) {
                LogTagBuildersKt.info(this, "down action for scrollable widget, widgetId : " + getAppWidgetId());
            }
        }
        if (motionEvent.getAction() == 2 && this.isScrollable && this.isScrolling && isVerticalScroll(motionEvent.getRawY())) {
            LogTagBuildersKt.info(this, "widget scrolling vertically, widgetId : " + getAppWidgetId());
            ViewGroup viewGroupFindParentRecursively = findParentRecursively(this);
            if (viewGroupFindParentRecursively != null) {
                viewGroupFindParentRecursively.requestDisallowInterceptTouchEvent(true);
            }
            this.isScrolling = false;
        }
        if (motionEvent.getAction() == 1) {
            LogTagBuildersKt.info(this, "touch up, widgetId : " + getAppWidgetId());
            AppWidgetProviderInfo appWidgetInfo = getAppWidgetInfo();
            if (appWidgetInfo != null && (componentName = appWidgetInfo.provider) != null) {
                WidgetLoggingHelper widgetLoggingHelper = this.widgetLoggingHelper;
                String packageName = componentName.getPackageName();
                gi.k.l(packageName, "it.packageName");
                String className = componentName.getClassName();
                gi.k.l(className, "it.className");
                widgetLoggingHelper.performWidgetSALogging(packageName, className);
            }
        }
        CheckLongPressHelper checkLongPressHelper = this.longPressHelper;
        if (checkLongPressHelper != null) {
            checkLongPressHelper.onTouchEvent(motionEvent);
        }
        CheckLongPressHelper checkLongPressHelper2 = this.longPressHelper;
        if (checkLongPressHelper2 != null) {
            return checkLongPressHelper2.hasPerformedLongPress();
        }
        return false;
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i6, KeyEvent keyEvent) {
        gi.k.m(keyEvent, "event");
        if (this.childrenFocused || !(i6 == 66 || i6 == 23)) {
            return super.onKeyDown(i6, keyEvent);
        }
        keyEvent.startTracking();
        return true;
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i6, KeyEvent keyEvent) {
        gi.k.m(keyEvent, "event");
        if (keyEvent.isTracking() && !this.childrenFocused && (i6 == 66 || i6 == 23)) {
            this.childrenFocused = true;
            ArrayList<View> focusables = getFocusables(2);
            focusables.remove(this);
            int size = focusables.size();
            if (size != 0) {
                if (size != 1) {
                    focusables.get(0).requestFocus();
                    return true;
                }
                if (!shouldAllowDirectClick()) {
                    focusables.get(0).requestFocus();
                    return true;
                }
                focusables.get(0).performClick();
                this.childrenFocused = false;
                return true;
            }
            this.childrenFocused = false;
        }
        return super.onKeyUp(i6, keyEvent);
    }

    @Override // android.appwidget.AppWidgetHostView, android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        super.onLayout(z2, i6, i10, i11, i12);
        enforceRoundedCorners();
    }

    @Override // android.view.View.OnLongClickListener
    public boolean onLongClick(View view) {
        gi.k.m(view, "view");
        if (this.isScrollable) {
            requestDisallowInterceptTouchEvent(false);
        }
        view.performLongClick();
        return true;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        CheckLongPressHelper checkLongPressHelper;
        gi.k.m(motionEvent, "ev");
        if (!gi.k.d(getCurrentHoneyState(this), HomeScreen.Select.INSTANCE) && (checkLongPressHelper = this.longPressHelper) != null) {
            checkLongPressHelper.onTouchEvent(motionEvent);
        }
        return true;
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchOperable
    public n operateUniversalSwitchAction(Context context, View view, String str, Bundle bundle) {
        return UniversalSwitchOperable.DefaultImpls.operateUniversalSwitchAction(this, context, view, str, bundle);
    }

    @Override // android.view.View
    public boolean performAccessibilityAction(int i6, Bundle bundle) {
        String string;
        LogTagBuildersKt.info(this, "performAccessibilityAction " + (bundle != null ? bundle.getString(UniversalSwitchEvent.KEY_ACTION_MENU) : null));
        if (bundle != null && (string = bundle.getString(UniversalSwitchEvent.KEY_ACTION_MENU)) != null) {
            Context context = getContext();
            gi.k.l(context, "context");
            operateUniversalSwitchAction(context, this, string, bundle);
        }
        return super.performAccessibilityAction(i6, bundle);
    }

    @Override // android.appwidget.AppWidgetHostView
    public void prepareView(View view) {
        LogTagBuildersKt.info(this, "prepareView appWidgetId : " + getAppWidgetId());
        super.prepareView(view);
    }

    @Override // com.honeyspace.ui.common.widget.SpannableView
    public void reinflateChildrenWidgets() {
        SpannableView.DefaultImpls.reinflateChildrenWidgets(this);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void requestChildFocus(View view, View view2) {
        super.requestChildFocus(view, view2);
        dispatchChildFocus(this.childrenFocused && view2 != null);
        if (view2 != null) {
            view2.setFocusableInTouchMode(false);
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void requestDisallowInterceptTouchEvent(boolean z2) {
        if (!z2 || this.isScrollable) {
            super.requestDisallowInterceptTouchEvent(z2);
        } else {
            LogTagBuildersKt.info(this, "ignore requestDisallowInterceptTouchEvent for non scrollable widget");
        }
    }

    @Override // android.appwidget.AppWidgetHostView
    public void setAppWidget(int i6, AppWidgetProviderInfo appWidgetProviderInfo) {
        TraceUtils.INSTANCE.setTag(android.support.v4.media.e.l("setAppWidget ", i6), new AnonymousClass1(i6, appWidgetProviderInfo));
    }

    public final void setChildrenFocused(boolean z2) {
        this.childrenFocused = z2;
    }

    @Override // com.honeyspace.sdk.transition.SearchableView
    public void setContainerItemId(int i6) {
        this.containerItemId = i6;
    }

    public final void setEnableExecutor(boolean z2) {
        if (z2) {
            setExecutor(THREAD_POOL_EXECUTOR);
        } else {
            setExecutor(null);
        }
        this.enableExecutor = z2;
    }

    public void setEnforcedCornerRadius(float f10) {
        this.enforcedCornerRadius = f10;
    }

    @Override // com.honeyspace.sdk.transition.SearchableView
    public void setItemId(int i6) {
        this.itemId = i6;
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchOperable
    public void setMoveToOther(boolean z2) {
        this.moveToOther = z2;
    }

    @Override // android.view.View
    public void setOnLongClickListener(View.OnLongClickListener onLongClickListener) {
        CheckLongPressHelper checkLongPressHelper = this.longPressHelper;
        if (checkLongPressHelper != null) {
            checkLongPressHelper.setOnLongClickListener(onLongClickListener);
        }
        super.setOnLongClickListener(onLongClickListener);
    }

    public final void setResizeResult(ResizeResult resizeResult) {
        this.resizeResult = resizeResult;
    }

    public void setResizeScaleResult(ResizeResult resizeResult) {
        gi.k.m(resizeResult, "result");
        LogTagBuildersKt.info(this, "setResizeScaleResult() " + resizeResult + " (widget id = " + getAppWidgetId() + ")");
        this.resizeResult = resizeResult;
        setPivotX(0.0f);
        setPivotY(0.0f);
        ResizeResult resizeResult2 = this.resizeResult;
        setScaleX(resizeResult2 != null ? resizeResult2.getScaleToResize() : 1.0f);
        ResizeResult resizeResult3 = this.resizeResult;
        setScaleY(resizeResult3 != null ? resizeResult3.getScaleToResize() : 1.0f);
        requestLayout();
    }

    @Override // android.view.View
    public void setScaleX(float f10) {
        super.setScaleX(f10);
        requestLayout();
    }

    @Override // android.view.View
    public void setScaleY(float f10) {
        super.setScaleY(f10);
        requestLayout();
    }

    @Override // com.honeyspace.ui.common.universalswitch.UniversalSwitchOperable
    public void setUniversalSwitchInfo(UniversalSwitchInfo universalSwitchInfo) {
        this.universalSwitchInfo = universalSwitchInfo;
    }

    @Override // com.honeyspace.ui.common.widget.SpannableView
    public void setUpChildrenWidgetsForWallpaperPreview() {
        SpannableView.DefaultImpls.setUpChildrenWidgetsForWallpaperPreview(this);
    }

    public final void setUpForWallpaperPreview() {
        setBackground(new GradientDrawable());
        this.isForWallPaperPreview = true;
    }

    public final boolean shouldAllowDirectClick() {
        return false;
    }

    public final n showErrorView(int i6, AppWidgetProviderInfo appWidgetProviderInfo) {
        ComponentName componentName;
        if (appWidgetProviderInfo == null || (componentName = appWidgetProviderInfo.provider) == null) {
            return null;
        }
        LogTagBuildersKt.errorInfo(this, "show error view for " + componentName);
        setAppWidget(i6, appWidgetProviderInfo);
        updateAppWidget(new RemoteViews(componentName.getPackageName(), 0));
        return n.f17980a;
    }

    @Override // android.appwidget.AppWidgetHostView
    public void updateAppWidget(RemoteViews remoteViews) {
        LogTagBuildersKt.info(this, "updateAppWidget  appWidgetId : " + getAppWidgetId() + ", remoteViews : " + remoteViews);
        if (isDeferringUpdates()) {
            this.deferredRemoteViews = remoteViews;
            return;
        }
        this.deferredRemoteViews = null;
        if (this.restored) {
            WidgetSizeUtil.Companion companion = WidgetSizeUtil.Companion;
            Context context = getContext();
            gi.k.l(context, "context");
            Rect defaultWidgetPadding$default = WidgetSizeUtil.Companion.getDefaultWidgetPadding$default(companion, context, 0.0f, 2, null);
            setPadding(defaultWidgetPadding$default.left, defaultWidgetPadding$default.top, defaultWidgetPadding$default.right, defaultWidgetPadding$default.bottom);
        }
        super.updateAppWidget(remoteViews);
    }

    public final void updateCachedWidget(int i6) {
        FileUtils fileUtils = FileUtils.INSTANCE;
        Context context = getContext();
        gi.k.l(context, "context");
        File file = new File(fileUtils.getTargetDir(context, WidgetConstant.BOOT_CACHE_WIDGET_FOLDER_NAME), getCachedFileName(i6));
        if (file.exists()) {
            Bitmap bitmapFromFile = BitmapUtils.INSTANCE.getBitmapFromFile(file);
            ImageView imageView = new ImageView(getContext());
            imageView.setImageBitmap(bitmapFromFile);
            imageView.setTranslationZ(1.0f);
            addView(imageView, new FrameLayout.LayoutParams(-1, -1));
            LogTagBuildersKt.info(this, "add cachedImageView. " + i6);
            this.cachedImageView = imageView;
            fileUtils.deleteFile(file);
        }
    }

    @Override // com.honeyspace.ui.common.widget.SpannableView
    public void updateWidgetSize(int i6, int i10, g gVar) {
        gi.k.m(gVar, "resize");
        Integer numValueOf = Integer.valueOf(getAppWidgetId());
        Context context = getContext();
        gi.k.l(context, "context");
        gVar.invoke(numValueOf, context, Integer.valueOf(i6), Integer.valueOf(i10));
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public HoneyAppWidgetHostView(Context context, boolean z2) {
        this(context);
        gi.k.m(context, "context");
        this.restored = z2;
        this.resizeResult = new ResizeResult(getWidth(), getHeight(), 1.0f);
    }
}
