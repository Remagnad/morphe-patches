package com.honeyspace.transition.delegate;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.app.WindowConfiguration;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.Matrix;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.os.UserHandle;
import android.view.RemoteAnimationTarget;
import android.view.SurfaceControl;
import android.view.View;
import android.view.animation.Interpolator;
import android.view.animation.PathInterpolator;
import android.window.PictureInPictureSurfaceTransaction;
import bn.o;
import com.android.systemui.shared.launcher.TaskInfoCompat;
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
import com.honeyspace.transition.floating.FloatingIconView;
import com.honeyspace.transition.remote.RemoteAnimationTargets;
import com.honeyspace.transition.utils.MultiValueUpdateListener;
import com.honeyspace.transition.utils.RunnableList;
import com.honeyspace.transition.utils.SurfaceTransaction;
import com.honeyspace.transition.utils.SurfaceTransactionApplier;
import com.honeyspace.transition.utils.TransitionUtils;
import f.e;
import gi.k;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.Map;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.j;
import kotlin.jvm.internal.m;
import kotlin.jvm.internal.s;
import mm.f;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class AppLaunchAnimationDelegate implements ShellAnimationDelegate, LogTag {
    static final /* synthetic */ o[] $$delegatedProperties;
    private static final float APP_LAUNCH_PERFORMANCE_PRE_SCALED_DIFF_RATIO = 0.01f;
    private static final float AVOID_ANTI_ALIAS_WHITE_BORDER = 1.0f;
    public static final Companion Companion;
    private static final String FOLDER = "FOLDER";
    private static final String HOME = "HOME";
    private static final PathInterpolator WALLPAPER_KEY_SCALE_INTERPOLATION;
    private AnimatorSet animSet;
    private MultiValueUpdateListener appEnterUpdateListener;
    private ValueAnimator appWindowAnimator;
    private CancelAnimationDelegate cancelAnimationDelegate;
    private AnimatorSet cancelAnimator;
    private Runnable cancelRunnable;
    private final Map contentsAnimator$delegate;
    private final Context context;
    private RunnableList endCallback;
    private Drawable icon;
    private int iconSize;
    private final xm.d id$delegate;
    private Intent intent;
    private String openState;
    private View rootView;
    private final HoneyScreenManager screenMgr;
    private final String tag;
    private View target;
    private LinkedHashMap<Integer, f> taskStartParams;
    private final AppTransitionParams.TransitionParams transitionParams;
    private UserHandle user;
    private final Map wallpaperAnimator$delegate;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.delegate.AppLaunchAnimationDelegate$onAnimationStart$1, reason: invalid class name and case insensitive filesystem */
    public /* synthetic */ class C02351 extends j implements um.a {
        public C02351(Object obj) {
            super(0, obj, RunnableList.class, "executeAllAndDestroy", "executeAllAndDestroy()V");
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m137invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m137invoke() {
            ((RunnableList) this.receiver).executeAllAndDestroy();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.delegate.AppLaunchAnimationDelegate$playCancelAnimation$2, reason: invalid class name */
    public static final class AnonymousClass2 extends AnimatorListenerAdapter {
        final /* synthetic */ AnimatorSet $anim;

        public AnonymousClass2(AnimatorSet animatorSet) {
            this.$anim = animatorSet;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onAnimationStart$lambda$0(AppLaunchAnimationDelegate appLaunchAnimationDelegate, AnimatorSet animatorSet) {
            k.m(appLaunchAnimationDelegate, "this$0");
            k.m(animatorSet, "$anim");
            ValueAnimator valueAnimator = appLaunchAnimationDelegate.appWindowAnimator;
            if (valueAnimator == null) {
                k.Z("appWindowAnimator");
                throw null;
            }
            valueAnimator.cancel();
            animatorSet.cancel();
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(Animator animator) {
            k.m(animator, "animation");
            LogTagBuildersKt.info(AppLaunchAnimationDelegate.this, "playCancelAnimation start by gesture");
            MultiValueUpdateListener multiValueUpdateListener = AppLaunchAnimationDelegate.this.appEnterUpdateListener;
            if (multiValueUpdateListener == null) {
                k.Z("appEnterUpdateListener");
                throw null;
            }
            FloatingIconView floatingIconView = multiValueUpdateListener.getFloatingIconView();
            if (floatingIconView != null) {
                floatingIconView.setAlpha(0.0f);
            }
            MultiValueUpdateListener multiValueUpdateListener2 = AppLaunchAnimationDelegate.this.appEnterUpdateListener;
            if (multiValueUpdateListener2 == null) {
                k.Z("appEnterUpdateListener");
                throw null;
            }
            FloatingIconView floatingIconView2 = multiValueUpdateListener2.getFloatingIconView();
            if (floatingIconView2 != null) {
                floatingIconView2.fastFinish();
            }
            CancelAnimationDelegate cancelAnimationDelegate = AppLaunchAnimationDelegate.this.cancelAnimationDelegate;
            if (cancelAnimationDelegate == null) {
                k.Z("cancelAnimationDelegate");
                throw null;
            }
            View view = AppLaunchAnimationDelegate.this.rootView;
            if (view == null) {
                k.Z("rootView");
                throw null;
            }
            RemoteAnimationTarget[] appTargetsByGesture = AppLaunchAnimationDelegate.this.getAppTargetsByGesture();
            RemoteAnimationTarget[] wallpaperTargetsByGesture = AppLaunchAnimationDelegate.this.getWallpaperTargetsByGesture();
            MultiValueUpdateListener multiValueUpdateListener3 = AppLaunchAnimationDelegate.this.appEnterUpdateListener;
            if (multiValueUpdateListener3 == null) {
                k.Z("appEnterUpdateListener");
                throw null;
            }
            RectF currentRect = multiValueUpdateListener3.getCurrentRect();
            MultiValueUpdateListener multiValueUpdateListener4 = AppLaunchAnimationDelegate.this.appEnterUpdateListener;
            if (multiValueUpdateListener4 == null) {
                k.Z("appEnterUpdateListener");
                throw null;
            }
            cancelAnimationDelegate.startCancelAnimation(view, appTargetsByGesture, wallpaperTargetsByGesture, currentRect, multiValueUpdateListener4.getCornerRadius(), new e(20, AppLaunchAnimationDelegate.this, this.$anim));
        }
    }

    static {
        s sVar = new s(AppLaunchAnimationDelegate.class, "contentsAnimator", "getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;", 0);
        a0.f16605a.getClass();
        $$delegatedProperties = new o[]{sVar, new s(AppLaunchAnimationDelegate.class, "wallpaperAnimator", "getWallpaperAnimator()Lcom/honeyspace/transition/anim/WallpaperAnimator;", 0), new m(AppLaunchAnimationDelegate.class, "id", "getId()I")};
        Companion = new Companion(null);
        WALLPAPER_KEY_SCALE_INTERPOLATION = new PathInterpolator(0.22f, 0.25f, 0.0f, 1.0f);
    }

    public AppLaunchAnimationDelegate(Context context, HoneyScreenManager honeyScreenManager, AppTransitionParams.TransitionParams transitionParams, Map<String, ? extends BaseAppTransition> map) {
        k.m(context, "context");
        k.m(honeyScreenManager, "screenMgr");
        k.m(transitionParams, "transitionParams");
        k.m(map, "transitions");
        this.context = context;
        this.screenMgr = honeyScreenManager;
        this.transitionParams = transitionParams;
        this.tag = "AppLaunchAnimationDelegate";
        this.contentsAnimator$delegate = map;
        this.wallpaperAnimator$delegate = map;
        this.id$delegate = new xm.a();
    }

    private final void composeIconLaunchAnimator(AnimatorSet animatorSet, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, boolean z2) {
        LogTagBuildersKt.info(this, "composeIconLaunchAnimator");
        boolean zAreAllTargetsTranslucent$default = TransitionUtils.Companion.areAllTargetsTranslucent$default(TransitionUtils.Companion, remoteAnimationTargetArr, 0, 2, null);
        ValueAnimator openingWindowAnimators = getOpeningWindowAnimators(remoteAnimationTargetArr, remoteAnimationTargetArr2, remoteAnimationTargetArr3, zAreAllTargetsTranslucent$default);
        this.appWindowAnimator = openingWindowAnimators;
        if (openingWindowAnimators == null) {
            k.Z("appWindowAnimator");
            throw null;
        }
        animatorSet.play(openingWindowAnimators);
        if (z2 && !zAreAllTargetsTranslucent$default) {
            ContentsAnimator.create$default(getContentsAnimator(), this.screenMgr, ContentsAnimation.Type.AppLaunch, this.transitionParams.getAPP_OPEN_APP_ENTER_SCALE_DURATION_MS(), null, 8, null).start();
        }
        if (this.transitionParams.getWallpaperScaleAnimEnabled() && !zAreAllTargetsTranslucent$default) {
            Rect rect = new Rect();
            View view = this.rootView;
            if (view == null) {
                k.Z("rootView");
                throw null;
            }
            view.getLocalVisibleRect(rect);
            WallpaperAnimator.openStart$default(getWallpaperAnimator(), rect, this.transitionParams.getAPP_OPEN_APP_ENTER_SCALE_DURATION_MS(), null, 4, null);
        }
        prepareCancelRunnable(animatorSet);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final RemoteAnimationTarget[] getAppTargetsByGesture() {
        AppLaunchAnimationDelegate appLaunchAnimationDelegate = this;
        MultiValueUpdateListener multiValueUpdateListener = appLaunchAnimationDelegate.appEnterUpdateListener;
        String str = "appEnterUpdateListener";
        if (multiValueUpdateListener == null) {
            k.Z("appEnterUpdateListener");
            throw null;
        }
        RemoteAnimationTarget[] appTargets = multiValueUpdateListener.getAppTargets();
        ArrayList arrayList = new ArrayList();
        int length = appTargets.length;
        int i6 = 0;
        while (i6 < length) {
            RemoteAnimationTarget remoteAnimationTarget = appTargets[i6];
            int i10 = remoteAnimationTarget.taskId;
            int i11 = remoteAnimationTarget.mode == 0 ? 1 : 0;
            SurfaceControl surfaceControl = remoteAnimationTarget.leash;
            boolean z2 = remoteAnimationTarget.isTranslucent;
            Rect rect = remoteAnimationTarget.clipRect;
            Rect rect2 = remoteAnimationTarget.contentInsets;
            int i12 = remoteAnimationTarget.prefixOrderIndex;
            Point point = remoteAnimationTarget.position;
            RemoteAnimationTarget[] remoteAnimationTargetArr = appTargets;
            Rect rect3 = remoteAnimationTarget.localBounds;
            int i13 = length;
            Rect rect4 = remoteAnimationTarget.screenSpaceBounds;
            String str2 = str;
            WindowConfiguration windowConfiguration = remoteAnimationTarget.windowConfiguration;
            int i14 = i6;
            boolean z3 = remoteAnimationTarget.isNotInRecents;
            ArrayList arrayList2 = arrayList;
            SurfaceControl surfaceControl2 = remoteAnimationTarget.startLeash;
            MultiValueUpdateListener multiValueUpdateListener2 = appLaunchAnimationDelegate.appEnterUpdateListener;
            if (multiValueUpdateListener2 == null) {
                k.Z(str2);
                throw null;
            }
            RectF currentRect = multiValueUpdateListener2.getCurrentRect();
            Rect rect5 = new Rect();
            currentRect.roundOut(rect5);
            arrayList2.add(new RemoteAnimationTarget(i10, i11, surfaceControl, z2, rect, rect2, i12, point, rect3, rect4, windowConfiguration, z3, surfaceControl2, rect5, remoteAnimationTarget.taskInfo, remoteAnimationTarget.allowEnterPip, remoteAnimationTarget.windowType));
            i6 = i14 + 1;
            arrayList = arrayList2;
            appTargets = remoteAnimationTargetArr;
            length = i13;
            str = str2;
            appLaunchAnimationDelegate = this;
        }
        ArrayList arrayList3 = arrayList;
        Object[] array = arrayList3.toArray(new RemoteAnimationTarget[arrayList3.size()]);
        k.l(array, "appTargets.toArray(arrayOfNulls(appTargets.size))");
        return (RemoteAnimationTarget[]) array;
    }

    private final ContentsAnimator getContentsAnimator() {
        return (ContentsAnimator) zn.a.y(this.contentsAnimator$delegate, $$delegatedProperties[0].getName());
    }

    private final String getCurrentState() {
        return this.screenMgr.isOpenFolderMode() ? FOLDER : this.screenMgr.getCurrentHoneyScreen().name();
    }

    private final float getEndRadius(float f10) {
        View view = this.target;
        if (view != null) {
            float windowCornerRadius = QuickStepContract.getWindowCornerRadius(view.getContext());
            return (windowCornerRadius > 0.0f ? 1 : (windowCornerRadius == 0.0f ? 0 : -1)) == 0 ? (this.transitionParams.getAPP_OPEN_APP_ENTER_RADIUS_TO() * f10) / this.transitionParams.getAPP_RADIUS_STANDARD_WIDTH() : windowCornerRadius;
        }
        k.Z("target");
        throw null;
    }

    private final int getId() {
        return ((Number) this.id$delegate.getValue(this, $$delegatedProperties[2])).intValue();
    }

    private final MultiValueUpdateListener getMultiValueUpdateListener(RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, SurfaceTransactionApplier surfaceTransactionApplier, Rect rect, RectF rectF, FloatingIconView floatingIconView, boolean z2) {
        float fMin = Math.min(rect.height(), rect.width());
        return new MultiValueUpdateListener(floatingIconView, Math.max(fMin / rectF.width(), fMin / rectF.height()), (this.transitionParams.getAPP_OPEN_APP_ENTER_RADIUS_FROM() * fMin) / this.transitionParams.getAPP_RADIUS_STANDARD_WIDTH(), getEndRadius(fMin), rect, rectF, fMin, remoteAnimationTargetArr, surfaceTransactionApplier, z2, remoteAnimationTargetArr2) { // from class: com.honeyspace.transition.delegate.AppLaunchAnimationDelegate.getMultiValueUpdateListener.1
            final /* synthetic */ RemoteAnimationTarget[] $appTargets;
            final /* synthetic */ float $finalWindowRadius;
            final /* synthetic */ FloatingIconView $floatingView;
            final /* synthetic */ float $initialWindowRadius;
            final /* synthetic */ boolean $isTranslucent;
            final /* synthetic */ RectF $launcherIconBounds;
            final /* synthetic */ float $smallestSize;
            final /* synthetic */ SurfaceTransactionApplier $surfaceApplier;
            final /* synthetic */ RemoteAnimationTarget[] $wallpapers;
            final /* synthetic */ Rect $windowTargetBounds;
            private boolean cancelWithoutFiv;
            private float cancelledRadius;
            private final Rect crop;
            private MultiValueUpdateListener.FloatProp croppedSize;
            private float endCrop;
            private final RectF floatingIconBounds;
            private MultiValueUpdateListener.FloatProp iconAlpha;
            private float iconHeight;
            private MultiValueUpdateListener.FloatProp iconScale;
            private float iconWidth;
            private final boolean isAdaptiveAnim;
            private boolean isCancelAnim;
            private boolean isLandscape;
            private float mCropRatio;
            private final Matrix matrix;
            public MultiValueUpdateListener.FloatProp otherWindowScale;
            private float pivotX;
            private float pivotY;
            private float scale;
            private final long scaleDuration;
            private Interpolator scaleInterpolator;
            private float startCrop;
            private MultiValueUpdateListener.FloatProp wallpaperScale;
            private MultiValueUpdateListener.FloatProp windowAlpha;
            private int windowHeight;
            private MultiValueUpdateListener.FloatProp windowRadius;
            private MultiValueUpdateListener.FloatProp windowScale;
            private int windowWidth;

            {
                this.$floatingView = floatingIconView;
                this.$initialWindowRadius = f;
                this.$finalWindowRadius = f;
                this.$windowTargetBounds = rect;
                this.$launcherIconBounds = rectF;
                this.$smallestSize = fMin;
                this.$appTargets = remoteAnimationTargetArr;
                this.$surfaceApplier = surfaceTransactionApplier;
                this.$isTranslucent = z2;
                this.$wallpapers = remoteAnimationTargetArr2;
                boolean z3 = AppLaunchAnimationDelegate.this.transitionParams.getAppAdaptiveIconAnimEnabled() && (floatingIconView.isAdaptiveAnim() || floatingIconView.isFakeAdaptiveAnimAllowed());
                this.isAdaptiveAnim = z3;
                this.crop = new Rect();
                this.matrix = new Matrix();
                this.floatingIconBounds = new RectF();
                View view = AppLaunchAnimationDelegate.this.target;
                if (view == null) {
                    k.Z("target");
                    throw null;
                }
                this.isLandscape = view.getContext().getResources().getConfiguration().orientation == 2;
                initCropVariables();
                setPivotXY();
                long app_open_app_enter_scale_for_adaptive_duration_ms = z3 ? AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_ENTER_SCALE_FOR_ADAPTIVE_DURATION_MS() : AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_ENTER_SCALE_DURATION_MS();
                this.scaleDuration = app_open_app_enter_scale_for_adaptive_duration_ms;
                this.scaleInterpolator = z3 ? AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_ENTER_SCALE_FOR_ADAPTIVE_INTERPOLATOR() : AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_ENTER_SCALE_INTERPOLATOR();
                this.iconAlpha = new MultiValueUpdateListener.FloatProp(this, AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_HOME_EXIT_ICON_ALPHA_FROM(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_HOME_EXIT_ICON_ALPHA_TO(), 0L, AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_HOME_EXIT_ICON_ALPHA_DURATION_MS(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_HOME_EXIT_ICON_ALPHA_INTERPOLATOR());
                this.iconScale = new MultiValueUpdateListener.FloatProp(this, 1.0f, f, 0L, app_open_app_enter_scale_for_adaptive_duration_ms, this.scaleInterpolator);
                this.windowScale = new MultiValueUpdateListener.FloatProp(this, AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_WINDOW_ENTER_SCALE_FROM(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_WINDOW_ENTER_SCALE_TO(), 0L, app_open_app_enter_scale_for_adaptive_duration_ms, this.scaleInterpolator);
                this.wallpaperScale = new MultiValueUpdateListener.FloatProp(this, AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_WALLPAPER_EXIT_SCALE_FROM(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_WALLPAPER_EXIT_SCALE_TO(), 0L, AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_WALLPAPER_EXIT_SCALE_DURATION_MS(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_WALLPAPER_EXIT_SCALE_INTERPOLATOR());
                if (z3) {
                    this.croppedSize = new MultiValueUpdateListener.FloatProp(this, this.startCrop, this.endCrop, AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_START_DELAY_MS(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_DURATION_MS(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_INTERPOLATOR());
                    this.windowRadius = new MultiValueUpdateListener.FloatProp(this, f, f, AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_START_DELAY_MS(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_DURATION_MS(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_INTERPOLATOR());
                    this.windowAlpha = new MultiValueUpdateListener.FloatProp(this, AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_FROM(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_TO(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_START_DELAY_MS(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_DURATION_MS(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_INTERPOLATOR());
                } else {
                    this.croppedSize = new MultiValueUpdateListener.FloatProp(this, this.startCrop, this.endCrop, AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_ENTER_CROP_START_DELAY_MS(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_ENTER_CROP_DURATION_MS(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_ENTER_CROP_INTERPOLATOR());
                    this.windowRadius = new MultiValueUpdateListener.FloatProp(this, f, f, AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_ENTER_RADIUS_START_DELAY_MS(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_ENTER_RADIUS_DURATION_MS(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_ENTER_RADIUS_INTERPOLATOR());
                    this.windowAlpha = new MultiValueUpdateListener.FloatProp(this, AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_ENTER_ALPHA_FROM(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_ENTER_ALPHA_TO(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_ENTER_ALPHA_START_DELAY_MS(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_ENTER_ALPHA_DURATION_MS(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_OPEN_APP_ENTER_ALPHA_INTERPOLATOR());
                }
            }

            private final float getFloatingIconAlpha(boolean z3) {
                if (this.cancelWithoutFiv || this.$isTranslucent) {
                    return 0.0f;
                }
                if (!this.isAdaptiveAnim || z3) {
                    return this.iconAlpha.getValue();
                }
                return 1.0f;
            }

            private final void initCancelCropVariables() {
                if (this.isLandscape) {
                    this.startCrop = this.$windowTargetBounds.width();
                    this.endCrop = this.$windowTargetBounds.height();
                    this.mCropRatio = this.$launcherIconBounds.centerX() / this.$windowTargetBounds.width();
                } else {
                    this.startCrop = this.$windowTargetBounds.height();
                    this.endCrop = this.$windowTargetBounds.width();
                    this.mCropRatio = this.$launcherIconBounds.centerY() / this.$windowTargetBounds.height();
                }
            }

            private final void initCropVariables() {
                if (this.isLandscape) {
                    this.startCrop = this.$windowTargetBounds.height();
                    this.endCrop = this.$windowTargetBounds.width();
                    this.mCropRatio = this.$launcherIconBounds.centerX() / this.$windowTargetBounds.width();
                } else {
                    this.startCrop = this.$windowTargetBounds.width();
                    this.endCrop = this.$windowTargetBounds.height();
                    this.mCropRatio = this.$launcherIconBounds.centerY() / this.$windowTargetBounds.height();
                }
            }

            private final void setCropForTarget() {
                int iHeight;
                int iWidth = 0;
                if (this.isLandscape) {
                    iWidth = (int) ((this.$windowTargetBounds.width() - this.windowWidth) * this.mCropRatio);
                    iHeight = 0;
                } else {
                    iHeight = (int) ((this.$windowTargetBounds.height() - this.windowHeight) * this.mCropRatio);
                }
                this.crop.set(iWidth, iHeight, this.windowWidth + iWidth, this.windowHeight + iHeight);
            }

            private final void setIconWidthAndHeight() {
                this.iconWidth = this.iconScale.getValue() * this.$launcherIconBounds.width();
                this.iconHeight = this.iconScale.getValue() * this.$launcherIconBounds.height();
            }

            private final void setPivotXY() {
                float fWidth = this.$launcherIconBounds.width() / this.$smallestSize;
                float f10 = this.isCancelAnim ? this.endCrop : this.startCrop;
                float fWidth2 = (this.$windowTargetBounds.width() - f10) * this.mCropRatio * fWidth;
                float fHeight = (this.$windowTargetBounds.height() - f10) * this.mCropRatio * fWidth;
                RectF rectF2 = this.$launcherIconBounds;
                float f11 = rectF2.left - fWidth2;
                float f12 = 1 - fWidth;
                this.pivotX = f11 / f12;
                this.pivotY = (rectF2.top - fHeight) / f12;
            }

            private final void setScaleForAppWindow() {
                this.scale = Math.min(1.0f, Math.max(this.iconWidth / this.windowWidth, this.iconHeight / this.windowHeight));
            }

            private final void setViewWidthAndHeight() {
                setIconWidthAndHeight();
                setWindowWidthAndHeight();
            }

            private final void setWindowWidthAndHeight() {
                if (this.isLandscape) {
                    this.windowWidth = (int) this.croppedSize.getValue();
                    this.windowHeight = this.$windowTargetBounds.height();
                } else {
                    this.windowWidth = this.$windowTargetBounds.width();
                    this.windowHeight = (int) this.croppedSize.getValue();
                }
            }

            private final RectF updateFloatingIconBounds() {
                RectF rectF2 = this.floatingIconBounds;
                float f10 = rectF2.left;
                Rect rect2 = this.crop;
                float f11 = rect2.left;
                float f12 = this.scale;
                float f13 = (f11 * f12) + f10;
                rectF2.left = f13;
                float f14 = (rect2.top * f12) + rectF2.top;
                rectF2.top = f14;
                rectF2.bottom = (this.windowHeight * f12) + f14;
                rectF2.right = (this.windowWidth * f12) + f13;
                RectF rectF3 = new RectF(rectF2);
                rectF3.inset(1.0f, 1.0f);
                return rectF3;
            }

            @Override // com.honeyspace.transition.utils.MultiValueUpdateListener
            public RemoteAnimationTarget[] getAppTargets() {
                return this.$appTargets;
            }

            @Override // com.honeyspace.transition.utils.MultiValueUpdateListener
            public float getCornerRadius() {
                return this.windowRadius.getValue();
            }

            public final MultiValueUpdateListener.FloatProp getCroppedSize() {
                return this.croppedSize;
            }

            @Override // com.honeyspace.transition.utils.MultiValueUpdateListener
            public RectF getCurrentRect() {
                return this.floatingIconBounds;
            }

            public final RectF getFloatingIconBounds() {
                return this.floatingIconBounds;
            }

            @Override // com.honeyspace.transition.utils.MultiValueUpdateListener
            public FloatingIconView getFloatingIconView() {
                return this.$floatingView;
            }

            public final MultiValueUpdateListener.FloatProp getIconAlpha() {
                return this.iconAlpha;
            }

            public final MultiValueUpdateListener.FloatProp getIconScale() {
                return this.iconScale;
            }

            public final Matrix getMatrix() {
                return this.matrix;
            }

            public final MultiValueUpdateListener.FloatProp getOtherWindowScale() {
                MultiValueUpdateListener.FloatProp floatProp = this.otherWindowScale;
                if (floatProp != null) {
                    return floatProp;
                }
                k.Z("otherWindowScale");
                throw null;
            }

            public final long getScaleDuration() {
                return this.scaleDuration;
            }

            public final Interpolator getScaleInterpolator() {
                return this.scaleInterpolator;
            }

            public final MultiValueUpdateListener.FloatProp getWallpaperScale() {
                return this.wallpaperScale;
            }

            @Override // com.honeyspace.transition.utils.MultiValueUpdateListener
            public RemoteAnimationTarget[] getWallpaperTargets() {
                if (!AppLaunchAnimationDelegate.this.transitionParams.getWallpaperScaleAnimEnabled() || this.$isTranslucent) {
                    return null;
                }
                return this.$wallpapers;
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
            public void onCancel(long j10, boolean z3) {
                this.isCancelAnim = true;
                if (z3) {
                    this.cancelWithoutFiv = true;
                }
                initCancelCropVariables();
                this.cancelledRadius = this.windowRadius.getValue();
                this.scaleInterpolator = AppLaunchAnimationDelegate.this.transitionParams.getAPP_CLOSE_APP_EXIT_SCALE_FOR_ADAPTIVE_INTERPOLATOR();
                this.iconAlpha = new MultiValueUpdateListener.FloatProp(this, this.iconAlpha.getValue(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_TO(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_START_DELAY_MS(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_DURATION_MS(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_CLOSE_HOME_ENTER_ICON_ALPHA_INTERPOLATOR());
                this.iconScale = new MultiValueUpdateListener.FloatProp(this, this.iconScale.getValue(), 1.0f, 0L, j10, this.scaleInterpolator);
                this.windowScale = new MultiValueUpdateListener.FloatProp(this, this.windowScale.getValue(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_CLOSE_APP_WINDOW_EXIT_SCALE_TO(), 0L, j10, this.scaleInterpolator);
                setOtherWindowScale(new MultiValueUpdateListener.FloatProp(this, AppLaunchAnimationDelegate.this.transitionParams.getAPP_CLOSE_WITHOUT_ICON_SCALE_FROM() * this.scale, AppLaunchAnimationDelegate.this.transitionParams.getAPP_CLOSE_WITHOUT_ICON_SCALE_TO() * this.scale, 0L, j10, this.scaleInterpolator));
                this.wallpaperScale = new MultiValueUpdateListener.FloatProp(this, this.wallpaperScale.getValue(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_CLOSE_WALLPAPER_ENTER_SCALE_TO(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_CLOSE_WALLPAPER_ENTER_SCALE_START_DELAY_MS(), j10, AppLaunchAnimationDelegate.this.transitionParams.getAPP_CLOSE_WALLPAPER_ENTER_SCALE_INTERPOLATOR());
                this.croppedSize = new MultiValueUpdateListener.FloatProp(this, this.croppedSize.getValue(), this.endCrop, AppLaunchAnimationDelegate.this.transitionParams.getAPP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_START_DELAY_MS(), j10, AppLaunchAnimationDelegate.this.transitionParams.getAPP_CLOSE_APP_EXIT_CROP_FOR_ADAPTIVE_INTERPOLATOR());
                this.windowRadius = new MultiValueUpdateListener.FloatProp(this, this.cancelledRadius, this.$initialWindowRadius, AppLaunchAnimationDelegate.this.transitionParams.getAPP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_START_DELAY_MS(), j10, AppLaunchAnimationDelegate.this.transitionParams.getAPP_CLOSE_APP_EXIT_RADIUS_FOR_ADAPTIVE_INTERPOLATOR());
                long j11 = j10 - ((long) 50);
                long j12 = j11 / ((long) 3);
                this.windowAlpha = new MultiValueUpdateListener.FloatProp(this, this.windowAlpha.getValue(), AppLaunchAnimationDelegate.this.transitionParams.getAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_TO(), j12, j11 - j12, AppLaunchAnimationDelegate.this.transitionParams.getAPP_CLOSE_APP_WINDOW_ALPHA_FOR_ADAPTIVE_INTERPOLATOR());
            }

            @Override // com.honeyspace.transition.utils.MultiValueUpdateListener
            public void onUpdate(float f10, boolean z3) {
                boolean zIsTopTransparentActivity;
                float value;
                RectF value2 = this.$floatingView.getFinalPosition().getValue();
                if (this.isCancelAnim && !value2.isEmpty() && !value2.equals(this.$launcherIconBounds)) {
                    this.$launcherIconBounds.set(value2);
                    setPivotXY();
                }
                setViewWidthAndHeight();
                setCropForTarget();
                setScaleForAppWindow();
                SurfaceTransaction surfaceTransaction = new SurfaceTransaction();
                int length = this.$appTargets.length - 1;
                if (length >= 0) {
                    while (true) {
                        int i6 = length - 1;
                        RemoteAnimationTarget remoteAnimationTarget = this.$appTargets[length];
                        SurfaceControl surfaceControl = remoteAnimationTarget.leash;
                        k.l(surfaceControl, "target.leash");
                        SurfaceTransaction.SurfaceProperties surfacePropertiesForSurface = surfaceTransaction.forSurface(surfaceControl);
                        if (remoteAnimationTarget.mode == 0) {
                            if (this.cancelWithoutFiv) {
                                this.matrix.setScale(getOtherWindowScale().getValue(), getOtherWindowScale().getValue(), this.$windowTargetBounds.centerX(), this.$windowTargetBounds.centerY());
                            } else if (AppLaunchAnimationDelegate.this.transitionParams.getFloatingIconViewEnabled()) {
                                Matrix matrix = this.matrix;
                                float f11 = this.scale;
                                matrix.setScale(f11, f11, this.pivotX, this.pivotY);
                                this.matrix.mapRect(this.floatingIconBounds, new RectF(this.$windowTargetBounds));
                            } else {
                                this.matrix.setScale(this.windowScale.getValue(), this.windowScale.getValue(), this.pivotX, this.pivotY);
                            }
                            if (AppLaunchAnimationDelegate.this.transitionParams.getFloatingIconViewEnabled()) {
                                try {
                                    zIsTopTransparentActivity = TaskInfoCompat.isTopTransparentActivity(remoteAnimationTarget.taskInfo);
                                } catch (NoSuchFieldError unused) {
                                    zIsTopTransparentActivity = false;
                                }
                                this.$floatingView.update(getFloatingIconAlpha(zIsTopTransparentActivity), updateFloatingIconBounds(), f10, 0.6f, this.windowRadius.getValue() * this.scale, !this.isCancelAnim);
                            }
                            float value3 = this.windowAlpha.getValue();
                            if (this.cancelWithoutFiv) {
                                value = this.cancelledRadius;
                            } else {
                                value = AppLaunchAnimationDelegate.this.transitionParams.getFloatingIconViewEnabled() ? this.windowRadius.getValue() : this.$finalWindowRadius;
                            }
                            surfacePropertiesForSurface.setMatrix(this.matrix).setWindowCrop((!AppLaunchAnimationDelegate.this.transitionParams.getFloatingIconViewEnabled() || this.cancelWithoutFiv) ? remoteAnimationTarget.screenSpaceBounds : this.crop).setAlpha(value3).setCornerRadius(value);
                            if (remoteAnimationTarget.leash.isValid()) {
                                surfacePropertiesForSurface.setShow();
                            }
                            LogTagBuildersKt.info(AppLaunchAnimationDelegate.this, "window alpha : " + value3 + ", current rect : " + this.floatingIconBounds + ", crop rect : " + this.crop);
                        } else {
                            surfacePropertiesForSurface.setMatrix(new Matrix()).setAlpha(1.0f);
                        }
                        if (i6 < 0) {
                            break;
                        } else {
                            length = i6;
                        }
                    }
                }
                this.$surfaceApplier.scheduleApply(surfaceTransaction);
            }

            public final void setCroppedSize(MultiValueUpdateListener.FloatProp floatProp) {
                k.m(floatProp, "<set-?>");
                this.croppedSize = floatProp;
            }

            public final void setIconAlpha(MultiValueUpdateListener.FloatProp floatProp) {
                k.m(floatProp, "<set-?>");
                this.iconAlpha = floatProp;
            }

            public final void setIconScale(MultiValueUpdateListener.FloatProp floatProp) {
                k.m(floatProp, "<set-?>");
                this.iconScale = floatProp;
            }

            public final void setOtherWindowScale(MultiValueUpdateListener.FloatProp floatProp) {
                k.m(floatProp, "<set-?>");
                this.otherWindowScale = floatProp;
            }

            public final void setScaleInterpolator(Interpolator interpolator) {
                k.m(interpolator, "<set-?>");
                this.scaleInterpolator = interpolator;
            }

            public final void setWallpaperScale(MultiValueUpdateListener.FloatProp floatProp) {
                k.m(floatProp, "<set-?>");
                this.wallpaperScale = floatProp;
            }

            public final void setWindowAlpha(MultiValueUpdateListener.FloatProp floatProp) {
                k.m(floatProp, "<set-?>");
                this.windowAlpha = floatProp;
            }

            public final void setWindowRadius(MultiValueUpdateListener.FloatProp floatProp) {
                k.m(floatProp, "<set-?>");
                this.windowRadius = floatProp;
            }

            public final void setWindowScale(MultiValueUpdateListener.FloatProp floatProp) {
                k.m(floatProp, "<set-?>");
                this.windowScale = floatProp;
            }
        };
    }

    private final ValueAnimator getOpeningWindowAnimators(RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, boolean z2) {
        Rect windowTargetBounds$default = TransitionUtils.Companion.getWindowTargetBounds$default(TransitionUtils.Companion, remoteAnimationTargetArr, 0, 0, true, 4, null);
        RectF rectF = new RectF();
        FloatingIconView.Companion companion = FloatingIconView.Companion;
        View view = this.target;
        if (view == null) {
            k.Z("target");
            throw null;
        }
        Drawable drawable = this.icon;
        int i6 = this.iconSize;
        View view2 = this.rootView;
        if (view2 == null) {
            k.Z("rootView");
            throw null;
        }
        Intent intent = this.intent;
        UserHandle userHandle = this.user;
        if (userHandle == null) {
            k.Z("user");
            throw null;
        }
        FloatingIconView floatingIconView = companion.getFloatingIconView(view, drawable, i6, view2, intent, userHandle, !z2, rectF, true, (AppTransitionParams.TransitionParams.FLAG_ALPHA & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? false : false);
        final RemoteAnimationTargets remoteAnimationTargets = new RemoteAnimationTargets(remoteAnimationTargetArr, remoteAnimationTargetArr2, remoteAnimationTargetArr3, 0);
        SurfaceTransactionApplier surfaceTransactionApplier = new SurfaceTransactionApplier(floatingIconView);
        remoteAnimationTargets.addReleaseCheck(surfaceTransactionApplier);
        int[] iArr = new int[2];
        View view3 = this.rootView;
        if (view3 == null) {
            k.Z("rootView");
            throw null;
        }
        view3.getLocationOnScreen(iArr);
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(this.transitionParams.getAPP_OPEN_APP_ENTER_SCALE_DURATION_MS());
        valueAnimatorOfFloat.setInterpolator(AppTransitionParams.TransitionParams.Companion.getLINEAR());
        valueAnimatorOfFloat.addListener(floatingIconView);
        valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.transition.delegate.AppLaunchAnimationDelegate.getOpeningWindowAnimators.1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animation");
                LogTagBuildersKt.info(AppLaunchAnimationDelegate.this, "[AppLaunch] END");
                remoteAnimationTargets.release();
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                k.m(animator, "animation");
                LogTagBuildersKt.info(AppLaunchAnimationDelegate.this, "[AppLaunch] START");
            }
        });
        float fWidth = rectF.width() * 0.01f;
        rectF.left -= fWidth;
        rectF.top -= fWidth;
        rectF.right += fWidth;
        rectF.bottom += fWidth;
        if (remoteAnimationTargetArr != null) {
            MultiValueUpdateListener multiValueUpdateListener = getMultiValueUpdateListener(remoteAnimationTargetArr, remoteAnimationTargetArr2, surfaceTransactionApplier, windowTargetBounds$default, rectF, floatingIconView, z2);
            valueAnimatorOfFloat.addUpdateListener(multiValueUpdateListener);
            multiValueUpdateListener.onUpdate(0.0f, true);
            this.appEnterUpdateListener = multiValueUpdateListener;
        }
        return valueAnimatorOfFloat;
    }

    private final WallpaperAnimator getWallpaperAnimator() {
        return (WallpaperAnimator) zn.a.y(this.wallpaperAnimator$delegate, $$delegatedProperties[1].getName());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final RemoteAnimationTarget[] getWallpaperTargetsByGesture() {
        MultiValueUpdateListener multiValueUpdateListener = this.appEnterUpdateListener;
        if (multiValueUpdateListener != null) {
            return multiValueUpdateListener.getWallpaperTargets();
        }
        k.Z("appEnterUpdateListener");
        throw null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onAnimationStart$lambda$0(bn.f fVar) {
        ((um.a) fVar).mo181invoke();
    }

    /* JADX WARN: Code duplicated, block: B:20:0x003b  */
    private final void playCancelAnimation(final AnimatorSet animatorSet, long j10) {
        ValueAnimator valueAnimator = this.appWindowAnimator;
        if (valueAnimator == null) {
            k.Z("appWindowAnimator");
            throw null;
        }
        valueAnimator.pause();
        boolean z2 = true;
        boolean z3 = this.cancelAnimationDelegate != null;
        String currentState = getCurrentState();
        String str = this.openState;
        if (str == null) {
            k.Z("openState");
            throw null;
        }
        if (k.d(str, currentState)) {
            if (z3) {
                String str2 = this.openState;
                if (str2 == null) {
                    k.Z("openState");
                    throw null;
                }
                if (k.d(str2, HOME)) {
                    z2 = false;
                }
            } else {
                z2 = false;
            }
        }
        String str3 = this.openState;
        if (str3 == null) {
            k.Z("openState");
            throw null;
        }
        StringBuilder sbM = i4.e.m("playCancelAnimation - prev-", str3, ", current-", currentState, ", byGesture-");
        sbM.append(z3);
        LogTagBuildersKt.info(this, sbM.toString());
        MultiValueUpdateListener multiValueUpdateListener = this.appEnterUpdateListener;
        if (multiValueUpdateListener == null) {
            k.Z("appEnterUpdateListener");
            throw null;
        }
        multiValueUpdateListener.onCancel(j10, z2);
        AnimatorSet animatorSet2 = new AnimatorSet();
        this.cancelAnimator = animatorSet2;
        if (z3) {
            animatorSet2.addListener(new AnonymousClass2(animatorSet));
            AnimatorSet animatorSet3 = this.cancelAnimator;
            if (animatorSet3 != null) {
                animatorSet3.start();
                return;
            } else {
                k.Z("cancelAnimator");
                throw null;
            }
        }
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(j10);
        ValueAnimator valueAnimator2 = this.appWindowAnimator;
        if (valueAnimator2 == null) {
            k.Z("appWindowAnimator");
            throw null;
        }
        valueAnimatorOfFloat.setInterpolator(valueAnimator2.getInterpolator());
        MultiValueUpdateListener multiValueUpdateListener2 = this.appEnterUpdateListener;
        if (multiValueUpdateListener2 == null) {
            k.Z("appEnterUpdateListener");
            throw null;
        }
        valueAnimatorOfFloat.addUpdateListener(multiValueUpdateListener2);
        valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.transition.delegate.AppLaunchAnimationDelegate.playCancelAnimation.3
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animation");
                ValueAnimator valueAnimator3 = AppLaunchAnimationDelegate.this.appWindowAnimator;
                if (valueAnimator3 != null) {
                    valueAnimator3.cancel();
                } else {
                    k.Z("appWindowAnimator");
                    throw null;
                }
            }
        });
        AnimatorSet animatorSet4 = this.cancelAnimator;
        if (animatorSet4 == null) {
            k.Z("cancelAnimator");
            throw null;
        }
        animatorSet4.play(valueAnimatorOfFloat);
        ContentsAnimator.create$default(getContentsAnimator(), this.screenMgr, ContentsAnimation.Type.AppClose, j10, null, 8, null).start();
        Rect rect = new Rect();
        View view = this.rootView;
        if (view == null) {
            k.Z("rootView");
            throw null;
        }
        view.getLocalVisibleRect(rect);
        WallpaperAnimator.closeStart$default(getWallpaperAnimator(), rect, j10, WALLPAPER_KEY_SCALE_INTERPOLATION, false, 8, null);
        valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.transition.delegate.AppLaunchAnimationDelegate.playCancelAnimation.4
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animation");
                ValueAnimator valueAnimator3 = AppLaunchAnimationDelegate.this.appWindowAnimator;
                if (valueAnimator3 == null) {
                    k.Z("appWindowAnimator");
                    throw null;
                }
                valueAnimator3.cancel();
                animatorSet.cancel();
            }
        });
        AnimatorSet animatorSet5 = this.cancelAnimator;
        if (animatorSet5 != null) {
            animatorSet5.start();
        } else {
            k.Z("cancelAnimator");
            throw null;
        }
    }

    private final void prepareCancelRunnable(AnimatorSet animatorSet) {
        this.openState = getCurrentState();
        long j10 = 2;
        long totalDuration = animatorSet.getTotalDuration() / j10;
        this.cancelRunnable = new a(animatorSet, this, totalDuration, totalDuration / j10);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void prepareCancelRunnable$lambda$2(AnimatorSet animatorSet, AppLaunchAnimationDelegate appLaunchAnimationDelegate, long j10, long j11) {
        k.m(animatorSet, "$anim");
        k.m(appLaunchAnimationDelegate, "this$0");
        long currentPlayTime = animatorSet.getCurrentPlayTime();
        LogTagBuildersKt.info(appLaunchAnimationDelegate, "Run cancelRunnable - elapsed:" + currentPlayTime + ", min:" + j10 + ", additional:" + j11);
        if (currentPlayTime == 0 || !animatorSet.isRunning()) {
            return;
        }
        long j12 = currentPlayTime + j11;
        if (j12 < j10) {
            new Handler(Looper.getMainLooper()).postDelayed(new a(appLaunchAnimationDelegate, animatorSet, j10, j11), j10 - currentPlayTime);
        } else {
            appLaunchAnimationDelegate.playCancelAnimation(animatorSet, j12);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void prepareCancelRunnable$lambda$2$lambda$1(AppLaunchAnimationDelegate appLaunchAnimationDelegate, AnimatorSet animatorSet, long j10, long j11) {
        k.m(appLaunchAnimationDelegate, "this$0");
        k.m(animatorSet, "$anim");
        appLaunchAnimationDelegate.playCancelAnimation(animatorSet, j10 + j11);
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
        valueAnimator.cancel();
        AnimatorSet animatorSet = this.animSet;
        if (animatorSet == null) {
            k.Z("animSet");
            throw null;
        }
        animatorSet.cancel();
        AnimatorSet animatorSet2 = this.cancelAnimator;
        if (animatorSet2 != null) {
            if (animatorSet2 != null) {
                animatorSet2.end();
            } else {
                k.Z("cancelAnimator");
                throw null;
            }
        }
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public ComponentName getComponentName() {
        Intent intent = this.intent;
        if (intent != null) {
            return intent.getComponent();
        }
        return null;
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public float getCornerRadius() {
        MultiValueUpdateListener multiValueUpdateListener = this.appEnterUpdateListener;
        if (multiValueUpdateListener == null) {
            return QuickStepContract.getWindowCornerRadius(this.context);
        }
        if (multiValueUpdateListener != null) {
            return multiValueUpdateListener.getCornerRadius();
        }
        k.Z("appEnterUpdateListener");
        throw null;
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public RectF getCurrentRect() {
        MultiValueUpdateListener multiValueUpdateListener = this.appEnterUpdateListener;
        if (multiValueUpdateListener == null) {
            return new RectF();
        }
        if (multiValueUpdateListener != null) {
            return multiValueUpdateListener.getCurrentRect();
        }
        k.Z("appEnterUpdateListener");
        throw null;
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public AnimatorSet getCurrentShellAnimator(Map<String, ? extends Object> map) {
        return ShellAnimationDelegate.DefaultImpls.getCurrentShellAnimator(this, map);
    }

    public final Intent getIntent() {
        return this.intent;
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public int getLaunchId() {
        return getId();
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public PictureInPictureSurfaceTransaction getPipTransaction() {
        return ShellAnimationDelegate.DefaultImpls.getPipTransaction(this);
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public f getProgress() {
        ValueAnimator valueAnimator = this.appWindowAnimator;
        if (valueAnimator == null) {
            return new f(Float.valueOf(0.0f), 0L);
        }
        if (valueAnimator == null) {
            k.Z("appWindowAnimator");
            throw null;
        }
        Float fValueOf = Float.valueOf(valueAnimator.getAnimatedFraction());
        ValueAnimator valueAnimator2 = this.appWindowAnimator;
        if (valueAnimator2 != null) {
            return new f(fValueOf, Long.valueOf(valueAnimator2.getTotalDuration()));
        }
        k.Z("appWindowAnimator");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate, com.android.systemui.animation.RemoteAnimationDelegate
    public void onAnimationCancelled() {
        LogTagBuildersKt.info(this, "onAnimationCancelled");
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
        LogTagBuildersKt.info(this, "playTransferCallback");
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public void setCancelAnimationDelegate(CancelAnimationDelegate cancelAnimationDelegate) {
        k.m(cancelAnimationDelegate, "delegate");
        LogTagBuildersKt.info(this, "setCancelAnimationDelegate");
        this.cancelAnimationDelegate = cancelAnimationDelegate;
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public void setInfo(ShellTransition.Info info, LinkedHashMap<Integer, f> linkedHashMap, RunnableList runnableList) {
        k.m(info, "info");
        setId(info.getId());
        this.target = info.getTargetView();
        this.icon = info.getIcon();
        this.iconSize = info.getIconSize();
        View rootView = info.getTargetView().getRootView();
        k.l(rootView, "info.targetView.rootView");
        this.rootView = rootView;
        this.intent = info.getIntent();
        this.user = info.getUser();
        this.taskStartParams = linkedHashMap;
        this.endCallback = runnableList;
    }

    public final void setIntent(Intent intent) {
        this.intent = intent;
    }

    @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
    public AnimatorSet getCurrentShellAnimator(RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, RectF rectF, RectF rectF2, float f10, boolean z2, boolean z3) {
        AnimatorSet animatorSet = new AnimatorSet();
        this.animSet = animatorSet;
        composeIconLaunchAnimator(animatorSet, remoteAnimationTargetArr, remoteAnimationTargetArr2, null, true);
        AnimatorSet animatorSet2 = this.animSet;
        if (animatorSet2 != null) {
            return animatorSet2;
        }
        k.Z("animSet");
        throw null;
    }

    @Override // com.android.systemui.animation.RemoteAnimationDelegate
    public void onAnimationStart(int i6, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, AnimationResult animationResult) {
        C02351 c02351;
        LogTagBuildersKt.info(this, "onAnimationStart");
        boolean zIsLauncherClosing = TransitionUtils.Companion.isLauncherClosing(remoteAnimationTargetArr);
        AnimatorSet animatorSet = new AnimatorSet();
        this.animSet = animatorSet;
        composeIconLaunchAnimator(animatorSet, remoteAnimationTargetArr, remoteAnimationTargetArr2, remoteAnimationTargetArr3, zIsLauncherClosing);
        JankWrapper jankWrapper = JankWrapper.INSTANCE;
        AnimatorSet animatorSet2 = this.animSet;
        if (animatorSet2 == null) {
            k.Z("animSet");
            throw null;
        }
        JankWrapper.CUJ cuj = JankWrapper.CUJ.APP_LAUNCH_FROM_ICON;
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
                c02351 = null;
            } else {
                RunnableList runnableList = this.endCallback;
                k.j(runnableList);
                c02351 = new C02351(runnableList);
            }
            animationResult.setAnimation(animatorSet3, context, c02351 != null ? new b(c02351, 0) : null, false);
        }
    }
}
