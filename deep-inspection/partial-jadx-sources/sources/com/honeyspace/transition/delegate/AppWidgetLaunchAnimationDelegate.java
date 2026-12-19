package com.honeyspace.transition.delegate;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.content.ComponentName;
import android.content.Context;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.Handler;
import android.os.Looper;
import android.util.Size;
import android.view.RemoteAnimationTarget;
import android.view.SurfaceControl;
import android.view.View;
import android.view.animation.PathInterpolator;
import android.window.PictureInPictureSurfaceTransaction;
import bn.o;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.performance.JankWrapper;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.transition.ContentsAnimation;
import com.honeyspace.sdk.transition.ShellTransition;
import com.honeyspace.transition.anim.AnimationResult;
import com.honeyspace.transition.anim.BaseAppTransition;
import com.honeyspace.transition.anim.ContentsAnimator;
import com.honeyspace.transition.anim.WallpaperAnimator;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.transition.floating.FloatingWidgetView;
import com.honeyspace.transition.remote.RemoteAnimationTargets;
import com.honeyspace.transition.utils.MultiValueUpdateListener;
import com.honeyspace.transition.utils.RunnableList;
import com.honeyspace.transition.utils.SurfaceTransaction;
import com.honeyspace.transition.utils.SurfaceTransactionApplier;
import com.honeyspace.transition.utils.TransitionUtils;
import gi.k;
import java.util.LinkedHashMap;
import java.util.Map;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.j;
import kotlin.jvm.internal.m;
import kotlin.jvm.internal.s;
import mm.f;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class AppWidgetLaunchAnimationDelegate implements ShellAnimationDelegate, LogTag {
    static final /* synthetic */ o[] $$delegatedProperties;
    public static final Companion Companion;
    private static final PathInterpolator WALLPAPER_KEY_SCALE_INTERPOLATION;
    private AnimatorSet animSet;
    private ValueAnimator appWindowAnimator;
    private AnimatorSet cancelAnimator;
    private Runnable cancelRunnable;
    private final Map contentsAnimator$delegate;
    private RunnableList endCallback;
    private final xm.d id$delegate;
    private View rootView;
    private final HoneyScreenManager screenMgr;
    private final String tag;
    private View target;
    private LinkedHashMap<Integer, f> taskStartParams;
    private final AppTransitionParams.TransitionParams transitionParams;
    private final Map wallpaperAnimator$delegate;
    private MultiValueUpdateListener widgetEnterUpdateListener;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.delegate.AppWidgetLaunchAnimationDelegate$onAnimationStart$1, reason: invalid class name and case insensitive filesystem */
    public /* synthetic */ class C02361 extends j implements um.a {
        public C02361(Object obj) {
            super(0, obj, RunnableList.class, "executeAllAndDestroy", "executeAllAndDestroy()V");
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m138invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m138invoke() {
            ((RunnableList) this.receiver).executeAllAndDestroy();
        }
    }

    static {
        s sVar = new s(AppWidgetLaunchAnimationDelegate.class, "contentsAnimator", "getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;", 0);
        a0.f16605a.getClass();
        $$delegatedProperties = new o[]{sVar, new s(AppWidgetLaunchAnimationDelegate.class, "wallpaperAnimator", "getWallpaperAnimator()Lcom/honeyspace/transition/anim/WallpaperAnimator;", 0), new m(AppWidgetLaunchAnimationDelegate.class, "id", "getId()I")};
        Companion = new Companion(null);
        WALLPAPER_KEY_SCALE_INTERPOLATION = new PathInterpolator(0.22f, 0.25f, 0.0f, 1.0f);
    }

    public AppWidgetLaunchAnimationDelegate(Context context, HoneyScreenManager honeyScreenManager, AppTransitionParams.TransitionParams transitionParams, Map<String, ? extends BaseAppTransition> map) {
        k.m(context, "context");
        k.m(honeyScreenManager, "screenMgr");
        k.m(transitionParams, "transitionParams");
        k.m(map, "transitions");
        this.screenMgr = honeyScreenManager;
        this.transitionParams = transitionParams;
        this.tag = "AppWidgetLaunchAnimationDelegate";
        this.contentsAnimator$delegate = map;
        this.wallpaperAnimator$delegate = map;
        this.id$delegate = new xm.a();
    }

    private final void composeWidgetLaunchAnimator(AnimatorSet animatorSet, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3) {
        boolean zAreAllTargetsTranslucent$default = TransitionUtils.Companion.areAllTargetsTranslucent$default(TransitionUtils.Companion, remoteAnimationTargetArr, 0, 2, null);
        ValueAnimator openingWindowAnimators = getOpeningWindowAnimators(remoteAnimationTargetArr, remoteAnimationTargetArr2, remoteAnimationTargetArr3, zAreAllTargetsTranslucent$default);
        this.appWindowAnimator = openingWindowAnimators;
        if (openingWindowAnimators == null) {
            k.Z("appWindowAnimator");
            throw null;
        }
        animatorSet.play(openingWindowAnimators);
        if (!zAreAllTargetsTranslucent$default) {
            ContentsAnimator contentsAnimator = getContentsAnimator();
            HoneyScreenManager honeyScreenManager = this.screenMgr;
            ContentsAnimation.Type type = ContentsAnimation.Type.AppLaunch;
            ValueAnimator valueAnimator = this.appWindowAnimator;
            if (valueAnimator == null) {
                k.Z("appWindowAnimator");
                throw null;
            }
            ContentsAnimator.create$default(contentsAnimator, honeyScreenManager, type, valueAnimator.getDuration(), null, 8, null).start();
        }
        if (this.transitionParams.getWallpaperScaleAnimEnabled() && !zAreAllTargetsTranslucent$default) {
            Rect rect = new Rect();
            View view = this.rootView;
            if (view == null) {
                k.Z("rootView");
                throw null;
            }
            view.getLocalVisibleRect(rect);
            WallpaperAnimator.openStart$default(getWallpaperAnimator(), rect, this.transitionParams.getWIDGET_OPEN_WIDGET_ANIM_DURATION_MS(), null, 4, null);
        }
        prepareCancelRunnable();
    }

    private final ContentsAnimator getContentsAnimator() {
        return (ContentsAnimator) zn.a.y(this.contentsAnimator$delegate, $$delegatedProperties[0].getName());
    }

    private final int getId() {
        return ((Number) this.id$delegate.getValue(this, $$delegatedProperties[2])).intValue();
    }

    private final ValueAnimator getOpeningWindowAnimators(RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, boolean z2) {
        RectF rectF = new RectF();
        Rect rect = new Rect();
        Matrix matrix = new Matrix();
        Rect windowTargetBounds$default = TransitionUtils.Companion.getWindowTargetBounds$default(TransitionUtils.Companion, remoteAnimationTargetArr, 0, 0, true, 4, null);
        final RemoteAnimationTargets remoteAnimationTargets = new RemoteAnimationTargets(remoteAnimationTargetArr, remoteAnimationTargetArr2, remoteAnimationTargetArr3, 0);
        RemoteAnimationTarget firstAppTarget = remoteAnimationTargets.getFirstAppTarget();
        FloatingWidgetView.Companion companion = FloatingWidgetView.Companion;
        View view = this.target;
        if (view == null) {
            k.Z("target");
            throw null;
        }
        int defaultBackgroundColor = companion.getDefaultBackgroundColor(view.getContext(), firstAppTarget);
        float widgetEnterFinalRadius = getWidgetEnterFinalRadius();
        View view2 = this.target;
        if (view2 == null) {
            k.Z("target");
            throw null;
        }
        View view3 = this.rootView;
        if (view3 == null) {
            k.Z("rootView");
            throw null;
        }
        FloatingWidgetView floatingWidgetView = companion.getFloatingWidgetView(view2, rectF, view3, new Size(windowTargetBounds$default.width(), windowTargetBounds$default.height()), widgetEnterFinalRadius, z2, defaultBackgroundColor);
        SurfaceTransactionApplier surfaceTransactionApplier = new SurfaceTransactionApplier(floatingWidgetView);
        remoteAnimationTargets.addReleaseCheck(surfaceTransactionApplier);
        AnimatorSet animatorSet = new AnimatorSet();
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(this.transitionParams.getWIDGET_OPEN_WIDGET_ANIM_DURATION_MS());
        valueAnimatorOfFloat.setInterpolator(AppTransitionParams.TransitionParams.Companion.getLINEAR());
        valueAnimatorOfFloat.addListener(floatingWidgetView);
        valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.transition.delegate.AppWidgetLaunchAnimationDelegate.getOpeningWindowAnimators.1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animation");
                LogTagBuildersKt.info(AppWidgetLaunchAnimationDelegate.this, "[WidgetLaunch] END");
                remoteAnimationTargets.release();
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                k.m(animator, "animation");
                LogTagBuildersKt.info(AppWidgetLaunchAnimationDelegate.this, "[WidgetLaunch] START");
            }
        });
        floatingWidgetView.setFastFinishRunnable(new androidx.activity.b(25, animatorSet));
        MultiValueUpdateListener multiValueUpdateListener = new MultiValueUpdateListener(rectF, this, widgetEnterFinalRadius, windowTargetBounds$default, rect, matrix, z2, remoteAnimationTargetArr, floatingWidgetView, surfaceTransactionApplier) { // from class: com.honeyspace.transition.delegate.AppWidgetLaunchAnimationDelegate.getOpeningWindowAnimators.3
            final /* synthetic */ RemoteAnimationTarget[] $appTargets;
            final /* synthetic */ boolean $appTargetsAreTranslucent;
            final /* synthetic */ Rect $appWindowCrop;
            final /* synthetic */ FloatingWidgetView $floatingView;
            final /* synthetic */ Matrix $matrix;
            final /* synthetic */ SurfaceTransactionApplier $surfaceApplier;
            final /* synthetic */ RectF $widgetBackgroundBounds;
            final /* synthetic */ Rect $windowTargetBounds;
            private float appWindowScale = 1.0f;
            private MultiValueUpdateListener.FloatProp cornerRadiusProgress;
            private MultiValueUpdateListener.FloatProp dx;
            private MultiValueUpdateListener.FloatProp dy;
            private final RectF floatingWidgetBounds;
            private MultiValueUpdateListener.FloatProp height;
            private MultiValueUpdateListener.FloatProp previewAlpha;
            final /* synthetic */ AppWidgetLaunchAnimationDelegate this$0;
            private final MultiValueUpdateListener.FloatProp wallpaperScale;
            private MultiValueUpdateListener.FloatProp widgetFallbackBackgroundAlpha;
            private MultiValueUpdateListener.FloatProp widgetForegroundAlpha;
            private MultiValueUpdateListener.FloatProp width;
            private MultiValueUpdateListener.FloatProp windowRadius;

            {
                this.$widgetBackgroundBounds = rectF;
                this.this$0 = this;
                this.$windowTargetBounds = windowTargetBounds$default;
                this.$appWindowCrop = rect;
                this.$matrix = matrix;
                this.$appTargetsAreTranslucent = z2;
                this.$appTargets = remoteAnimationTargetArr;
                this.$floatingView = floatingWidgetView;
                this.$surfaceApplier = surfaceTransactionApplier;
                this.floatingWidgetBounds = new RectF(rectF);
                this.widgetForegroundAlpha = new MultiValueUpdateListener.FloatProp(this, this.transitionParams.getWIDGET_OPEN_WIDGET_ALPHA_FROM(), this.transitionParams.getWIDGET_OPEN_WIDGET_ALPHA_TO(), this.transitionParams.getWIDGET_OPEN_WIDGET_ALPHA_DELAY(), this.transitionParams.getWIDGET_OPEN_WIDGET_ALPHA_DURATION_MS(), this.transitionParams.getWIDGET_OPEN_WIDGET_ALPHA_INTERPOLATOR());
                this.widgetFallbackBackgroundAlpha = new MultiValueUpdateListener.FloatProp(this, this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_FROM(), this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_TO(), this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_DELAY(), this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_DURATION_MS(), this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR());
                this.previewAlpha = new MultiValueUpdateListener.FloatProp(this, this.transitionParams.getWIDGET_OPEN_WINDOW_ALPHA_FROM(), this.transitionParams.getWIDGET_OPEN_WINDOW_ALPHA_TO(), this.transitionParams.getWIDGET_OPEN_WINDOW_ALPHA_DELAY(), this.transitionParams.getWIDGET_OPEN_WINDOW_ALPHA_DURATION_MS(), this.transitionParams.getWIDGET_OPEN_WINDOW_ALPHA_INTERPOLATOR());
                float widget_open_window_radius_from = this.transitionParams.getWIDGET_OPEN_WINDOW_RADIUS_FROM();
                View view4 = this.target;
                if (view4 == null) {
                    k.Z("target");
                    throw null;
                }
                this.windowRadius = new MultiValueUpdateListener.FloatProp(this, widget_open_window_radius_from * view4.getContext().getResources().getDisplayMetrics().density, widgetEnterFinalRadius, this.transitionParams.getWIDGET_OPEN_WINDOW_RADIUS_DELAY(), this.transitionParams.getWIDGET_OPEN_WINDOW_RADIUS_DURATION_MS(), this.transitionParams.getWIDGET_OPEN_WINDOW_RADIUS_INTERPOLATOR());
                this.cornerRadiusProgress = new MultiValueUpdateListener.FloatProp(this, this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_FROM(), this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_TO(), this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_DELAY(), this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_DURATION_MS(), this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_RADIUS_INTERPOLATOR());
                this.dx = new MultiValueUpdateListener.FloatProp(this, rectF.centerX(), windowTargetBounds$default.centerX(), this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_DX_DELAY(), this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_DX_DURATION_MS(), this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_DX_INTERPOLATOR());
                this.dy = new MultiValueUpdateListener.FloatProp(this, rectF.centerY(), windowTargetBounds$default.centerY(), this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_DY_DELAY(), this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_DY_DURATION_MS(), this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_DY_INTERPOLATOR());
                this.width = new MultiValueUpdateListener.FloatProp(this, rectF.width(), windowTargetBounds$default.width(), this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_DELAY(), this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_DURATION_MS(), this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_WIDTH_INTERPOLATOR());
                this.height = new MultiValueUpdateListener.FloatProp(this, rectF.height(), windowTargetBounds$default.height(), this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_DELAY(), this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_DURATION_MS(), this.transitionParams.getWIDGET_OPEN_WIDGET_BACKGROUND_HEIGHT_INTERPOLATOR());
                this.wallpaperScale = new MultiValueUpdateListener.FloatProp(this, this.transitionParams.getAPP_OPEN_WALLPAPER_EXIT_SCALE_FROM(), this.transitionParams.getAPP_OPEN_WALLPAPER_EXIT_SCALE_TO(), 0L, this.transitionParams.getAPP_OPEN_WALLPAPER_EXIT_SCALE_DURATION_MS(), this.transitionParams.getAPP_OPEN_WALLPAPER_EXIT_SCALE_INTERPOLATOR());
            }

            public final float getAppWindowScale() {
                return this.appWindowScale;
            }

            public final MultiValueUpdateListener.FloatProp getCornerRadiusProgress() {
                return this.cornerRadiusProgress;
            }

            public final MultiValueUpdateListener.FloatProp getDx() {
                return this.dx;
            }

            public final MultiValueUpdateListener.FloatProp getDy() {
                return this.dy;
            }

            public final RectF getFloatingWidgetBounds() {
                return this.floatingWidgetBounds;
            }

            public final MultiValueUpdateListener.FloatProp getHeight() {
                return this.height;
            }

            public final MultiValueUpdateListener.FloatProp getPreviewAlpha() {
                return this.previewAlpha;
            }

            public final MultiValueUpdateListener.FloatProp getWallpaperScale() {
                return this.wallpaperScale;
            }

            public final MultiValueUpdateListener.FloatProp getWidgetFallbackBackgroundAlpha() {
                return this.widgetFallbackBackgroundAlpha;
            }

            public final MultiValueUpdateListener.FloatProp getWidgetForegroundAlpha() {
                return this.widgetForegroundAlpha;
            }

            public final MultiValueUpdateListener.FloatProp getWidth() {
                return this.width;
            }

            public final MultiValueUpdateListener.FloatProp getWindowRadius() {
                return this.windowRadius;
            }

            @Override // com.honeyspace.transition.utils.MultiValueUpdateListener
            public void onCancel(long j10, boolean z3) {
                this.widgetForegroundAlpha = new MultiValueUpdateListener.FloatProp(this, this.widgetForegroundAlpha.getValue(), this.this$0.transitionParams.getWIDGET_CLOSE_WIDGET_ALPHA_TO_KEY(), 0L, 0L, this.this$0.transitionParams.getWIDGET_CLOSE_WIDGET_ALPHA_INTERPOLATOR_KEY());
                this.widgetFallbackBackgroundAlpha = new MultiValueUpdateListener.FloatProp(this, this.widgetFallbackBackgroundAlpha.getValue(), this.this$0.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_TO_KEY(), this.this$0.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_DELAY_KEY(), j10, this.this$0.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_ALPHA_INTERPOLATOR_KEY());
                float value = this.windowRadius.getValue();
                float initialCornerRadius = this.$floatingView.getInitialCornerRadius();
                AppTransitionParams.TransitionParams.Companion companion2 = AppTransitionParams.TransitionParams.Companion;
                this.windowRadius = new MultiValueUpdateListener.FloatProp(this, value, initialCornerRadius, 0L, j10, companion2.getLINEAR());
                this.cornerRadiusProgress = new MultiValueUpdateListener.FloatProp(this, this.cornerRadiusProgress.getValue(), 0.0f, 0L, j10, companion2.getLINEAR());
                this.dx = new MultiValueUpdateListener.FloatProp(this, this.dx.getValue(), this.$widgetBackgroundBounds.centerX(), 0L, j10, this.this$0.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_DX_INTERPOLATOR_KEY());
                this.dy = new MultiValueUpdateListener.FloatProp(this, this.dy.getValue(), this.$widgetBackgroundBounds.centerY(), 0L, j10, this.this$0.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_DY_INTERPOLATOR_KEY());
                this.width = new MultiValueUpdateListener.FloatProp(this, this.width.getValue(), this.$widgetBackgroundBounds.width(), 0L, j10, this.this$0.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_WIDTH_INTERPOLATOR_KEY());
                this.height = new MultiValueUpdateListener.FloatProp(this, this.height.getValue(), this.$widgetBackgroundBounds.height(), 0L, j10, this.this$0.transitionParams.getWIDGET_CLOSE_WIDGET_BACKGROUND_HEIGHT_INTERPOLATOR_KEY());
                long j11 = j10 - ((long) 62);
                long j12 = j11 / ((long) 3);
                this.previewAlpha = new MultiValueUpdateListener.FloatProp(this, this.previewAlpha.getValue(), this.this$0.transitionParams.getWIDGET_CLOSE_WINDOW_ALPHA_TO_KEY(), j12, j11 - j12, this.this$0.transitionParams.getWIDGET_CLOSE_WINDOW_ALPHA_INTERPOLATOR_KEY());
            }

            @Override // com.honeyspace.transition.utils.MultiValueUpdateListener
            public void onUpdate(float f10, boolean z3) {
                this.floatingWidgetBounds.set(this.dx.getValue() - (this.width.getValue() / 2.0f), this.dy.getValue() - (this.height.getValue() / 2.0f), (this.width.getValue() / 2.0f) + this.dx.getValue(), (this.height.getValue() / 2.0f) + this.dy.getValue());
                this.appWindowScale = this.floatingWidgetBounds.width() / this.$windowTargetBounds.width();
                this.$appWindowCrop.set(0, 0, this.$windowTargetBounds.width(), tm.a.m0(this.floatingWidgetBounds.height() / this.appWindowScale));
                Matrix matrix2 = this.$matrix;
                RectF rectF2 = this.floatingWidgetBounds;
                matrix2.setTranslate(rectF2.left, rectF2.top);
                Matrix matrix3 = this.$matrix;
                float f11 = this.appWindowScale;
                RectF rectF3 = this.floatingWidgetBounds;
                matrix3.postScale(f11, f11, rectF3.left, rectF3.top);
                float value = this.$appTargetsAreTranslucent ? 1 - this.previewAlpha.getValue() : 1.0f;
                SurfaceTransaction surfaceTransaction = new SurfaceTransaction();
                RemoteAnimationTarget[] remoteAnimationTargetArr4 = this.$appTargets;
                k.j(remoteAnimationTargetArr4);
                int length = remoteAnimationTargetArr4.length - 1;
                if (length >= 0) {
                    while (true) {
                        int i6 = length - 1;
                        RemoteAnimationTarget remoteAnimationTarget = this.$appTargets[length];
                        SurfaceControl surfaceControl = remoteAnimationTarget.leash;
                        k.l(surfaceControl, "target.leash");
                        SurfaceTransaction.SurfaceProperties surfacePropertiesForSurface = surfaceTransaction.forSurface(surfaceControl);
                        if (remoteAnimationTarget.mode == 0) {
                            this.$floatingView.update(this.floatingWidgetBounds, value, this.widgetForegroundAlpha.getValue(), this.widgetFallbackBackgroundAlpha.getValue(), this.cornerRadiusProgress.getValue());
                            surfacePropertiesForSurface.setMatrix(this.$matrix).setWindowCrop(this.$appWindowCrop).setAlpha(this.previewAlpha.getValue()).setCornerRadius(this.windowRadius.getValue() / this.appWindowScale);
                        }
                        if (i6 < 0) {
                            break;
                        } else {
                            length = i6;
                        }
                    }
                }
                LogTagBuildersKt.info(this.this$0, "previewAlpha : " + this.previewAlpha.getValue() + ", current rect : " + this.floatingWidgetBounds);
                this.$surfaceApplier.scheduleApply(surfaceTransaction);
            }

            public final void setAppWindowScale(float f10) {
                this.appWindowScale = f10;
            }

            public final void setCornerRadiusProgress(MultiValueUpdateListener.FloatProp floatProp) {
                k.m(floatProp, "<set-?>");
                this.cornerRadiusProgress = floatProp;
            }

            public final void setDx(MultiValueUpdateListener.FloatProp floatProp) {
                k.m(floatProp, "<set-?>");
                this.dx = floatProp;
            }

            public final void setDy(MultiValueUpdateListener.FloatProp floatProp) {
                k.m(floatProp, "<set-?>");
                this.dy = floatProp;
            }

            public final void setHeight(MultiValueUpdateListener.FloatProp floatProp) {
                k.m(floatProp, "<set-?>");
                this.height = floatProp;
            }

            public final void setPreviewAlpha(MultiValueUpdateListener.FloatProp floatProp) {
                k.m(floatProp, "<set-?>");
                this.previewAlpha = floatProp;
            }

            public final void setWidgetFallbackBackgroundAlpha(MultiValueUpdateListener.FloatProp floatProp) {
                k.m(floatProp, "<set-?>");
                this.widgetFallbackBackgroundAlpha = floatProp;
            }

            public final void setWidgetForegroundAlpha(MultiValueUpdateListener.FloatProp floatProp) {
                k.m(floatProp, "<set-?>");
                this.widgetForegroundAlpha = floatProp;
            }

            public final void setWidth(MultiValueUpdateListener.FloatProp floatProp) {
                k.m(floatProp, "<set-?>");
                this.width = floatProp;
            }

            public final void setWindowRadius(MultiValueUpdateListener.FloatProp floatProp) {
                k.m(floatProp, "<set-?>");
                this.windowRadius = floatProp;
            }
        };
        this.widgetEnterUpdateListener = multiValueUpdateListener;
        valueAnimatorOfFloat.addUpdateListener(multiValueUpdateListener);
        return valueAnimatorOfFloat;
    }

    private final WallpaperAnimator getWallpaperAnimator() {
        return (WallpaperAnimator) zn.a.y(this.wallpaperAnimator$delegate, $$delegatedProperties[1].getName());
    }

    private final float getWidgetEnterFinalRadius() {
        View view = this.target;
        if (view == null) {
            k.Z("target");
            throw null;
        }
        float windowCornerRadius = QuickStepContract.getWindowCornerRadius(view.getContext());
        if (!(windowCornerRadius == 0.0f)) {
            return windowCornerRadius;
        }
        float widget_open_window_radius_to = this.transitionParams.getWIDGET_OPEN_WINDOW_RADIUS_TO();
        View view2 = this.target;
        if (view2 != null) {
            return widget_open_window_radius_to * view2.getContext().getResources().getDisplayMetrics().density;
        }
        k.Z("target");
        throw null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onAnimationStart$lambda$0(bn.f fVar) {
        ((um.a) fVar).mo181invoke();
    }

    private final void playCancelAnimation(long j10) {
        ValueAnimator valueAnimator = this.appWindowAnimator;
        if (valueAnimator == null) {
            k.Z("appWindowAnimator");
            throw null;
        }
        valueAnimator.pause();
        MultiValueUpdateListener multiValueUpdateListener = this.widgetEnterUpdateListener;
        if (multiValueUpdateListener == null) {
            k.Z("widgetEnterUpdateListener");
            throw null;
        }
        MultiValueUpdateListener.onCancel$default(multiValueUpdateListener, j10, false, 2, null);
        this.cancelAnimator = new AnimatorSet();
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(j10);
        ValueAnimator valueAnimator2 = this.appWindowAnimator;
        if (valueAnimator2 == null) {
            k.Z("appWindowAnimator");
            throw null;
        }
        valueAnimatorOfFloat.setInterpolator(valueAnimator2.getInterpolator());
        MultiValueUpdateListener multiValueUpdateListener2 = this.widgetEnterUpdateListener;
        if (multiValueUpdateListener2 == null) {
            k.Z("widgetEnterUpdateListener");
            throw null;
        }
        valueAnimatorOfFloat.addUpdateListener(multiValueUpdateListener2);
        valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.transition.delegate.AppWidgetLaunchAnimationDelegate.playCancelAnimation.1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animation");
                ValueAnimator valueAnimator3 = AppWidgetLaunchAnimationDelegate.this.appWindowAnimator;
                if (valueAnimator3 != null) {
                    valueAnimator3.cancel();
                } else {
                    k.Z("appWindowAnimator");
                    throw null;
                }
            }
        });
        AnimatorSet animatorSet = this.cancelAnimator;
        if (animatorSet == null) {
            k.Z("cancelAnimator");
            throw null;
        }
        animatorSet.play(valueAnimatorOfFloat);
        ContentsAnimator.create$default(getContentsAnimator(), this.screenMgr, ContentsAnimation.Type.AppClose, j10, null, 8, null).start();
        Rect rect = new Rect();
        View view = this.rootView;
        if (view == null) {
            k.Z("rootView");
            throw null;
        }
        view.getLocalVisibleRect(rect);
        WallpaperAnimator.closeStart$default(getWallpaperAnimator(), rect, j10, WALLPAPER_KEY_SCALE_INTERPOLATION, false, 8, null);
        valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.transition.delegate.AppWidgetLaunchAnimationDelegate.playCancelAnimation.2
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animation");
                ValueAnimator valueAnimator3 = AppWidgetLaunchAnimationDelegate.this.appWindowAnimator;
                if (valueAnimator3 == null) {
                    k.Z("appWindowAnimator");
                    throw null;
                }
                valueAnimator3.cancel();
                AnimatorSet animatorSet2 = AppWidgetLaunchAnimationDelegate.this.animSet;
                if (animatorSet2 != null) {
                    animatorSet2.cancel();
                } else {
                    k.Z("animSet");
                    throw null;
                }
            }
        });
        AnimatorSet animatorSet2 = this.cancelAnimator;
        if (animatorSet2 != null) {
            animatorSet2.start();
        } else {
            k.Z("cancelAnimator");
            throw null;
        }
    }

    private final void prepareCancelRunnable() {
        AnimatorSet animatorSet = this.animSet;
        if (animatorSet == null) {
            k.Z("animSet");
            throw null;
        }
        long j10 = 2;
        long totalDuration = animatorSet.getTotalDuration() / j10;
        this.cancelRunnable = new c(this, totalDuration, totalDuration / j10, 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void prepareCancelRunnable$lambda$2(AppWidgetLaunchAnimationDelegate appWidgetLaunchAnimationDelegate, long j10, long j11) {
        k.m(appWidgetLaunchAnimationDelegate, "this$0");
        AnimatorSet animatorSet = appWidgetLaunchAnimationDelegate.animSet;
        if (animatorSet == null) {
            k.Z("animSet");
            throw null;
        }
        long currentPlayTime = animatorSet.getCurrentPlayTime();
        LogTagBuildersKt.info(appWidgetLaunchAnimationDelegate, "Run cancelRunnable - elapsed:" + currentPlayTime + ", min:" + j10 + ", additional:" + j11);
        if (currentPlayTime != 0) {
            AnimatorSet animatorSet2 = appWidgetLaunchAnimationDelegate.animSet;
            if (animatorSet2 == null) {
                k.Z("animSet");
                throw null;
            }
            if (animatorSet2.isRunning()) {
                long j12 = currentPlayTime + j11;
                if (j12 < j10) {
                    new Handler(Looper.getMainLooper()).postDelayed(new c(appWidgetLaunchAnimationDelegate, j10, j11, 1), j10 - currentPlayTime);
                } else {
                    appWidgetLaunchAnimationDelegate.playCancelAnimation(j12);
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void prepareCancelRunnable$lambda$2$lambda$1(AppWidgetLaunchAnimationDelegate appWidgetLaunchAnimationDelegate, long j10, long j11) {
        k.m(appWidgetLaunchAnimationDelegate, "this$0");
        appWidgetLaunchAnimationDelegate.playCancelAnimation(j10 + j11);
    }

    private final void setId(int i6) {
        this.id$delegate.setValue(this, $$delegatedProperties[2], Integer.valueOf(i6));
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public void destroy() {
        ShellAnimationDelegate.DefaultImpls.destroy(this);
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public void endAnimation() {
        if (this.appWindowAnimator == null) {
            LogTagBuildersKt.info(this, "endAnimation return by anim is not initialized");
            return;
        }
        LogTagBuildersKt.info(this, "endAnimation");
        ValueAnimator valueAnimator = this.appWindowAnimator;
        if (valueAnimator == null) {
            k.Z("appWindowAnimator");
            throw null;
        }
        valueAnimator.end();
        AnimatorSet animatorSet = this.animSet;
        if (animatorSet != null) {
            animatorSet.end();
        } else {
            k.Z("animSet");
            throw null;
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
    public f getProgress() {
        return ShellAnimationDelegate.DefaultImpls.getProgress(this);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate, com.android.systemui.animation.RemoteAnimationDelegate
    public void onAnimationCancelled() {
        ShellAnimationDelegate.DefaultImpls.onAnimationCancelled(this);
        RunnableList runnableList = this.endCallback;
        if (runnableList != null) {
            runnableList.executeAllAndDestroy();
        }
        endAnimation();
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public void playAppEnterCancelRunnable() {
        LogTagBuildersKt.info(this, "playAppEnterCancelRunnable");
        Handler handler = new Handler(Looper.getMainLooper());
        Runnable runnable = this.cancelRunnable;
        if (runnable != null) {
            handler.postAtFrontOfQueue(runnable);
        } else {
            k.Z("cancelRunnable");
            throw null;
        }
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
    public void setInfo(ShellTransition.Info info, LinkedHashMap<Integer, f> linkedHashMap, RunnableList runnableList) {
        k.m(info, "info");
        setId(info.getId());
        this.target = info.getTargetView();
        View rootView = info.getTargetView().getRootView();
        k.l(rootView, "info.targetView.rootView");
        this.rootView = rootView;
        this.taskStartParams = linkedHashMap;
        this.endCallback = runnableList;
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public AnimatorSet getCurrentShellAnimator(RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, RectF rectF, RectF rectF2, float f10, boolean z2, boolean z3) {
        return ShellAnimationDelegate.DefaultImpls.getCurrentShellAnimator(this, remoteAnimationTargetArr, remoteAnimationTargetArr2, remoteAnimationTargetArr3, rectF, rectF2, f10, z2, z3);
    }

    @Override // com.android.systemui.animation.RemoteAnimationDelegate
    public void onAnimationStart(int i6, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, AnimationResult animationResult) {
        C02361 c02361;
        LogTagBuildersKt.info(this, "onAnimationStart");
        AnimatorSet animatorSet = new AnimatorSet();
        this.animSet = animatorSet;
        composeWidgetLaunchAnimator(animatorSet, remoteAnimationTargetArr, remoteAnimationTargetArr2, remoteAnimationTargetArr3);
        JankWrapper jankWrapper = JankWrapper.INSTANCE;
        AnimatorSet animatorSet2 = this.animSet;
        if (animatorSet2 == null) {
            k.Z("animSet");
            throw null;
        }
        JankWrapper.CUJ cuj = JankWrapper.CUJ.APP_LAUNCH_FROM_WIDGET;
        View view = this.rootView;
        if (view == null) {
            k.Z("rootView");
            throw null;
        }
        JankWrapper.addCujInstrumentation$default(jankWrapper, animatorSet2, cuj, view, null, 8, null);
        if (animationResult != null) {
            AnimatorSet animatorSet3 = this.animSet;
            if (animatorSet3 == null) {
                k.Z("animSet");
                throw null;
            }
            View view2 = this.target;
            if (view2 == null) {
                k.Z("target");
                throw null;
            }
            Context context = view2.getContext();
            if (this.endCallback == null) {
                c02361 = null;
            } else {
                RunnableList runnableList = this.endCallback;
                k.j(runnableList);
                c02361 = new C02361(runnableList);
            }
            animationResult.setAnimation(animatorSet3, context, c02361 != null ? new b(c02361, 1) : null, false);
        }
    }
}
