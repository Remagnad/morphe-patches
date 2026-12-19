package com.honeyspace.transition.delegate;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.Matrix;
import android.graphics.Point;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.IBinder;
import android.os.UserHandle;
import android.util.Size;
import android.view.Display;
import android.view.RemoteAnimationTarget;
import android.view.SurfaceControl;
import android.view.View;
import android.view.animation.Interpolator;
import android.view.animation.PathInterpolator;
import android.window.PictureInPictureSurfaceTransaction;
import bn.o;
import com.android.systemui.shared.launcher.TaskInfoCompat;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.performance.JankWrapper;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.transition.AnimatableIconView;
import com.honeyspace.sdk.transition.AnimatableWidgetView;
import com.honeyspace.sdk.transition.CloseTarget;
import com.honeyspace.sdk.transition.ContentsAnimation;
import com.honeyspace.sdk.transition.ShellTransition;
import com.honeyspace.transition.R;
import com.honeyspace.transition.anim.AnimationResult;
import com.honeyspace.transition.anim.BaseAppTransition;
import com.honeyspace.transition.anim.ContentsAnimator;
import com.honeyspace.transition.anim.RectFSpringAnim;
import com.honeyspace.transition.anim.WallpaperAnimator;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.transition.data.WidgetConfigInfoHolder;
import com.honeyspace.transition.floating.FloatingIconView;
import com.honeyspace.transition.floating.FloatingWidgetView;
import com.honeyspace.transition.remote.RemoteAnimationTargets;
import com.honeyspace.transition.utils.MultiValueUpdateListener;
import com.honeyspace.transition.utils.ObjectWrapper;
import com.honeyspace.transition.utils.RunnableList;
import com.honeyspace.transition.utils.SurfaceTransaction;
import com.honeyspace.transition.utils.SurfaceTransactionApplier;
import com.honeyspace.transition.utils.TransitionUtils;
import gi.k;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.b0;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.s;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import nm.j;
import nm.m;

/* JADX INFO: loaded from: classes.dex */
public final class AppCloseAnimationDelegate implements ShellAnimationDelegate, LogTag {
    static final /* synthetic */ o[] $$delegatedProperties;
    private static final long APP_GESTURE_CLOSE_HOME_ENTER_SCALE_DURATION_MS = 500;
    private static final int BOTTOM = 64;
    public static final Companion Companion;
    private static final float DEFAULT_TARGET_HIDE_PROGRESS = 0.85f;
    private static final String DELIMITER_USER_ID = ":";
    private static final int LEFT = 8;
    private static final int LEFT_BOTTOM = 72;
    private static final int LEFT_TOP = 24;
    private static final String PAIR_APPS_SPLIT = ";";
    private static final int PORT_TO_SEASCAPE = 1;
    private static final int RIGHT = 32;
    private static final int RIGHT_BOTTOM = 96;
    private static final int RIGHT_TOP = 48;
    private static final int TOP = 16;
    private static final PathInterpolator WALLPAPER_KEY_SCALE_INTERPOLATION;
    private static final long WALLPAPER_SCALE_DURATION_MS = 1200;
    private static final PathInterpolator WALLPAPER_SCALE_INTERPOLATION;
    private final Map contentsAnimator$delegate;
    private final Context context;
    private Runnable floatingWidgetViewFinishRunnable;
    private Intent intent;
    private View rootView;
    private final HoneyScreenManager screenMgr;
    private RectFSpringAnim springAnim;
    private final String tag;
    private View targetView;
    private final AppTransitionParams.TransitionParams transitionParams;
    private boolean useBitmapDrawable;
    private boolean useSpringAnim;
    private UserHandle user;
    private final Map wallpaperAnimator$delegate;
    private final WidgetConfigInfoHolder widgetConfigInfoHolder;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    static {
        s sVar = new s(AppCloseAnimationDelegate.class, "contentsAnimator", "getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;", 0);
        b0 b0Var = a0.f16605a;
        b0Var.getClass();
        s sVar2 = new s(AppCloseAnimationDelegate.class, "wallpaperAnimator", "getWallpaperAnimator()Lcom/honeyspace/transition/anim/WallpaperAnimator;", 0);
        b0Var.getClass();
        $$delegatedProperties = new o[]{sVar, sVar2};
        Companion = new Companion(null);
        WALLPAPER_SCALE_INTERPOLATION = new PathInterpolator(0.3f, 0.3f, 0.0f, 1.0f);
        WALLPAPER_KEY_SCALE_INTERPOLATION = new PathInterpolator(0.22f, 0.25f, 0.0f, 1.0f);
    }

    public AppCloseAnimationDelegate(Context context, HoneyScreenManager honeyScreenManager, AppTransitionParams.TransitionParams transitionParams, WidgetConfigInfoHolder widgetConfigInfoHolder, Map<String, ? extends BaseAppTransition> map) {
        k.m(context, "context");
        k.m(honeyScreenManager, "screenMgr");
        k.m(transitionParams, "transitionParams");
        k.m(widgetConfigInfoHolder, "widgetConfigInfoHolder");
        k.m(map, "transitions");
        this.context = context;
        this.screenMgr = honeyScreenManager;
        this.transitionParams = transitionParams;
        this.widgetConfigInfoHolder = widgetConfigInfoHolder;
        this.tag = "AppCloseAnimationDelegate";
        this.contentsAnimator$delegate = map;
        this.wallpaperAnimator$delegate = map;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0038  */
    private final ValueAnimator createClosingWindowAnimator(View view, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RectF rectF) {
        ValueAnimator fallbackClosingWindowAnimators$default;
        View view2 = this.targetView;
        if (view2 == null) {
            fallbackClosingWindowAnimators$default = getFallbackClosingWindowAnimators$default(this, view, remoteAnimationTargetArr, remoteAnimationTargetArr2, rectF, false, 16, null);
        } else {
            if (!this.transitionParams.getFloatingIconViewEnabled()) {
                fallbackClosingWindowAnimators$default = getFallbackClosingWindowAnimators(view, remoteAnimationTargetArr, remoteAnimationTargetArr2, rectF, true);
            } else if (view2 instanceof AnimatableIconView) {
                fallbackClosingWindowAnimators$default = createIconCloseMultiValueAnimation(view, remoteAnimationTargetArr, view2);
            } else {
                fallbackClosingWindowAnimators$default = view2 instanceof AnimatableWidgetView ? createWidgetCloseMultiValueAnimation(view, remoteAnimationTargetArr, view2) : getFallbackClosingWindowAnimators$default(this, view, remoteAnimationTargetArr, remoteAnimationTargetArr2, rectF, false, 16, null);
            }
            if (fallbackClosingWindowAnimators$default == null) {
                fallbackClosingWindowAnimators$default = getFallbackClosingWindowAnimators$default(this, view, remoteAnimationTargetArr, remoteAnimationTargetArr2, rectF, false, 16, null);
            }
        }
        fallbackClosingWindowAnimators$default.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.transition.delegate.AppCloseAnimationDelegate$createClosingWindowAnimator$2$1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animation");
                LogTagBuildersKt.info(this.this$0, "window animator end");
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                k.m(animator, "animation");
                LogTagBuildersKt.info(this.this$0, "window animator start");
            }
        });
        return fallbackClosingWindowAnimators$default;
    }

    public static /* synthetic */ ValueAnimator createClosingWindowAnimator$default(AppCloseAnimationDelegate appCloseAnimationDelegate, View view, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RectF rectF, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            remoteAnimationTargetArr2 = null;
        }
        return appCloseAnimationDelegate.createClosingWindowAnimator(view, remoteAnimationTargetArr, remoteAnimationTargetArr2, rectF);
    }

    private final RectFSpringAnim createClosingWindowSpringAnimator(View view, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RectF rectF, RectF rectF2, float f10, boolean z2) {
        return this.targetView instanceof AnimatableWidgetView ? createWidgetCloseAnimation(view, remoteAnimationTargetArr, rectF) : createIconCloseAnimations(view, remoteAnimationTargetArr, remoteAnimationTargetArr2, rectF, rectF2, f10, z2);
    }

    private final RectFSpringAnim createIconCloseAnimations(View view, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RectF rectF, RectF rectF2, float f10, boolean z2) {
        int rotation;
        RectF rectF3;
        Display display = view.getContext().getDisplay();
        if (display != null) {
            rotation = display.getRotation();
        } else {
            rotation = view.getContext().getResources().getConfiguration().orientation == 2 ? 1 : 0;
        }
        if (rectF == null) {
            TransitionUtils.Companion companion = TransitionUtils.Companion;
            rectF3 = new RectF(TransitionUtils.Companion.getWindowTargetBounds$default(companion, remoteAnimationTargetArr, companion.getRotationChange(remoteAnimationTargetArr, 1, rotation), rotation, false, 8, null));
        } else {
            rectF3 = rectF;
        }
        return createIconClosingWindowAnimators(view, remoteAnimationTargetArr, remoteAnimationTargetArr2, rectF3, rectF2 == null ? new RectF(new Rect(0, 0, view.getWidth(), view.getHeight())) : rectF2, f10, z2 || this.targetView == null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final ValueAnimator createIconCloseMultiValueAnimation(final View view, final RemoteAnimationTarget[] remoteAnimationTargetArr, View view2) {
        LogTagBuildersKt.info(this, "createIconCloseMultiValueAnimation");
        Display display = view2.getContext().getDisplay();
        int rotation = display != null ? display.getRotation() : 0;
        TransitionUtils.Companion companion = TransitionUtils.Companion;
        final int rotationChange = companion.getRotationChange(remoteAnimationTargetArr, 1, rotation);
        final RectF rectF = new RectF(TransitionUtils.Companion.getWindowTargetBounds$default(companion, remoteAnimationTargetArr, rotationChange, 0, false, 12, null));
        boolean zAreAllTargetsTranslucent$default = TransitionUtils.Companion.areAllTargetsTranslucent$default(companion, remoteAnimationTargetArr, 0, 2, null);
        final RectF rectF2 = new RectF();
        FloatingIconView.Companion companion2 = FloatingIconView.Companion;
        int iIconSize = ((AnimatableIconView) view2).iconSize();
        Intent intent = this.intent;
        if (intent == null) {
            k.Z("intent");
            throw null;
        }
        UserHandle userHandle = this.user;
        if (userHandle == null) {
            k.Z("user");
            throw null;
        }
        final FloatingIconView floatingIconView = companion2.getFloatingIconView(view2, null, iIconSize, view, intent, userHandle, !zAreAllTargetsTranslucent$default, rectF2, false, this.useBitmapDrawable);
        final RectF rectF3 = new RectF(rectF2);
        companion.transformMatrix(rectF, rotationChange).mapRect(rectF2);
        final SurfaceTransactionApplier surfaceTransactionApplier = new SurfaceTransactionApplier(view);
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(this.transitionParams.getAPP_CLOSE_APP_EXIT_SCALE_DURATION_MS());
        valueAnimatorOfFloat.setInterpolator(AppTransitionParams.TransitionParams.Companion.getLINEAR());
        valueAnimatorOfFloat.addListener(floatingIconView);
        final int i6 = rotation;
        valueAnimatorOfFloat.addUpdateListener(new MultiValueUpdateListener(rectF, view, rectF3, i6, floatingIconView, rectF2, remoteAnimationTargetArr, rotationChange, surfaceTransactionApplier) { // from class: com.honeyspace.transition.delegate.AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$listener$1
            final /* synthetic */ RemoteAnimationTarget[] $apps;
            final /* synthetic */ FloatingIconView $floatingView;
            final /* synthetic */ RectF $homeTargetRect;
            final /* synthetic */ int $launcherRotation;
            final /* synthetic */ int $rotationChange;
            final /* synthetic */ SurfaceTransactionApplier $surfaceApplier;
            final /* synthetic */ RectF $targetRect;
            final /* synthetic */ RectF $windowTargetBounds;
            private final Rect cropForFiv;
            private float cropRatioForFiv;
            private final MultiValueUpdateListener.FloatProp croppedSize;
            private final RectF currentWindowBounds;
            private float endCrop;
            private final float finalWindowRadius;
            private final RectF floatingIconBounds;
            private final Matrix iMatrix;
            private final MultiValueUpdateListener.FloatProp iconAlpha;
            private float iconHeightForFiv;
            private final MultiValueUpdateListener.FloatProp iconScaleForFiv;
            private float iconWidthForFiv;
            private final float initialWindowRadius;
            private final boolean isAdaptiveAnim;
            private final float maxScaleXForFiv;
            private final float maxScaleYForFiv;
            private final float maxValueForFiv;
            private float pivotXForFiv;
            private float pivotYForFiv;
            private final long scaleDuration;
            private float scaleForFiv;
            private final Interpolator scaleInterpolator;
            private final float smallestSize;
            private float startCrop;
            private final Matrix wMatrix;
            private final MultiValueUpdateListener.FloatProp windowAlpha;
            private int windowHeight;
            private final MultiValueUpdateListener.FloatProp windowRadius;
            private final MultiValueUpdateListener.FloatProp windowScale;
            private int windowWidth;

            {
                this.$windowTargetBounds = rectF;
                this.$homeTargetRect = rectF3;
                this.$launcherRotation = i6;
                this.$floatingView = floatingIconView;
                this.$targetRect = rectF2;
                this.$apps = remoteAnimationTargetArr;
                this.$rotationChange = rotationChange;
                this.$surfaceApplier = surfaceTransactionApplier;
                boolean appAdaptiveIconAnimEnabled = this.this$0.transitionParams.getAppAdaptiveIconAnimEnabled();
                this.isAdaptiveAnim = appAdaptiveIconAnimEnabled;
                float fMin = Float.min(rectF.height(), rectF.width());
                this.smallestSize = fMin;
                float startRadius = this.this$0.getStartRadius(view, fMin);
                this.initialWindowRadius = startRadius;
                float app_close_app_exit_radius_to = (this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_RADIUS_TO() * fMin) / this.this$0.transitionParams.getAPP_RADIUS_STANDARD_WIDTH();
                this.finalWindowRadius = app_close_app_exit_radius_to;
                this.cropForFiv = new Rect();
                float fWidth = fMin / rectF3.width();
                this.maxScaleXForFiv = fWidth;
                float fHeight = fMin / rectF3.height();
                this.maxScaleYForFiv = fHeight;
                float fMax = Float.max(fWidth, fHeight);
                this.maxValueForFiv = fMax;
                this.wMatrix = new Matrix();
                this.iMatrix = new Matrix();
                this.currentWindowBounds = new RectF();
                this.floatingIconBounds = new RectF();
                initCropVariables();
                setPivotXY();
                long app_close_app_exit_scale_for_adaptive_duration_ms = appAdaptiveIconAnimEnabled ? this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_SCALE_FOR_ADAPTIVE_DURATION_MS() : this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_SCALE_DURATION_MS();
                this.scaleDuration = app_close_app_exit_scale_for_adaptive_duration_ms;
                Interpolator app_close_app_exit_scale_for_adaptive_interpolator = appAdaptiveIconAnimEnabled ? this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_SCALE_FOR_ADAPTIVE_INTERPOLATOR() : this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_SCALE_INTERPOLATOR();
                this.scaleInterpolator = app_close_app_exit_scale_for_adaptive_interpolator;
                this.iconAlpha = new MultiValueUpdateListener.FloatProp(this, this.this$0.transitionParams.getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_FROM(), this.this$0.transitionParams.getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_TO(), this.this$0.transitionParams.getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_START_DELAY_MS(), this.this$0.transitionParams.getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_DURATION_MS(), this.this$0.transitionParams.getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_INTERPOLATOR());
                long j10 = app_close_app_exit_scale_for_adaptive_duration_ms;
                Interpolator interpolator = app_close_app_exit_scale_for_adaptive_interpolator;
                this.iconScaleForFiv = new MultiValueUpdateListener.FloatProp(this, fMax, 1.0f, 0L, j10, interpolator);
                this.windowScale = new MultiValueUpdateListener.FloatProp(this, this.this$0.transitionParams.getAPP_CLOSE_APP_WINDOW_EXIT_SCALE_FROM(), this.this$0.transitionParams.getAPP_CLOSE_APP_WINDOW_EXIT_SCALE_TO(), 0L, j10, interpolator);
                if (appAdaptiveIconAnimEnabled) {
                    this.croppedSize = new MultiValueUpdateListener.FloatProp(this, this.startCrop, this.endCrop, this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_START_DELAY_MS(), this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_DURATION_MS(), this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_INTERPOLATOR());
                    this.windowRadius = new MultiValueUpdateListener.FloatProp(this, startRadius, app_close_app_exit_radius_to, this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_START_DELAY_MS(), this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_DURATION_MS(), this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_INTERPOLATOR());
                    this.windowAlpha = new MultiValueUpdateListener.FloatProp(this, this.this$0.transitionParams.getAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_FROM(), this.this$0.transitionParams.getAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_TO(), this.this$0.transitionParams.getAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_START_DELAY_MS(), this.this$0.transitionParams.getAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_DURATION_MS(), this.this$0.transitionParams.getAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_INTERPOLATOR());
                } else {
                    this.croppedSize = new MultiValueUpdateListener.FloatProp(this, this.startCrop, this.endCrop, this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_CROP_START_DELAY_MS(), this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_CROP_DURATION_MS(), this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_CROP_INTERPOLATOR());
                    this.windowRadius = new MultiValueUpdateListener.FloatProp(this, startRadius, app_close_app_exit_radius_to, this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_RADIUS_START_DELAY_MS(), this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_RADIUS_DURATION_MS(), this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_RADIUS_INTERPOLATOR());
                    if (this.this$0.transitionParams.getFloatingIconViewEnabled()) {
                        this.windowAlpha = new MultiValueUpdateListener.FloatProp(this, this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_ALPHA_FROM(), this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_ALPHA_TO(), this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_ALPHA_START_DELAY_MS(), this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_ALPHA_DURATION_MS(), this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_ALPHA_INTERPOLATOR());
                    } else {
                        this.windowAlpha = new MultiValueUpdateListener.FloatProp(this, this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_ALPHA_FROM(), this.this$0.transitionParams.getAPP_CLOSE_APP_EXIT_ALPHA_TO(), this.this$0.transitionParams.getAPP_CLOSE_WITHOUT_ICON_ALPHA_START_DELAY(), this.this$0.transitionParams.getAPP_CLOSE_WITHOUT_ICON_ALPHA_DURATION_MS(), this.this$0.transitionParams.getAPP_CLOSE_WITHOUT_ICON_ALPHA_INTERPOLATOR());
                    }
                }
            }

            private final void initCropVariables() {
                if (this.$launcherRotation % 2 == 1) {
                    this.startCrop = this.$windowTargetBounds.width();
                    this.endCrop = this.$windowTargetBounds.height();
                    this.cropRatioForFiv = this.$homeTargetRect.centerX() / this.$windowTargetBounds.width();
                } else {
                    this.startCrop = this.$windowTargetBounds.height();
                    this.endCrop = this.$windowTargetBounds.width();
                    this.cropRatioForFiv = this.$homeTargetRect.centerY() / this.$windowTargetBounds.height();
                }
            }

            private final void setCropForTarget() {
                int iHeight;
                int iWidth = 0;
                if (this.$launcherRotation % 2 == 1) {
                    iWidth = (int) ((this.$windowTargetBounds.width() - this.windowWidth) * this.cropRatioForFiv);
                    iHeight = 0;
                } else {
                    iHeight = (int) ((this.$windowTargetBounds.height() - this.windowHeight) * this.cropRatioForFiv);
                }
                if (this.$rotationChange % 2 == 1) {
                    this.cropForFiv.set(iHeight, iWidth, this.windowHeight + iHeight, this.windowWidth + iWidth);
                } else {
                    this.cropForFiv.set(iWidth, iHeight, this.windowWidth + iWidth, this.windowHeight + iHeight);
                }
            }

            private final void setIconWidthAndHeight() {
                this.iconWidthForFiv = this.iconScaleForFiv.getValue() * this.$homeTargetRect.width();
                this.iconHeightForFiv = this.iconScaleForFiv.getValue() * this.$homeTargetRect.height();
            }

            private final void setPivotXY() {
                float fWidth = this.$homeTargetRect.width() / this.smallestSize;
                float fWidth2 = (this.$windowTargetBounds.width() - this.endCrop) * this.cropRatioForFiv * fWidth;
                float fHeight = (this.$windowTargetBounds.height() - this.endCrop) * this.cropRatioForFiv * fWidth;
                RectF rectF4 = this.$homeTargetRect;
                float f10 = rectF4.left - fWidth2;
                float f11 = 1 - fWidth;
                this.pivotXForFiv = f10 / f11;
                this.pivotYForFiv = (rectF4.top - fHeight) / f11;
            }

            private final void setScaleForAppWindow() {
                this.scaleForFiv = Float.min(1.0f, Float.max(this.iconWidthForFiv / this.windowWidth, this.iconHeightForFiv / this.windowHeight));
            }

            private final void setViewWidthAndHeight() {
                setIconWidthAndHeight();
                setWindowWidthAndHeight();
            }

            private final void setWindowWidthAndHeight() {
                if (this.$launcherRotation % 2 == 1) {
                    this.windowWidth = (int) this.croppedSize.getValue();
                    this.windowHeight = (int) this.$windowTargetBounds.height();
                } else {
                    this.windowWidth = (int) this.$windowTargetBounds.width();
                    this.windowHeight = (int) this.croppedSize.getValue();
                }
            }

            private final RectF updateFloatingIconBounds() {
                RectF rectF4 = new RectF();
                if (this.$rotationChange % 2 == 1) {
                    RectF rectF5 = this.floatingIconBounds;
                    float f10 = rectF5.left;
                    Rect rect = this.cropForFiv;
                    float f11 = rect.top;
                    float f12 = this.scaleForFiv;
                    float f13 = (f11 * f12) + f10;
                    rectF4.left = f13;
                    rectF4.right = (this.windowHeight * f12) + f13;
                    float f14 = (rect.left * f12) + rectF5.top;
                    rectF4.top = f14;
                    rectF4.bottom = (this.windowWidth * f12) + f14;
                } else {
                    RectF rectF6 = this.floatingIconBounds;
                    float f15 = rectF6.left;
                    Rect rect2 = this.cropForFiv;
                    float f16 = rect2.left;
                    float f17 = this.scaleForFiv;
                    float f18 = (f16 * f17) + f15;
                    rectF4.left = f18;
                    rectF4.right = (this.windowWidth * f17) + f18;
                    float f19 = (rect2.top * f17) + rectF6.top;
                    rectF4.top = f19;
                    rectF4.bottom = (this.windowHeight * f17) + f19;
                }
                return rectF4;
            }

            public final MultiValueUpdateListener.FloatProp getCroppedSize() {
                return this.croppedSize;
            }

            public final RectF getCurrentWindowBounds() {
                return this.currentWindowBounds;
            }

            public final float getFinalWindowRadius() {
                return this.finalWindowRadius;
            }

            public final RectF getFloatingIconBounds() {
                return this.floatingIconBounds;
            }

            public final Matrix getIMatrix() {
                return this.iMatrix;
            }

            public final MultiValueUpdateListener.FloatProp getIconAlpha() {
                return this.iconAlpha;
            }

            public final MultiValueUpdateListener.FloatProp getIconScaleForFiv() {
                return this.iconScaleForFiv;
            }

            public final float getInitialWindowRadius() {
                return this.initialWindowRadius;
            }

            public final float getMaxScaleXForFiv() {
                return this.maxScaleXForFiv;
            }

            public final float getMaxScaleYForFiv() {
                return this.maxScaleYForFiv;
            }

            public final float getMaxValueForFiv() {
                return this.maxValueForFiv;
            }

            public final long getScaleDuration() {
                return this.scaleDuration;
            }

            public final Interpolator getScaleInterpolator() {
                return this.scaleInterpolator;
            }

            public final float getSmallestSize() {
                return this.smallestSize;
            }

            public final Matrix getWMatrix() {
                return this.wMatrix;
            }

            public final MultiValueUpdateListener.FloatProp getWindowAlpha() {
                return this.windowAlpha;
            }

            public final MultiValueUpdateListener.FloatProp getWindowRadius() {
                return this.windowRadius;
            }

            public final MultiValueUpdateListener.FloatProp getWindowScale() {
                return this.windowScale;
            }

            @Override // com.honeyspace.transition.utils.MultiValueUpdateListener
            public void onUpdate(float f10, boolean z2) {
                float fHeight;
                float fWidth;
                RectF value = this.$floatingView.getFinalPosition().getValue();
                if (!value.isEmpty() && !value.equals(this.$targetRect)) {
                    LogTagBuildersKt.info(this.this$0, "set new homeTargetRect " + this.$homeTargetRect + " " + value);
                    this.$homeTargetRect.set(value);
                    setPivotXY();
                }
                setViewWidthAndHeight();
                setCropForTarget();
                setScaleForAppWindow();
                SurfaceTransaction surfaceTransaction = new SurfaceTransaction();
                RemoteAnimationTarget[] remoteAnimationTargetArr2 = this.$apps;
                k.j(remoteAnimationTargetArr2);
                int length = remoteAnimationTargetArr2.length - 1;
                if (length >= 0) {
                    while (true) {
                        int i10 = length - 1;
                        RemoteAnimationTarget remoteAnimationTarget = this.$apps[length];
                        SurfaceControl surfaceControl = remoteAnimationTarget.leash;
                        k.l(surfaceControl, "target.leash");
                        SurfaceTransaction.SurfaceProperties surfacePropertiesForSurface = surfaceTransaction.forSurface(surfaceControl);
                        if (remoteAnimationTarget.mode == 1) {
                            if (this.this$0.transitionParams.getFloatingIconViewEnabled()) {
                                TransitionUtils.Companion.transformMatrix(this.$windowTargetBounds, this.$rotationChange).mapRect(this.currentWindowBounds, this.floatingIconBounds);
                                Matrix matrix = this.wMatrix;
                                int i11 = this.$rotationChange;
                                RectF rectF4 = this.$windowTargetBounds;
                                if (i11 % 2 == 0) {
                                    fHeight = rectF4.width();
                                    fWidth = rectF4.height();
                                } else {
                                    fHeight = rectF4.height();
                                    fWidth = rectF4.width();
                                }
                                matrix.setRectToRect(new RectF(0.0f, 0.0f, fHeight, fWidth), this.currentWindowBounds, Matrix.ScaleToFit.FILL);
                                Matrix matrix2 = this.iMatrix;
                                float f11 = this.scaleForFiv;
                                matrix2.setScale(f11, f11, this.pivotXForFiv, this.pivotYForFiv);
                                this.iMatrix.mapRect(this.floatingIconBounds, this.$windowTargetBounds);
                                this.$floatingView.update(this.isAdaptiveAnim ? 1.0f : this.iconAlpha.getValue(), updateFloatingIconBounds(), f10, 0.6f, this.windowRadius.getValue() * this.scaleForFiv, false);
                            } else {
                                this.wMatrix.setScale(this.windowScale.getValue(), this.windowScale.getValue(), this.pivotXForFiv, this.pivotYForFiv);
                            }
                            float value2 = this.windowAlpha.getValue();
                            surfacePropertiesForSurface.setMatrix(this.wMatrix).setWindowCrop(this.cropForFiv).setAlpha(value2).setCornerRadius(this.this$0.transitionParams.getFloatingIconViewEnabled() ? this.windowRadius.getValue() : this.initialWindowRadius);
                            LogTagBuildersKt.info(this.this$0, "window alpha : " + value2 + ", current rect : " + this.floatingIconBounds);
                        } else if (remoteAnimationTarget.mode == 0) {
                            surfacePropertiesForSurface.setMatrix(new Matrix()).setAlpha(1.0f);
                        }
                        if (i10 < 0) {
                            break;
                        } else {
                            length = i10;
                        }
                    }
                }
                this.$surfaceApplier.scheduleApply(surfaceTransaction);
            }
        });
        valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.transition.delegate.AppCloseAnimationDelegate$createIconCloseMultiValueAnimation$1$1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animation");
                LogTagBuildersKt.info(this.this$0, "[AppClose] END");
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                k.m(animator, "animation");
                LogTagBuildersKt.info(this.this$0, "[AppClose] START");
            }
        });
        return valueAnimatorOfFloat;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    private final RectFSpringAnim createIconClosingWindowAnimators(View view, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RectF rectF, RectF rectF2, float f10, boolean z2) {
        View view2;
        FloatingIconView fakeFloatingView;
        RemoteAnimationTarget remoteAnimationTarget;
        final RectF rectF3 = new RectF();
        View view3 = this.targetView;
        if (view3 != 0) {
            FloatingIconView.Companion companion = FloatingIconView.Companion;
            k.k(view3, "null cannot be cast to non-null type com.honeyspace.sdk.transition.AnimatableIconView");
            int iIconSize = ((AnimatableIconView) view3).iconSize();
            Intent intent = this.intent;
            if (intent == null) {
                k.Z("intent");
                throw null;
            }
            UserHandle userHandle = this.user;
            if (userHandle == null) {
                k.Z("user");
                throw null;
            }
            fakeFloatingView = companion.getFloatingIconView(view3, null, iIconSize, view, intent, userHandle, true, rectF3, false, this.useBitmapDrawable);
            view2 = view;
        } else {
            view2 = view;
            fakeFloatingView = FloatingIconView.Companion.getFakeFloatingView(view2, rectF3);
        }
        final FloatingIconView floatingIconView = fakeFloatingView;
        float f11 = floatingIconView.isSuspended() ? 0.0f : 1.0f;
        View view4 = this.targetView;
        if (view4 == null) {
            view4 = view2;
        }
        mm.f fVarCreateMatrix = createMatrix(remoteAnimationTargetArr, view4);
        final Matrix matrix = (Matrix) fVarCreateMatrix.a();
        Matrix matrix2 = (Matrix) fVarCreateMatrix.b();
        matrix.mapRect(rectF3);
        if (remoteAnimationTargetArr != null && (remoteAnimationTarget = (RemoteAnimationTarget) j.g1(remoteAnimationTargetArr)) != null) {
            Rect rect = remoteAnimationTarget.localBounds;
            k.l(rect, "it.localBounds");
            if ((k.d(new RectF(rect), rectF) || z2 ? remoteAnimationTarget : null) != null) {
                TopTasksDrawManager.Companion.reset(rectF);
            }
        }
        final RectFSpringAnim rectFSpringAnim = new RectFSpringAnim(new RectFSpringAnim.DefaultSpringConfig(this.context, rectF, rectF3, view.getHeight()));
        rectFSpringAnim.addAnimatorListener(floatingIconView);
        rectFSpringAnim.addAnimatorListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.transition.delegate.AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                k.m(animator, "animation");
                if (this.this$0.targetView == null) {
                    return;
                }
                BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(floatingIconView), null, null, new AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$1$onAnimationStart$1(floatingIconView, matrix, rectF3, this.this$0, rectFSpringAnim, null), 3, null);
            }
        });
        rectFSpringAnim.addOnUpdateListener(new AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1(this, view, remoteAnimationTargetArr, remoteAnimationTargetArr2, rectF3, rectF2, f10, z2, matrix2, floatingIconView, f11));
        return rectFSpringAnim;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final mm.f createMatrix(RemoteAnimationTarget[] remoteAnimationTargetArr, View view) {
        TransitionUtils.Companion companion = TransitionUtils.Companion;
        int rotationChange = companion.getRotationChange(remoteAnimationTargetArr, 1, rotation(view));
        Matrix matrixTransformMatrix = companion.transformMatrix(new RectF(TransitionUtils.Companion.getWindowTargetBounds$default(companion, remoteAnimationTargetArr, rotationChange, 0, false, 12, null)), rotationChange);
        Matrix matrix = new Matrix();
        matrixTransformMatrix.invert(matrix);
        return new mm.f(matrixTransformMatrix, matrix);
    }

    private final RectFSpringAnim createWidgetCloseAnimation(View view, RemoteAnimationTarget[] remoteAnimationTargetArr, RectF rectF) {
        this.screenMgr.clearAppTransition();
        if (rectF == null) {
            rectF = new RectF(TransitionUtils.Companion.getWindowTargetBounds$default(TransitionUtils.Companion, remoteAnimationTargetArr, 0, 0, false, 12, null));
        }
        return createWidgetClosingWindowAnimators(view, remoteAnimationTargetArr, rectF, QuickStepContract.getWindowCornerRadius(this.context));
    }

    private final ValueAnimator createWidgetCloseMultiValueAnimation(View view, final RemoteAnimationTarget[] remoteAnimationTargetArr, View view2) {
        RemoteAnimationTarget remoteAnimationTarget;
        LogTagBuildersKt.info(this, "createWidgetCloseMultiValueAnimation");
        this.screenMgr.clearAppTransition();
        Display display = view2.getContext().getDisplay();
        boolean z2 = false;
        int rotation = display != null ? display.getRotation() : 0;
        TransitionUtils.Companion companion = TransitionUtils.Companion;
        final int rotationChange = companion.getRotationChange(remoteAnimationTargetArr, 1, rotation);
        final RectF rectF = new RectF(TransitionUtils.Companion.getWindowTargetBounds$default(companion, remoteAnimationTargetArr, rotationChange, 0, false, 12, null));
        final float widgetStartRadius = getWidgetStartRadius(view2);
        RemoteAnimationTarget remoteAnimationTarget2 = null;
        if (remoteAnimationTargetArr != null) {
            int length = remoteAnimationTargetArr.length;
            int i6 = 0;
            while (true) {
                if (i6 >= length) {
                    remoteAnimationTarget = null;
                    break;
                }
                remoteAnimationTarget = remoteAnimationTargetArr[i6];
                if (remoteAnimationTarget.mode == 1) {
                    break;
                }
                i6++;
            }
            if (remoteAnimationTarget != null) {
                z2 = remoteAnimationTarget.isTranslucent;
                remoteAnimationTarget2 = remoteAnimationTarget;
            }
        }
        boolean z3 = z2;
        final RectF rectF2 = new RectF();
        FloatingWidgetView.Companion companion2 = FloatingWidgetView.Companion;
        final FloatingWidgetView floatingWidgetView = companion2.getFloatingWidgetView(view2, rectF2, view, new Size((int) rectF.width(), (int) rectF.height()), widgetStartRadius, z3, companion2.getDefaultBackgroundColor(view2.getContext(), remoteAnimationTarget2));
        this.floatingWidgetViewFinishRunnable = new androidx.activity.b(24, floatingWidgetView);
        final RectF rectF3 = new RectF(rectF2);
        TransitionUtils.Companion.transformMatrix(rectF, rotationChange).mapRect(rectF2);
        final float initialCornerRadius = floatingWidgetView.getInitialCornerRadius();
        final SurfaceTransactionApplier surfaceTransactionApplier = new SurfaceTransactionApplier(view);
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(this.transitionParams.getWIDGET_CLOSE_WIDGET_ANIM_DURATION_MS());
        valueAnimatorOfFloat.setInterpolator(AppTransitionParams.TransitionParams.Companion.getLINEAR());
        valueAnimatorOfFloat.addListener(floatingWidgetView);
        valueAnimatorOfFloat.addUpdateListener(new MultiValueUpdateListener(rectF3, this, widgetStartRadius, initialCornerRadius, rectF, floatingWidgetView, rectF2, remoteAnimationTargetArr, rotationChange, surfaceTransactionApplier) { // from class: com.honeyspace.transition.delegate.AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$listener$1
            final /* synthetic */ RemoteAnimationTarget[] $apps;
            final /* synthetic */ FloatingWidgetView $floatingView;
            final /* synthetic */ RectF $homeTargetRect;
            final /* synthetic */ int $rotationChange;
            final /* synthetic */ SurfaceTransactionApplier $surfaceApplier;
            final /* synthetic */ RectF $targetRect;
            final /* synthetic */ RectF $windowTargetBounds;
            private float appWindowScaleWithWidget;
            private MultiValueUpdateListener.FloatProp backgroundAlphaWithWidget;
            private Rect cropWithWidget;
            private float diffX;
            private float diffY;
            private MultiValueUpdateListener.FloatProp dxWithWidget;
            private MultiValueUpdateListener.FloatProp dyWithWidget;
            private final RectF floatingViewBounds;
            private MultiValueUpdateListener.FloatProp heightWithWidget;
            final /* synthetic */ AppCloseAnimationDelegate this$0;
            private MultiValueUpdateListener.FloatProp widgetAlphaWithWidget;
            private MultiValueUpdateListener.FloatProp widthWithWidget;
            private MultiValueUpdateListener.FloatProp windowAlphaWithWidget;
            private MultiValueUpdateListener.FloatProp windowRadiusWithWidget;
            private final Matrix wMatrix = new Matrix();
            private final Matrix vMatrix = new Matrix();
            private final RectF currentWindowBounds = new RectF();
            private final RectF refWindowBounds = new RectF();

            {
                this.$homeTargetRect = rectF3;
                this.this$0 = this;
                this.$windowTargetBounds = rectF;
                this.$floatingView = floatingWidgetView;
                this.$targetRect = rectF2;
                this.$apps = remoteAnimationTargetArr;
                this.$rotationChange = rotationChange;
                this.$surfaceApplier = surfaceTransactionApplier;
                RectF rectF4 = new RectF(rectF3);
                this.floatingViewBounds = rectF4;
                this.appWindowScaleWithWidget = 1.0f;
                this.cropWithWidget = new Rect();
                this.widgetAlphaWithWidget = new MultiValueUpdateListener.FloatProp(this, this.transitionParams.getWIDGET_CLOSE_WIDGET_ALPHA_FROM_KEY(), this.transitionParams.getWIDGET_CLOSE_WIDGET_ALPHA_TO_KEY(), this.transitionParams.getWIDGET_CLOSE_WIDGET_ALPHA_DELAY_KEY(), this.transitionParams.getWIDGET_CLOSE_WIDGET_ALPHA_DURATION_MS_KEY(), this.transitionParams.getWIDGET_CLOSE_WIDGET_ALPHA_INTERPOLATOR_KEY());
                this.backgroundAlphaWithWidget = new MultiValueUpdateListener.FloatProp(this, this.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_FROM_KEY(), this.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_TO_KEY(), this.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_DELAY_KEY(), this.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_DURATION_MS_KEY(), this.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR_KEY());
                this.windowAlphaWithWidget = new MultiValueUpdateListener.FloatProp(this, this.transitionParams.getWIDGET_CLOSE_WINDOW_ALPHA_FROM_KEY(), this.transitionParams.getWIDGET_CLOSE_WINDOW_ALPHA_TO_KEY(), this.transitionParams.getWIDGET_CLOSE_WINDOW_ALPHA_DELAY_KEY(), this.transitionParams.getWIDGET_CLOSE_WINDOW_ALPHA_DURATION_MS_KEY(), this.transitionParams.getWIDGET_CLOSE_WINDOW_ALPHA_INTERPOLATOR_KEY());
                this.windowRadiusWithWidget = new MultiValueUpdateListener.FloatProp(this, widgetStartRadius, initialCornerRadius, 0L, 375L, AppTransitionParams.TransitionParams.Companion.getLINEAR());
                this.dxWithWidget = new MultiValueUpdateListener.FloatProp(this, rectF.centerX(), rectF4.centerX(), this.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_DX_DELAY_KEY(), this.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_DX_DURATION_MS_KEY(), this.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_DX_INTERPOLATOR_KEY());
                this.dyWithWidget = new MultiValueUpdateListener.FloatProp(this, rectF.centerY(), rectF4.centerY(), this.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_DY_DELAY_KEY(), this.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_DY_DURATION_MS_KEY(), this.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_DY_INTERPOLATOR_KEY());
                this.widthWithWidget = new MultiValueUpdateListener.FloatProp(this, rectF.width(), rectF4.width(), this.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_DELAY_KEY(), this.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_DURATION_MS_KEY(), this.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_INTERPOLATOR_KEY());
                this.heightWithWidget = new MultiValueUpdateListener.FloatProp(this, rectF.height(), rectF4.height(), this.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_DELAY_KEY(), this.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_DURATION_MS_KEY(), this.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_INTERPOLATOR_KEY());
            }

            private final void setWidgetBounds(float f10, float f11) {
                this.floatingViewBounds.set((this.dxWithWidget.getValue() - (this.widthWithWidget.getValue() / 2.0f)) + f10, (this.dyWithWidget.getValue() - (this.heightWithWidget.getValue() / 2.0f)) + f11, (this.widthWithWidget.getValue() / 2.0f) + this.dxWithWidget.getValue() + f10, (this.heightWithWidget.getValue() / 2.0f) + this.dyWithWidget.getValue() + f11);
                this.appWindowScaleWithWidget = this.floatingViewBounds.width() / this.$windowTargetBounds.width();
                int iRint = (int) Math.rint(this.$windowTargetBounds.width());
                int iRint2 = (int) Math.rint(this.floatingViewBounds.height() / this.appWindowScaleWithWidget);
                int i10 = this.$rotationChange;
                if (i10 % 2 != 1) {
                    this.cropWithWidget.set(0, 0, iRint, iRint2);
                } else {
                    int iRint3 = i10 == 1 ? 0 : (int) Math.rint(this.$windowTargetBounds.height() - iRint2);
                    this.cropWithWidget.set(iRint3, 0, iRint2 + iRint3, iRint);
                }
            }

            public final MultiValueUpdateListener.FloatProp getBackgroundAlphaWithWidget() {
                return this.backgroundAlphaWithWidget;
            }

            public final RectF getCurrentWindowBounds() {
                return this.currentWindowBounds;
            }

            public final float getDiffX() {
                return this.diffX;
            }

            public final float getDiffY() {
                return this.diffY;
            }

            public final RectF getFloatingViewBounds() {
                return this.floatingViewBounds;
            }

            public final RectF getRefWindowBounds() {
                return this.refWindowBounds;
            }

            public final Matrix getVMatrix() {
                return this.vMatrix;
            }

            public final Matrix getWMatrix() {
                return this.wMatrix;
            }

            public final MultiValueUpdateListener.FloatProp getWidgetAlphaWithWidget() {
                return this.widgetAlphaWithWidget;
            }

            public final MultiValueUpdateListener.FloatProp getWindowAlphaWithWidget() {
                return this.windowAlphaWithWidget;
            }

            @Override // com.honeyspace.transition.utils.MultiValueUpdateListener
            public void onUpdate(float f10, boolean z9) {
                float fHeight;
                float fWidth;
                RectF value = this.$floatingView.getFinalPosition().getValue();
                if (!value.isEmpty() && !value.equals(this.$targetRect)) {
                    LogTagBuildersKt.info(this.this$0, "set new homeTargetRect " + this.$homeTargetRect + " " + value);
                    float f11 = value.left;
                    RectF rectF4 = this.$homeTargetRect;
                    this.diffX = f11 - rectF4.left;
                    this.diffY = value.top - rectF4.top;
                }
                setWidgetBounds(this.diffX, this.diffY);
                SurfaceTransaction surfaceTransaction = new SurfaceTransaction();
                RemoteAnimationTarget[] remoteAnimationTargetArr2 = this.$apps;
                k.j(remoteAnimationTargetArr2);
                int length2 = remoteAnimationTargetArr2.length - 1;
                if (length2 >= 0) {
                    while (true) {
                        int i10 = length2 - 1;
                        RemoteAnimationTarget remoteAnimationTarget3 = this.$apps[length2];
                        SurfaceControl surfaceControl = remoteAnimationTarget3.leash;
                        k.l(surfaceControl, "target.leash");
                        SurfaceTransaction.SurfaceProperties surfacePropertiesForSurface = surfaceTransaction.forSurface(surfaceControl);
                        if (remoteAnimationTarget3.mode == 1) {
                            TransitionUtils.Companion.transformMatrix(this.$windowTargetBounds, this.$rotationChange).mapRect(this.currentWindowBounds, this.refWindowBounds);
                            Matrix matrix = this.wMatrix;
                            int i11 = this.$rotationChange;
                            RectF rectF5 = this.$windowTargetBounds;
                            if (i11 % 2 == 0) {
                                fHeight = rectF5.width();
                                fWidth = rectF5.height();
                            } else {
                                fHeight = rectF5.height();
                                fWidth = rectF5.width();
                            }
                            matrix.setRectToRect(new RectF(0.0f, 0.0f, fHeight, fWidth), this.currentWindowBounds, Matrix.ScaleToFit.FILL);
                            Matrix matrix2 = this.vMatrix;
                            RectF rectF6 = this.floatingViewBounds;
                            matrix2.setTranslate(rectF6.left, rectF6.top);
                            float f12 = this.appWindowScaleWithWidget;
                            RectF rectF7 = this.floatingViewBounds;
                            matrix2.postScale(f12, f12, rectF7.left, rectF7.top);
                            this.vMatrix.mapRect(this.refWindowBounds, this.$windowTargetBounds);
                            this.$floatingView.update(this.floatingViewBounds, 1.0f, this.widgetAlphaWithWidget.getValue(), this.backgroundAlphaWithWidget.getValue(), 1 - f10);
                            float value2 = this.windowAlphaWithWidget.getValue();
                            surfacePropertiesForSurface.setMatrix(this.wMatrix).setWindowCrop(this.cropWithWidget).setAlpha(value2).setCornerRadius(this.windowRadiusWithWidget.getValue() / this.appWindowScaleWithWidget);
                            LogTagBuildersKt.info(this.this$0, "window alpha : " + value2 + ", current rect : " + this.floatingViewBounds);
                        } else if (remoteAnimationTarget3.mode == 0) {
                            surfacePropertiesForSurface.setMatrix(new Matrix()).setAlpha(1.0f);
                        }
                        if (i10 < 0) {
                            break;
                        } else {
                            length2 = i10;
                        }
                    }
                }
                this.$surfaceApplier.scheduleApply(surfaceTransaction);
            }

            public final void setBackgroundAlphaWithWidget(MultiValueUpdateListener.FloatProp floatProp) {
                k.m(floatProp, "<set-?>");
                this.backgroundAlphaWithWidget = floatProp;
            }

            public final void setDiffX(float f10) {
                this.diffX = f10;
            }

            public final void setDiffY(float f10) {
                this.diffY = f10;
            }

            public final void setWidgetAlphaWithWidget(MultiValueUpdateListener.FloatProp floatProp) {
                k.m(floatProp, "<set-?>");
                this.widgetAlphaWithWidget = floatProp;
            }

            public final void setWindowAlphaWithWidget(MultiValueUpdateListener.FloatProp floatProp) {
                k.m(floatProp, "<set-?>");
                this.windowAlphaWithWidget = floatProp;
            }
        });
        valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.transition.delegate.AppCloseAnimationDelegate$createWidgetCloseMultiValueAnimation$2$1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animation");
                LogTagBuildersKt.info(this.this$0, "[WidgetClose] END");
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                k.m(animator, "animation");
                LogTagBuildersKt.info(this.this$0, "[WidgetClose] START");
            }
        });
        return valueAnimatorOfFloat;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createWidgetCloseMultiValueAnimation$lambda$30(FloatingWidgetView floatingWidgetView) {
        k.m(floatingWidgetView, "$floatingView");
        floatingWidgetView.fastFinish();
    }

    /* JADX WARN: Code duplicated, block: B:16:0x003b  */
    private final RectFSpringAnim createWidgetClosingWindowAnimators(View view, RemoteAnimationTarget[] remoteAnimationTargetArr, RectF rectF, float f10) {
        RemoteAnimationTarget remoteAnimationTarget;
        RemoteAnimationTarget remoteAnimationTarget2;
        final RectF rectF2 = new RectF();
        RectF rectF3 = new RectF(TransitionUtils.Companion.getWindowTargetBounds$default(TransitionUtils.Companion, remoteAnimationTargetArr, 0, 0, false, 12, null));
        boolean z2 = false;
        if (remoteAnimationTargetArr != null) {
            int length = remoteAnimationTargetArr.length;
            int i6 = 0;
            while (true) {
                if (i6 >= length) {
                    remoteAnimationTarget = null;
                    break;
                }
                remoteAnimationTarget = remoteAnimationTargetArr[i6];
                if (remoteAnimationTarget.mode == 1) {
                    break;
                }
                i6++;
            }
            if (remoteAnimationTarget != null) {
                z2 = remoteAnimationTarget.isTranslucent;
            } else {
                remoteAnimationTarget = null;
            }
        } else {
            remoteAnimationTarget = null;
        }
        boolean z3 = z2;
        View view2 = this.targetView;
        if (view2 == null) {
            view2 = view;
        }
        FloatingWidgetView.Companion companion = FloatingWidgetView.Companion;
        final FloatingWidgetView floatingWidgetView = companion.getFloatingWidgetView(view2, rectF2, view, new Size((int) rectF3.width(), (int) rectF3.height()), f10, z3, companion.getDefaultBackgroundColor(view2.getContext(), remoteAnimationTarget));
        mm.f fVarCreateMatrix = createMatrix(remoteAnimationTargetArr, view2);
        final Matrix matrix = (Matrix) fVarCreateMatrix.a();
        Matrix matrix2 = (Matrix) fVarCreateMatrix.b();
        matrix.mapRect(rectF2);
        if (remoteAnimationTargetArr != null && (remoteAnimationTarget2 = (RemoteAnimationTarget) j.g1(remoteAnimationTargetArr)) != null) {
            Rect rect = remoteAnimationTarget2.localBounds;
            k.l(rect, "it.localBounds");
            if ((k.d(new RectF(rect), rectF) ? remoteAnimationTarget2 : null) != null) {
                TopTasksDrawManager.Companion.reset(rectF);
            }
        }
        final RectFSpringAnim rectFSpringAnim = new RectFSpringAnim(new RectFSpringAnim.DefaultSpringConfig(this.context, rectF, rectF2, view.getHeight()));
        rectFSpringAnim.addAnimatorListener(floatingWidgetView);
        rectFSpringAnim.addAnimatorListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.transition.delegate.AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                k.m(animator, "animation");
                BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(floatingWidgetView), null, null, new AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$1$onAnimationStart$1(floatingWidgetView, matrix, rectF2, this, rectFSpringAnim, null), 3, null);
            }
        });
        rectFSpringAnim.addOnUpdateListener(new AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1(this, view, remoteAnimationTargetArr, rectF2, f10, matrix2, floatingWidgetView, z3 ? 0.0f : 1.0f, floatingWidgetView.getInitialCornerRadius()));
        return rectFSpringAnim;
    }

    private final CloseTarget.Value findMultiTargetValue(List<? extends RemoteAnimationTarget> list) {
        StringBuilder sb2;
        StringBuilder sb3 = new StringBuilder();
        for (RemoteAnimationTarget remoteAnimationTarget : m.R0(list, new Comparator() { // from class: com.honeyspace.transition.delegate.AppCloseAnimationDelegate$findMultiTargetValue$$inlined$sortedBy$1
            @Override // java.util.Comparator
            public final int compare(T t10, T t11) {
                return k.q(Integer.valueOf(((RemoteAnimationTarget) t10).windowConfiguration.getStagePosition()), Integer.valueOf(((RemoteAnimationTarget) t11).windowConfiguration.getStagePosition()));
            }
        })) {
            UserHandle userHandle = TaskInfoCompat.getUserHandle(remoteAnimationTarget.taskInfo);
            k.l(userHandle, "getUserHandle(target.taskInfo)");
            this.user = userHandle;
            String targetPackageName = getTargetPackageName(remoteAnimationTarget);
            if (targetPackageName != null) {
                sb3.append(targetPackageName);
                sb3.append(":");
                UserHandle userHandle2 = this.user;
                if (userHandle2 == null) {
                    k.Z("user");
                    throw null;
                }
                sb3.append(userHandle2.semGetIdentifier());
                sb3.append(";");
                sb2 = sb3;
            } else {
                sb2 = null;
            }
            if (sb2 == null) {
                return null;
            }
        }
        LogTagBuildersKt.info(this, "findMultiTargetValue - " + ((Object) sb3));
        HoneyScreenManager honeyScreenManager = this.screenMgr;
        String string = sb3.toString();
        k.l(string, "packageNameList.toString()");
        UserHandle userHandle3 = this.user;
        if (userHandle3 != null) {
            return honeyScreenManager.findCloseAnimationTarget(new CloseTarget.Key(Integer.MIN_VALUE, string, userHandle3, true));
        }
        k.Z("user");
        throw null;
    }

    private final CloseTarget.Value findTargetValue(RemoteAnimationTarget remoteAnimationTarget) {
        int viewId;
        String targetPackageName = getTargetPackageName(remoteAnimationTarget);
        if (targetPackageName == null) {
            return null;
        }
        Iterator it = (remoteAnimationTarget.taskInfo.launchCookies == null ? new ArrayList() : remoteAnimationTarget.taskInfo.launchCookies).iterator();
        while (true) {
            if (!it.hasNext()) {
                viewId = Integer.MIN_VALUE;
                break;
            }
            Integer num = (Integer) ObjectWrapper.Companion.unwrap((IBinder) it.next());
            if (num != null) {
                viewId = num.intValue();
                break;
            }
        }
        if (viewId == Integer.MIN_VALUE && k.d(targetPackageName, this.widgetConfigInfoHolder.getPackageName())) {
            viewId = this.widgetConfigInfoHolder.getViewId();
        }
        UserHandle userHandle = TaskInfoCompat.getUserHandle(remoteAnimationTarget.taskInfo);
        k.l(userHandle, "getUserHandle(runningTaskTarget.taskInfo)");
        this.user = userHandle;
        return this.screenMgr.findCloseAnimationTarget(new CloseTarget.Key(viewId, targetPackageName, userHandle, false, 8, null));
    }

    private final void findTargetView(RemoteAnimationTarget[] remoteAnimationTargetArr) {
        CloseTarget.Value targetValue;
        if (!this.screenMgr.isSearchable() || (targetValue = getTargetValue(remoteAnimationTargetArr)) == null) {
            return;
        }
        View view = targetValue.getView();
        if (view.getWidth() == 0 || view.getHeight() == 0) {
            view = null;
        }
        this.targetView = view;
        if (targetValue.getComponent() != null) {
            Intent intent = this.intent;
            if (intent == null) {
                k.Z("intent");
                throw null;
            }
            intent.setComponent(targetValue.getComponent());
        }
        this.useBitmapDrawable = targetValue.isTargetShortcut();
    }

    private final ContentsAnimator getContentsAnimator() {
        return (ContentsAnimator) zn.a.y(this.contentsAnimator$delegate, $$delegatedProperties[0].getName());
    }

    private final MultiValueUpdateListener getFallbackClosingUpdateListener(View view, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RectF rectF, boolean z2) {
        float fHeight;
        RectF rectF2 = new RectF(TransitionUtils.Companion.getWindowTargetBounds$default(TransitionUtils.Companion, remoteAnimationTargetArr, 0, 0, false, 12, null));
        if (rectF2.height() == 0.0f) {
            fHeight = 1.0f;
        } else {
            fHeight = (rectF != null ? rectF.height() : rectF2.height()) / rectF2.height();
        }
        return new MultiValueUpdateListener(this, z2, remoteAnimationTargetArr, new Matrix(), fHeight, rectF2, getStartRadius(view, Float.min(rectF2.height(), rectF2.width())), remoteAnimationTargetArr2, new SurfaceTransactionApplier(view)) { // from class: com.honeyspace.transition.delegate.AppCloseAnimationDelegate.getFallbackClosingUpdateListener.1
            final /* synthetic */ RemoteAnimationTarget[] $appTargets;
            final /* synthetic */ float $fromScale;
            final /* synthetic */ Matrix $matrix;
            final /* synthetic */ RemoteAnimationTarget[] $nonApps;
            final /* synthetic */ SurfaceTransactionApplier $surfaceApplier;
            final /* synthetic */ float $windowCornerRadius;
            final /* synthetic */ RectF $windowTargetBounds;
            private final MultiValueUpdateListener.FloatProp alpha;
            private final MultiValueUpdateListener.FloatProp scale;

            {
                this.$appTargets = remoteAnimationTargetArr;
                this.$matrix = matrix;
                this.$fromScale = fHeight;
                this.$windowTargetBounds = rectF2;
                this.$windowCornerRadius = f;
                this.$nonApps = remoteAnimationTargetArr2;
                this.$surfaceApplier = surfaceTransactionApplier;
                this.scale = new MultiValueUpdateListener.FloatProp(this, this.transitionParams.getAPP_CLOSE_WITHOUT_ICON_SCALE_FROM(), z2 ? this.transitionParams.getAPP_CLOSE_APP_WINDOW_EXIT_SCALE_TO() : this.transitionParams.getAPP_CLOSE_WITHOUT_ICON_SCALE_TO(), this.transitionParams.getAPP_CLOSE_WITHOUT_ICON_SCALE_START_DELAY_MS(), this.transitionParams.getAPP_CLOSE_WITHOUT_ICON_SCALE_DURATION_MS(), z2 ? this.transitionParams.getAPP_CLOSE_APP_EXIT_SCALE_INTERPOLATOR() : this.transitionParams.getAPP_CLOSE_WITHOUT_ICON_SCALE_INTERPOLATOR());
                this.alpha = new MultiValueUpdateListener.FloatProp(this, this.transitionParams.getAPP_CLOSE_APP_EXIT_ALPHA_FROM(), this.transitionParams.getAPP_CLOSE_APP_EXIT_ALPHA_TO(), this.transitionParams.getAPP_CLOSE_WITHOUT_ICON_ALPHA_START_DELAY(), this.transitionParams.getAPP_CLOSE_WITHOUT_ICON_ALPHA_DURATION_MS(), this.transitionParams.getAPP_CLOSE_WITHOUT_ICON_ALPHA_INTERPOLATOR());
            }

            public final MultiValueUpdateListener.FloatProp getAlpha() {
                return this.alpha;
            }

            public final MultiValueUpdateListener.FloatProp getScale() {
                return this.scale;
            }

            @Override // com.honeyspace.transition.utils.MultiValueUpdateListener
            public void onUpdate(float f10, boolean z3) {
                SurfaceTransaction surfaceTransaction = new SurfaceTransaction();
                int length = this.$appTargets.length - 1;
                if (length >= 0) {
                    while (true) {
                        int i6 = length - 1;
                        RemoteAnimationTarget remoteAnimationTarget = this.$appTargets[length];
                        SurfaceControl surfaceControl = remoteAnimationTarget.leash;
                        k.l(surfaceControl, "target.leash");
                        SurfaceTransaction.SurfaceProperties surfacePropertiesForSurface = surfaceTransaction.forSurface(surfaceControl);
                        int i10 = remoteAnimationTarget.mode;
                        if (i10 == 0) {
                            surfacePropertiesForSurface.setMatrix(new Matrix()).setAlpha(1.0f);
                        } else if (i10 == 1) {
                            this.$matrix.setTranslate(remoteAnimationTarget.screenSpaceBounds.left, remoteAnimationTarget.screenSpaceBounds.top);
                            this.$matrix.postScale(this.scale.getValue() * this.$fromScale, this.scale.getValue() * this.$fromScale, this.$windowTargetBounds.centerX(), this.$windowTargetBounds.centerY());
                            surfacePropertiesForSurface.setMatrix(this.$matrix).setWindowCrop(remoteAnimationTarget.localBounds).setAlpha(this.alpha.getValue()).setCornerRadius(this.$windowCornerRadius);
                        }
                        if (i6 < 0) {
                            break;
                        } else {
                            length = i6;
                        }
                    }
                }
                RemoteAnimationTarget[] remoteAnimationTargetArr3 = this.$nonApps;
                if (remoteAnimationTargetArr3 != null) {
                    for (RemoteAnimationTarget remoteAnimationTarget2 : remoteAnimationTargetArr3) {
                        SurfaceControl surfaceControl2 = remoteAnimationTarget2.leash;
                        k.l(surfaceControl2, "it.leash");
                        surfaceTransaction.forSurface(surfaceControl2).setAlpha(0.0f);
                    }
                }
                this.$surfaceApplier.scheduleApply(surfaceTransaction);
            }
        };
    }

    private final ValueAnimator getFallbackClosingWindowAnimators(View view, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RectF rectF, boolean z2) {
        LogTagBuildersKt.info(this, "getFallbackClosingWindowAnimators");
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(this.transitionParams.getAPP_CLOSE_APP_EXIT_SCALE_DURATION_MS());
        if (remoteAnimationTargetArr != null) {
            valueAnimatorOfFloat.addUpdateListener(getFallbackClosingUpdateListener(view, remoteAnimationTargetArr, remoteAnimationTargetArr2, rectF, z2));
        }
        return valueAnimatorOfFloat;
    }

    public static /* synthetic */ ValueAnimator getFallbackClosingWindowAnimators$default(AppCloseAnimationDelegate appCloseAnimationDelegate, View view, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RectF rectF, boolean z2, int i6, Object obj) {
        if ((i6 & 16) != 0) {
            z2 = false;
        }
        return appCloseAnimationDelegate.getFallbackClosingWindowAnimators(view, remoteAnimationTargetArr, remoteAnimationTargetArr2, rectF, z2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final float getStartRadius(View view, float f10) {
        int windowCornerRadius = (int) QuickStepContract.getWindowCornerRadius(view.getContext());
        return windowCornerRadius == 0 ? (f10 * 110.0f) / this.transitionParams.getAPP_RADIUS_STANDARD_WIDTH() : windowCornerRadius;
    }

    private final String getTargetPackageName(RemoteAnimationTarget remoteAnimationTarget) {
        ComponentName componentName;
        Context context;
        Context homeContext;
        if (remoteAnimationTarget.taskInfo == null) {
            return null;
        }
        ComponentName[] componentNameArr = {remoteAnimationTarget.taskInfo.baseActivity, remoteAnimationTarget.taskInfo.origActivity, remoteAnimationTarget.taskInfo.realActivity, remoteAnimationTarget.taskInfo.topActivity};
        int i6 = 0;
        while (true) {
            if (i6 >= 4) {
                componentName = null;
                break;
            }
            componentName = componentNameArr[i6];
            if (componentName != null) {
                break;
            }
            i6++;
        }
        if (componentName == null) {
            return null;
        }
        String packageName = componentName.getPackageName();
        Intent component = new Intent("android.intent.action.MAIN").addCategory("android.intent.category.LAUNCHER").setFlags(270532608).setComponent(componentName);
        k.l(component, "Intent(Intent.ACTION_MAI…tComponent(componentName)");
        this.intent = component;
        View view = this.rootView;
        if (k.d(packageName, (view == null || (context = view.getContext()) == null || (homeContext = ContextExtensionKt.getHomeContext(context)) == null) ? null : homeContext.getPackageName())) {
            return null;
        }
        return packageName;
    }

    private final CloseTarget.Value getTargetValue(RemoteAnimationTarget[] remoteAnimationTargetArr) {
        if (remoteAnimationTargetArr == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        int length = remoteAnimationTargetArr.length;
        int i6 = 0;
        while (true) {
            if (i6 >= length) {
                break;
            }
            RemoteAnimationTarget remoteAnimationTarget = remoteAnimationTargetArr[i6];
            if (remoteAnimationTarget.mode == 1) {
                arrayList.add(remoteAnimationTarget);
            }
            i6++;
        }
        if (!(!arrayList.isEmpty())) {
            return null;
        }
        if (arrayList.size() == 1) {
            return findTargetValue((RemoteAnimationTarget) m.H0(arrayList));
        }
        if (this.useSpringAnim && isPhoneType()) {
            return findMultiTargetValue(arrayList);
        }
        return null;
    }

    private final WallpaperAnimator getWallpaperAnimator() {
        return (WallpaperAnimator) zn.a.y(this.wallpaperAnimator$delegate, $$delegatedProperties[1].getName());
    }

    private final float getWidgetStartRadius(View view) {
        return QuickStepContract.getWindowCornerRadius(view.getContext());
    }

    private final boolean isPhoneType() {
        Rune.Companion companion = Rune.Companion;
        return (companion.getSUPPORT_FOLDABLE_COVER_HOME() || companion.getSUPPORT_TABLET_TYPE()) ? false : true;
    }

    private final int rotation(View view) {
        Display display = view.getDisplay();
        if (display != null) {
            return display.getRotation();
        }
        return 0;
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public void destroy() {
        LogTagBuildersKt.info(this, "destroy");
        this.rootView = null;
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public void endAnimation() {
        LogTagBuildersKt.info(this, "endAnimation");
        RectFSpringAnim rectFSpringAnim = this.springAnim;
        if (rectFSpringAnim != null) {
            rectFSpringAnim.end();
        }
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public ComponentName getComponentName() {
        return ShellAnimationDelegate.DefaultImpls.getComponentName(this);
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public float getCornerRadius() {
        return ShellAnimationDelegate.DefaultImpls.getCornerRadius(this);
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public RectF getCurrentRect() {
        return ShellAnimationDelegate.DefaultImpls.getCurrentRect(this);
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public AnimatorSet getCurrentShellAnimator(Map<String, ? extends Object> map) {
        return ShellAnimationDelegate.DefaultImpls.getCurrentShellAnimator(this, map);
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public int getLaunchId() {
        return ShellAnimationDelegate.DefaultImpls.getLaunchId(this);
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public PictureInPictureSurfaceTransaction getPipTransaction() {
        return ShellAnimationDelegate.DefaultImpls.getPipTransaction(this);
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public mm.f getProgress() {
        return ShellAnimationDelegate.DefaultImpls.getProgress(this);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate, com.android.systemui.animation.RemoteAnimationDelegate
    public void onAnimationCancelled() {
        LogTagBuildersKt.info(this, "onAnimationCancelled");
        ShellAnimationDelegate.DefaultImpls.onAnimationCancelled(this);
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public void playAppEnterCancelRunnable() {
        ShellAnimationDelegate.DefaultImpls.playAppEnterCancelRunnable(this);
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public void playTransferCallback() {
        ShellAnimationDelegate.DefaultImpls.playTransferCallback(this);
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public void setCancelAnimationDelegate(CancelAnimationDelegate cancelAnimationDelegate) {
        ShellAnimationDelegate.DefaultImpls.setCancelAnimationDelegate(this, cancelAnimationDelegate);
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public void setInfo(ShellTransition.Info info, LinkedHashMap<Integer, mm.f> linkedHashMap, RunnableList runnableList) {
        k.m(info, "info");
        this.rootView = info.getTargetView();
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public AnimatorSet getCurrentShellAnimator(final RemoteAnimationTarget[] remoteAnimationTargetArr, final RemoteAnimationTarget[] remoteAnimationTargetArr2, final RemoteAnimationTarget[] remoteAnimationTargetArr3, RectF rectF, RectF rectF2, float f10, boolean z2, boolean z3) {
        this.useSpringAnim = z2;
        findTargetView(remoteAnimationTargetArr);
        LogTagBuildersKt.info(this, "getCurrentShellAnimator : useSpringAnim-" + this.useSpringAnim + ", target-" + this.targetView + ", root-" + this.rootView);
        this.widgetConfigInfoHolder.clear();
        final AnimatorSet animatorSet = new AnimatorSet();
        View view = this.rootView;
        if (view != null) {
            if (this.useSpringAnim && ValueAnimator.areAnimatorsEnabled()) {
                final RectFSpringAnim rectFSpringAnimCreateClosingWindowSpringAnimator = createClosingWindowSpringAnimator(view, remoteAnimationTargetArr, remoteAnimationTargetArr3, rectF, rectF2, f10, z3);
                this.springAnim = rectFSpringAnimCreateClosingWindowSpringAnimator;
                PointF pointF = new PointF(0.0f, -this.context.getResources().getDimension(R.dimen.unlock_staggered_velocity_dp_per_s));
                LogTagBuildersKt.info(this, "spring onAnimationStart");
                rectFSpringAnimCreateClosingWindowSpringAnimator.start(this.context, pointF);
                rectFSpringAnimCreateClosingWindowSpringAnimator.addAnimatorListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.transition.delegate.AppCloseAnimationDelegate$getCurrentShellAnimator$1$1$1$1
                    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        k.m(animator, "animation");
                        LogTagBuildersKt.info(this.this$0, "spring onAnimationEnd");
                        this.this$0.springAnim = null;
                        animatorSet.end();
                    }
                });
                ValueAnimator valueAnimator = new ValueAnimator();
                valueAnimator.setDuration(1000L);
                animatorSet.play(valueAnimator);
                animatorSet.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.transition.delegate.AppCloseAnimationDelegate$getCurrentShellAnimator$lambda$8$lambda$7$lambda$5$$inlined$doOnCancel$1
                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationCancel(Animator animator) {
                        k.m(animator, "animator");
                        rectFSpringAnimCreateClosingWindowSpringAnimator.end();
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
                    }
                });
            } else {
                animatorSet.play(createClosingWindowAnimator(view, remoteAnimationTargetArr, remoteAnimationTargetArr3, rectF));
                LogTagBuildersKt.info(this, "child animation - " + animatorSet.getChildAnimations());
            }
            getContentsAnimator().create(this.screenMgr, ContentsAnimation.Type.AppClose, this.useSpringAnim ? 500L : this.transitionParams.getAPP_CLOSE_HOME_ENTER_SCALE_DURATION_MS(), animatorSet).start();
            if (this.transitionParams.getWallpaperScaleAnimEnabled() && !TransitionUtils.Companion.areAllTargetsTranslucent(remoteAnimationTargetArr, 1)) {
                Rect rect = new Rect();
                view.getLocalVisibleRect(rect);
                WallpaperAnimator.closeStart$default(getWallpaperAnimator(), rect, this.useSpringAnim ? WALLPAPER_SCALE_DURATION_MS : this.transitionParams.getAPP_CLOSE_WALLPAPER_ENTER_SCALE_DURATION_MS(), this.useSpringAnim ? WALLPAPER_SCALE_INTERPOLATION : WALLPAPER_KEY_SCALE_INTERPOLATION, false, 8, null);
            }
            animatorSet.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.transition.delegate.AppCloseAnimationDelegate$getCurrentShellAnimator$lambda$8$lambda$7$$inlined$doOnEnd$1
                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationCancel(Animator animator) {
                    k.m(animator, "animator");
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    k.m(animator, "animator");
                    LogTagBuildersKt.info(this.this$0, "animatorSet end");
                    new RemoteAnimationTargets(remoteAnimationTargetArr, remoteAnimationTargetArr2, remoteAnimationTargetArr3, 1).release();
                    this.this$0.targetView = null;
                    Runnable runnable = this.this$0.floatingWidgetViewFinishRunnable;
                    if (runnable != null) {
                        runnable.run();
                    }
                    this.this$0.floatingWidgetViewFinishRunnable = null;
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
        }
        return animatorSet;
    }

    @Override // com.android.systemui.animation.RemoteAnimationDelegate
    public void onAnimationStart(int i6, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, AnimationResult animationResult) {
        LogTagBuildersKt.info(this, "onAnimationStart");
        AnimatorSet currentShellAnimator$default = ShellAnimationDelegate.DefaultImpls.getCurrentShellAnimator$default(this, remoteAnimationTargetArr, remoteAnimationTargetArr2, remoteAnimationTargetArr3, null, null, 0.0f, false, false, 184, null);
        View view = this.rootView;
        if (view != null) {
            JankWrapper.INSTANCE.addCujInstrumentation(currentShellAnimator$default, JankWrapper.CUJ.APP_CLOSE_TO_HOME, view, "systemkey");
        }
        if (animationResult != null) {
            animationResult.setAnimation(currentShellAnimator$default, this.context);
        }
    }

    public class SpringAnimRunner implements RectFSpringAnim.OnUpdateListener {
        private final RemoteAnimationTarget[] appTargets;
        private final float cornerRadius;
        private final Rect currentRect;
        private final float endRadius;
        private final boolean isMultiPair;
        private final boolean isTranslucent;
        private final boolean isWidget;
        private final Matrix matrix;
        private final RemoteAnimationTarget[] nonApps;
        private float startScale;
        private final SurfaceTransactionApplier surfaceApplier;
        private float targetHideProgress;
        final /* synthetic */ AppCloseAnimationDelegate this$0;
        private final Point tmpPos;
        private final Rect tmpRect;
        private final Rect windowTargetBounds;

        /* JADX WARN: Code duplicated, block: B:20:0x0090  */
        public SpringAnimRunner(AppCloseAnimationDelegate appCloseAnimationDelegate, View view, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RectF rectF, RectF rectF2, float f10, float f11, boolean z2, float f12) {
            boolean z3;
            int i6;
            RemoteAnimationTarget remoteAnimationTarget;
            k.m(view, "rootView");
            k.m(rectF, "targetRect");
            k.m(rectF2, "availableWindowBounds");
            this.this$0 = appCloseAnimationDelegate;
            this.appTargets = remoteAnimationTargetArr;
            this.nonApps = remoteAnimationTargetArr2;
            this.cornerRadius = f10;
            this.isWidget = z2;
            this.targetHideProgress = f12;
            this.matrix = new Matrix();
            this.tmpPos = new Point();
            this.currentRect = new Rect();
            Rect rect = new Rect();
            this.windowTargetBounds = rect;
            this.tmpRect = new Rect();
            this.endRadius = z2 ? f11 : Float.max(1.0f, rectF.width()) / 2.0f;
            this.surfaceApplier = new SurfaceTransactionApplier(view);
            ((Matrix) appCloseAnimationDelegate.createMatrix(remoteAnimationTargetArr, view).a()).mapRect(rectF2);
            Rect rect2 = new Rect();
            rectF2.roundOut(rect2);
            rect.set(rect2);
            if (remoteAnimationTargetArr != null) {
                int length = remoteAnimationTargetArr.length;
                int i10 = 0;
                while (true) {
                    if (i10 >= length) {
                        remoteAnimationTarget = null;
                        break;
                    }
                    remoteAnimationTarget = remoteAnimationTargetArr[i10];
                    if (remoteAnimationTarget.mode == 1) {
                        break;
                    } else {
                        i10++;
                    }
                }
                if (remoteAnimationTarget != null) {
                    z3 = remoteAnimationTarget.isTranslucent;
                } else {
                    z3 = false;
                }
            } else {
                z3 = false;
            }
            this.isTranslucent = z3;
            RemoteAnimationTarget[] remoteAnimationTargetArr3 = this.appTargets;
            if (remoteAnimationTargetArr3 != null) {
                i6 = 0;
                for (RemoteAnimationTarget remoteAnimationTarget2 : remoteAnimationTargetArr3) {
                    if (remoteAnimationTarget2.mode == 1) {
                        i6++;
                    }
                }
            } else {
                i6 = 0;
            }
            boolean z9 = i6 > 1;
            this.isMultiPair = z9;
            if (z9) {
                this.targetHideProgress = AppCloseAnimationDelegate.DEFAULT_TARGET_HIDE_PROGRESS;
            }
        }

        private final float getWindowAlpha(float f10) {
            float f11 = this.targetHideProgress;
            if (f10 <= 0.2f) {
                return 1.0f;
            }
            if (f10 >= f11) {
                return 0.0f;
            }
            return TransitionUtils.Companion.mapToRange(f10, 0.2f, f11, 1.0f, 0.0f, AppTransitionParams.TransitionParams.Companion.getACCEL_4());
        }

        private final float getWindowAlphaForWidget(float f10) {
            return 1 - TransitionUtils.Companion.mapBoundToRange(f10, 0.0f, 0.8f, 0.0f, 1.0f, AppTransitionParams.TransitionParams.Companion.getACCEL_1_5());
        }

        private final boolean needHorizontalCrop(int i6) {
            return (i6 == 16 || i6 == 64) ? false : true;
        }

        private final boolean needVerticalCrop(int i6) {
            return (i6 == 8 || i6 == 32) ? false : true;
        }

        public final float getCornerRadius(float f10) {
            return TransitionUtils.Companion.mapRange(f10, this.cornerRadius, this.endRadius);
        }

        @Override // com.honeyspace.transition.anim.RectFSpringAnim.OnUpdateListener
        public void onCancel() {
            RectFSpringAnim.OnUpdateListener.DefaultImpls.onCancel(this);
        }

        @Override // com.honeyspace.transition.anim.RectFSpringAnim.OnUpdateListener
        public void onUpdate(RectF rectF, float f10) {
            float fMin;
            SurfaceTransaction surfaceTransaction = new SurfaceTransaction();
            RemoteAnimationTarget[] remoteAnimationTargetArr = this.appTargets;
            if (remoteAnimationTargetArr == null) {
                return;
            }
            int length = remoteAnimationTargetArr.length - 1;
            if (length >= 0) {
                while (true) {
                    int i6 = length - 1;
                    RemoteAnimationTarget remoteAnimationTarget = this.appTargets[length];
                    SurfaceControl surfaceControl = remoteAnimationTarget.leash;
                    k.l(surfaceControl, "target.leash");
                    SurfaceTransaction.SurfaceProperties surfacePropertiesForSurface = surfaceTransaction.forSurface(surfaceControl);
                    if (remoteAnimationTarget.localBounds != null) {
                        this.tmpPos.set(remoteAnimationTarget.localBounds.left, remoteAnimationTarget.localBounds.top);
                    } else {
                        this.tmpPos.set(remoteAnimationTarget.position.x, remoteAnimationTarget.position.y);
                    }
                    if (remoteAnimationTarget.mode == 1) {
                        k.j(rectF);
                        rectF.round(this.currentRect);
                        RectF rectF2 = new RectF(rectF);
                        Rect rect = this.windowTargetBounds;
                        if (rect.height() > rect.width()) {
                            fMin = Float.min(1.0f, rectF2.width() / rect.width());
                            int iHeight = rect.height() - ((int) (rectF2.height() / fMin));
                            this.tmpRect.set(remoteAnimationTarget.localBounds);
                            if (this.isMultiPair) {
                                float fMin2 = Float.min(1.0f, rectF2.height() / rect.height());
                                if ((remoteAnimationTarget.windowConfiguration.getStagePosition() & 64) == 64) {
                                    rectF2.top = rectF2.bottom - (remoteAnimationTarget.localBounds.height() * fMin2);
                                } else {
                                    rectF2.bottom = (remoteAnimationTarget.localBounds.height() * fMin2) + rectF2.top;
                                }
                                iHeight /= 2;
                            }
                            this.tmpRect.bottom -= iHeight;
                        } else {
                            fMin = Float.min(1.0f, rectF2.height() / rect.height());
                            int iWidth = rect.width() - ((int) (rectF2.width() / fMin));
                            this.tmpRect.set(remoteAnimationTarget.localBounds);
                            if (this.isMultiPair) {
                                if ((remoteAnimationTarget.windowConfiguration.getStagePosition() & 32) == 32) {
                                    rectF2.left = rectF2.right - (remoteAnimationTarget.localBounds.width() * fMin);
                                } else {
                                    rectF2.right = (remoteAnimationTarget.localBounds.width() * fMin) + rectF2.left;
                                }
                                iWidth /= 2;
                            }
                            this.tmpRect.right -= iWidth;
                        }
                        float f11 = this.startScale;
                        if (f11 == 0.0f) {
                            f11 = fMin;
                        }
                        this.startScale = f11;
                        float cornerRadius = getCornerRadius(f10) / (fMin / TransitionUtils.Companion.mapRange(f10, f11, 1.1f));
                        this.matrix.setRectToRect(new RectF(this.tmpRect), rectF2, Matrix.ScaleToFit.FILL);
                        surfacePropertiesForSurface.setMatrix(this.matrix).setWindowCrop(this.tmpRect).setAlpha(this.isWidget ? getWindowAlphaForWidget(f10) : getWindowAlpha(f10)).setCornerRadius(cornerRadius);
                    } else if (remoteAnimationTarget.mode == 0) {
                        Matrix matrix = this.matrix;
                        Point point = this.tmpPos;
                        matrix.setTranslate(point.x, point.y);
                        surfacePropertiesForSurface.setMatrix(this.matrix).setAlpha(1.0f);
                    }
                    if (i6 < 0) {
                        break;
                    } else {
                        length = i6;
                    }
                }
            }
            RemoteAnimationTarget[] remoteAnimationTargetArr2 = this.nonApps;
            if (remoteAnimationTargetArr2 != null) {
                for (RemoteAnimationTarget remoteAnimationTarget2 : remoteAnimationTargetArr2) {
                    SurfaceControl surfaceControl2 = remoteAnimationTarget2.leash;
                    k.l(surfaceControl2, "it.leash");
                    surfaceTransaction.forSurface(surfaceControl2).setAlpha(0.0f);
                }
            }
            this.surfaceApplier.scheduleApply(surfaceTransaction);
        }

        public /* synthetic */ SpringAnimRunner(AppCloseAnimationDelegate appCloseAnimationDelegate, View view, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RectF rectF, RectF rectF2, float f10, float f11, boolean z2, float f12, int i6, f fVar) {
            this(appCloseAnimationDelegate, view, remoteAnimationTargetArr, remoteAnimationTargetArr2, rectF, (i6 & 16) != 0 ? new RectF(new Rect(0, 0, view.getWidth(), view.getHeight())) : rectF2, f10, (i6 & 64) != 0 ? 0.0f : f11, (i6 & 128) != 0 ? false : z2, (i6 & 256) != 0 ? 0.85f : f12);
        }
    }
}
