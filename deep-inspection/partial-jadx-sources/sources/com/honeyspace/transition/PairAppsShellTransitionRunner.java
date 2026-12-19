package com.honeyspace.transition;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.os.IBinder;
import android.os.RemoteException;
import android.view.Display;
import android.view.RemoteAnimationTarget;
import android.view.SurfaceControl;
import android.view.View;
import android.view.animation.Interpolator;
import android.window.IRemoteTransition;
import android.window.IRemoteTransitionFinishedCallback;
import android.window.TransitionInfo;
import android.window.WindowContainerTransaction;
import bn.o;
import com.android.systemui.shared.system.QuickStepContract;
import com.android.systemui.shared.system.RemoteAnimationTargetCompat;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.transition.ContentsAnimation;
import com.honeyspace.sdk.transition.ShellTransition;
import com.honeyspace.transition.anim.BaseAppTransition;
import com.honeyspace.transition.anim.ContentsAnimator;
import com.honeyspace.transition.anim.WallpaperAnimator;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.transition.floating.FloatingIconView;
import com.honeyspace.transition.remote.RemoteAnimationTargets;
import com.honeyspace.transition.utils.MultiValueUpdateListener;
import com.honeyspace.transition.utils.SurfaceTransaction;
import com.honeyspace.transition.utils.SurfaceTransactionApplier;
import com.honeyspace.transition.utils.TransitionUtils;
import gi.k;
import java.util.Comparator;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.b0;
import kotlin.jvm.internal.s;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import mm.n;
import nm.j;

/* JADX INFO: loaded from: classes.dex */
public final class PairAppsShellTransitionRunner extends IRemoteTransition.Stub implements LogTag {
    static final /* synthetic */ o[] $$delegatedProperties;
    private static final int BOTTOM = 64;
    public static final Companion Companion;
    private static final int LEFT = 8;
    private static final int LEFT_BOTTOM = 72;
    private static final int LEFT_TOP = 24;
    private static final int RIGHT = 32;
    private static final int RIGHT_BOTTOM = 96;
    private static final int RIGHT_TOP = 48;
    private static final int TOP = 16;
    private final Map contentsAnimator$delegate;
    public Runnable endRunnable;
    private Drawable icon;
    private int iconSize;
    private View rootView;
    private final CoroutineScope scope;
    private final HoneyScreenManager screenMgr;
    private final String tag;
    public View targetView;
    private final AppTransitionParams.TransitionParams transitionParams;
    private final Map wallpaperAnimator$delegate;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.PairAppsShellTransitionRunner$startAnimation$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.transition.PairAppsShellTransitionRunner$startAnimation$2", f = "PairAppsShellTransitionRunner.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements um.e {
        final /* synthetic */ TransitionInfo $info;
        final /* synthetic */ SurfaceControl.Transaction $t;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(TransitionInfo transitionInfo, SurfaceControl.Transaction transaction, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$info = transitionInfo;
            this.$t = transaction;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return PairAppsShellTransitionRunner.this.new AnonymousClass2(this.$info, this.$t, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            PairAppsShellTransitionRunner.this.composePairAppsLaunchAnimator(this.$info, this.$t);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    static {
        s sVar = new s(PairAppsShellTransitionRunner.class, "contentsAnimator", "getContentsAnimator()Lcom/honeyspace/transition/anim/ContentsAnimator;", 0);
        b0 b0Var = a0.f16605a;
        b0Var.getClass();
        s sVar2 = new s(PairAppsShellTransitionRunner.class, "wallpaperAnimator", "getWallpaperAnimator()Lcom/honeyspace/transition/anim/WallpaperAnimator;", 0);
        b0Var.getClass();
        $$delegatedProperties = new o[]{sVar, sVar2};
        Companion = new Companion(null);
    }

    public PairAppsShellTransitionRunner(CoroutineScope coroutineScope, AppTransitionParams.TransitionParams transitionParams, HoneyScreenManager honeyScreenManager, Map<String, ? extends BaseAppTransition> map) {
        k.m(coroutineScope, "scope");
        k.m(transitionParams, "transitionParams");
        k.m(honeyScreenManager, "screenMgr");
        k.m(map, "transitions");
        this.scope = coroutineScope;
        this.transitionParams = transitionParams;
        this.screenMgr = honeyScreenManager;
        this.tag = "PairAppsShellTransitionRunner";
        this.contentsAnimator$delegate = map;
        this.wallpaperAnimator$delegate = map;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void composePairAppsLaunchAnimator(TransitionInfo transitionInfo, final SurfaceControl.Transaction transaction) {
        RemoteAnimationTarget[] remoteAnimationTargetArrWrapApps = RemoteAnimationTargetCompat.wrapApps(transitionInfo, transaction, null);
        k.l(remoteAnimationTargetArrWrapApps, "array");
        if (remoteAnimationTargetArrWrapApps.length > 1) {
            j.k1(remoteAnimationTargetArrWrapApps, new Comparator() { // from class: com.honeyspace.transition.PairAppsShellTransitionRunner$composePairAppsLaunchAnimator$lambda$2$$inlined$sortBy$1
                @Override // java.util.Comparator
                public final int compare(T t10, T t11) {
                    return k.q(Integer.valueOf(((RemoteAnimationTarget) t10).windowConfiguration.getStagePosition()), Integer.valueOf(((RemoteAnimationTarget) t11).windowConfiguration.getStagePosition()));
                }
            });
        }
        RemoteAnimationTarget[] remoteAnimationTargetArrWrapNonApps = RemoteAnimationTargetCompat.wrapNonApps(transitionInfo, true, transaction, null);
        RemoteAnimationTarget[] remoteAnimationTargetArrWrapNonApps2 = RemoteAnimationTargetCompat.wrapNonApps(transitionInfo, false, transaction, null);
        AnimatorSet animatorSet = new AnimatorSet();
        animatorSet.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.transition.PairAppsShellTransitionRunner$composePairAppsLaunchAnimator$1$1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animation");
                LogTagBuildersKt.info(this.this$0, "end is called!!");
                this.this$0.getEndRunnable().run();
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                k.m(animator, "animation");
                LogTagBuildersKt.info(this.this$0, "start is called!!");
                SurfaceControl.Transaction transaction2 = transaction;
                if (transaction2 != null) {
                    transaction2.apply();
                }
            }
        });
        animatorSet.play(getOpeningWindowAnimators(remoteAnimationTargetArrWrapApps, remoteAnimationTargetArrWrapNonApps, remoteAnimationTargetArrWrapNonApps2));
        animatorSet.start();
        if (TransitionUtils.Companion.areAllTargetsTranslucent$default(TransitionUtils.Companion, remoteAnimationTargetArrWrapApps, 0, 2, null)) {
            return;
        }
        ContentsAnimator.create$default(getContentsAnimator(), this.screenMgr, ContentsAnimation.Type.AppLaunch, this.transitionParams.getAPP_OPEN_APP_ENTER_SCALE_DURATION_MS(), null, 8, null).start();
        if (this.transitionParams.getWallpaperScaleAnimEnabled()) {
            Rect rect = new Rect();
            View view = this.rootView;
            if (view == null) {
                k.Z("rootView");
                throw null;
            }
            view.getLocalVisibleRect(rect);
            WallpaperAnimator.openStart$default(getWallpaperAnimator(), rect, this.transitionParams.getAPP_OPEN_APP_ENTER_SCALE_DURATION_MS(), null, 4, null);
        }
    }

    private final ContentsAnimator getContentsAnimator() {
        return (ContentsAnimator) zn.a.y(this.contentsAnimator$delegate, $$delegatedProperties[0].getName());
    }

    private final float getEndRadius(float f10) {
        float windowCornerRadius = QuickStepContract.getWindowCornerRadius(getTargetView().getContext());
        return (windowCornerRadius > 0.0f ? 1 : (windowCornerRadius == 0.0f ? 0 : -1)) == 0 ? (this.transitionParams.getAPP_OPEN_APP_ENTER_RADIUS_TO() * f10) / this.transitionParams.getAPP_RADIUS_STANDARD_WIDTH() : windowCornerRadius;
    }

    private final MultiValueUpdateListener getMultiValueUpdateListener(RemoteAnimationTarget[] remoteAnimationTargetArr, SurfaceTransactionApplier surfaceTransactionApplier, Rect rect, RectF rectF, FloatingIconView floatingIconView) {
        Display display = getTargetView().getContext().getDisplay();
        int rotation = display != null ? display.getRotation() : 0;
        TransitionUtils.Companion companion = TransitionUtils.Companion;
        companion.transformMatrix(new RectF(rect), companion.getRotationChange(remoteAnimationTargetArr, 0, rotation)).mapRect(rectF);
        float fMin = Math.min(rect.height(), rect.width());
        return new MultiValueUpdateListener(floatingIconView, Math.max(fMin / rectF.width(), fMin / rectF.height()), (this.transitionParams.getAPP_OPEN_APP_ENTER_RADIUS_FROM() * fMin) / this.transitionParams.getAPP_RADIUS_STANDARD_WIDTH(), getEndRadius(fMin), rect, rectF, fMin, remoteAnimationTargetArr, surfaceTransactionApplier) { // from class: com.honeyspace.transition.PairAppsShellTransitionRunner.getMultiValueUpdateListener.1
            final /* synthetic */ RemoteAnimationTarget[] $appTargets;
            final /* synthetic */ float $finalWindowRadius;
            final /* synthetic */ FloatingIconView $floatingView;
            final /* synthetic */ RectF $launcherIconBounds;
            final /* synthetic */ float $smallestSize;
            final /* synthetic */ SurfaceTransactionApplier $surfaceApplier;
            final /* synthetic */ Rect $windowTargetBounds;
            private boolean cancelWithoutFiv;
            private float cancelledRadius;
            private final Rect crop;
            private MultiValueUpdateListener.FloatProp croppedSize;
            private float endCrop;
            private final RectF floatingIconBounds;
            private final Matrix iMatrix;
            private MultiValueUpdateListener.FloatProp iconAlpha;
            private float iconHeight;
            private MultiValueUpdateListener.FloatProp iconScale;
            private float iconWidth;
            private final boolean isAdaptiveAnim;
            private boolean isCancelAnim;
            private boolean isLandscape;
            private float mCropRatio;
            private float pivotX;
            private float pivotY;
            private float scale;
            private final long scaleDuration;
            private Interpolator scaleInterpolator;
            private float startCrop;
            private final Matrix vMatrix;
            private MultiValueUpdateListener.FloatProp windowAlpha;
            private int windowHeight;
            private MultiValueUpdateListener.FloatProp windowRadius;
            private MultiValueUpdateListener.FloatProp windowScale;
            private int windowWidth;

            {
                this.$floatingView = floatingIconView;
                this.$finalWindowRadius = f;
                this.$windowTargetBounds = rect;
                this.$launcherIconBounds = rectF;
                this.$smallestSize = fMin;
                this.$appTargets = remoteAnimationTargetArr;
                this.$surfaceApplier = surfaceTransactionApplier;
                boolean z2 = PairAppsShellTransitionRunner.this.transitionParams.getAppAdaptiveIconAnimEnabled() && (floatingIconView.isAdaptiveAnim() || floatingIconView.isFakeAdaptiveAnimAllowed());
                this.isAdaptiveAnim = z2;
                this.crop = new Rect();
                this.vMatrix = new Matrix();
                this.iMatrix = new Matrix();
                this.floatingIconBounds = new RectF();
                this.isLandscape = PairAppsShellTransitionRunner.this.getTargetView().getContext().getResources().getConfiguration().orientation == 2;
                initCropVariables();
                setPivotXY();
                long app_open_app_enter_scale_for_adaptive_duration_ms = z2 ? PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_ENTER_SCALE_FOR_ADAPTIVE_DURATION_MS() : PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_ENTER_SCALE_DURATION_MS();
                this.scaleDuration = app_open_app_enter_scale_for_adaptive_duration_ms;
                this.scaleInterpolator = z2 ? PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_ENTER_SCALE_FOR_ADAPTIVE_INTERPOLATOR() : PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_ENTER_SCALE_INTERPOLATOR();
                this.iconAlpha = new MultiValueUpdateListener.FloatProp(this, PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_HOME_EXIT_ICON_ALPHA_FROM(), PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_HOME_EXIT_ICON_ALPHA_TO(), 0L, PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_HOME_EXIT_ICON_ALPHA_DURATION_MS(), PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_HOME_EXIT_ICON_ALPHA_INTERPOLATOR());
                this.iconScale = new MultiValueUpdateListener.FloatProp(this, 1.0f, f, 0L, app_open_app_enter_scale_for_adaptive_duration_ms, this.scaleInterpolator);
                this.windowScale = new MultiValueUpdateListener.FloatProp(this, PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_WINDOW_ENTER_SCALE_FROM(), PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_WINDOW_ENTER_SCALE_TO(), 0L, app_open_app_enter_scale_for_adaptive_duration_ms, this.scaleInterpolator);
                if (z2) {
                    this.croppedSize = new MultiValueUpdateListener.FloatProp(this, this.startCrop, this.endCrop, PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_START_DELAY_MS(), PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_DURATION_MS(), PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_ENTER_CROP_FOR_ADAPTIVE_INTERPOLATOR());
                    this.windowRadius = new MultiValueUpdateListener.FloatProp(this, f, f, PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_START_DELAY_MS(), PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_DURATION_MS(), PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_ENTER_RADIUS_FOR_ADAPTIVE_INTERPOLATOR());
                    this.windowAlpha = new MultiValueUpdateListener.FloatProp(this, PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_FROM(), PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_TO(), PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_START_DELAY_MS(), PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_DURATION_MS(), PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_WINDOW_ALPHA_FOR_ADAPTIVE_INTERPOLATOR());
                } else {
                    this.croppedSize = new MultiValueUpdateListener.FloatProp(this, this.startCrop, this.endCrop, PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_ENTER_CROP_START_DELAY_MS(), PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_ENTER_CROP_DURATION_MS(), PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_ENTER_CROP_INTERPOLATOR());
                    this.windowRadius = new MultiValueUpdateListener.FloatProp(this, f, f, PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_ENTER_RADIUS_START_DELAY_MS(), PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_ENTER_RADIUS_DURATION_MS(), PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_ENTER_RADIUS_INTERPOLATOR());
                    this.windowAlpha = new MultiValueUpdateListener.FloatProp(this, PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_ENTER_ALPHA_FROM(), PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_ENTER_ALPHA_TO(), PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_ENTER_ALPHA_START_DELAY_MS(), PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_ENTER_ALPHA_DURATION_MS(), PairAppsShellTransitionRunner.this.transitionParams.getAPP_OPEN_APP_ENTER_ALPHA_INTERPOLATOR());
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
                this.crop.set(iWidth, iHeight, this.windowWidth + iWidth, (this.windowHeight / 2) + iHeight);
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

            public final MultiValueUpdateListener.FloatProp getCroppedSize() {
                return this.croppedSize;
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

            public final MultiValueUpdateListener.FloatProp getIconScale() {
                return this.iconScale;
            }

            public final long getScaleDuration() {
                return this.scaleDuration;
            }

            public final Interpolator getScaleInterpolator() {
                return this.scaleInterpolator;
            }

            public final Matrix getVMatrix() {
                return this.vMatrix;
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
                Matrix matrix = this.iMatrix;
                float f11 = this.scale;
                matrix.setScale(f11, f11, this.pivotX, this.pivotY);
                this.iMatrix.mapRect(this.floatingIconBounds, new RectF(this.$windowTargetBounds));
                if (PairAppsShellTransitionRunner.this.transitionParams.getFloatingIconViewEnabled()) {
                    this.$floatingView.update(this.iconAlpha.getValue(), updateFloatingIconBounds(), f10, 0.6f, this.windowRadius.getValue() * this.scale, !this.isCancelAnim);
                }
                int length = this.$appTargets.length - 1;
                if (length >= 0) {
                    while (true) {
                        int i6 = length - 1;
                        RemoteAnimationTarget remoteAnimationTarget = this.$appTargets[length];
                        SurfaceControl surfaceControl = remoteAnimationTarget.leash;
                        k.l(surfaceControl, "target.leash");
                        SurfaceTransaction.SurfaceProperties surfacePropertiesForSurface = surfaceTransaction.forSurface(surfaceControl);
                        if (remoteAnimationTarget.mode == 0) {
                            RectF rectF2 = new RectF(this.floatingIconBounds);
                            Rect rect2 = remoteAnimationTarget.localBounds;
                            int i10 = this.$windowTargetBounds.bottom - remoteAnimationTarget.screenSpaceBounds.bottom;
                            int i11 = this.$windowTargetBounds.right - remoteAnimationTarget.screenSpaceBounds.right;
                            if (this.isLandscape) {
                                float fWidth = this.floatingIconBounds.width() / this.$windowTargetBounds.width();
                                rectF2.top = (remoteAnimationTarget.screenSpaceBounds.top * fWidth) + rectF2.top;
                                rectF2.bottom -= i10 * fWidth;
                                if ((remoteAnimationTarget.windowConfiguration.getStagePosition() & 32) == 32) {
                                    float f12 = rectF2.right - (i11 * fWidth);
                                    rectF2.right = f12;
                                    rectF2.left = f12 - (remoteAnimationTarget.screenSpaceBounds.width() * fWidth);
                                } else {
                                    float f13 = (remoteAnimationTarget.screenSpaceBounds.left * fWidth) + rectF2.left;
                                    rectF2.left = f13;
                                    rectF2.right = (remoteAnimationTarget.screenSpaceBounds.width() * fWidth) + f13;
                                }
                            } else {
                                float fHeight = this.floatingIconBounds.height() / this.$windowTargetBounds.height();
                                rectF2.left = (remoteAnimationTarget.screenSpaceBounds.left * fHeight) + rectF2.left;
                                rectF2.right -= i11 * fHeight;
                                if ((remoteAnimationTarget.windowConfiguration.getStagePosition() & 64) == 64) {
                                    float f14 = rectF2.bottom - (i10 * fHeight);
                                    rectF2.bottom = f14;
                                    rectF2.top = f14 - (remoteAnimationTarget.localBounds.height() * fHeight);
                                } else {
                                    float f15 = (remoteAnimationTarget.screenSpaceBounds.top * fHeight) + rectF2.top;
                                    rectF2.top = f15;
                                    rectF2.bottom = (remoteAnimationTarget.localBounds.height() * fHeight) + f15;
                                }
                            }
                            if (PairAppsShellTransitionRunner.this.transitionParams.getFloatingIconViewEnabled()) {
                                Matrix matrix2 = this.vMatrix;
                                k.l(rect2, "currentCrop");
                                matrix2.setRectToRect(new RectF(rect2), rectF2, Matrix.ScaleToFit.FILL);
                            } else {
                                this.vMatrix.setScale(this.windowScale.getValue(), this.windowScale.getValue(), this.pivotX, this.pivotY);
                            }
                            float value3 = this.windowAlpha.getValue();
                            if (this.cancelWithoutFiv) {
                                value = this.cancelledRadius;
                            } else {
                                value = PairAppsShellTransitionRunner.this.transitionParams.getFloatingIconViewEnabled() ? this.windowRadius.getValue() : this.$finalWindowRadius;
                            }
                            SurfaceTransaction.SurfaceProperties matrix3 = surfacePropertiesForSurface.setMatrix(this.vMatrix);
                            if (!PairAppsShellTransitionRunner.this.transitionParams.getFloatingIconViewEnabled() || this.cancelWithoutFiv) {
                                rect2 = remoteAnimationTarget.screenSpaceBounds;
                            }
                            matrix3.setWindowCrop(rect2).setAlpha(value3).setCornerRadius(value);
                            if (remoteAnimationTarget.leash.isValid()) {
                                surfacePropertiesForSurface.setShow();
                            }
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

            public final void setScaleInterpolator(Interpolator interpolator) {
                k.m(interpolator, "<set-?>");
                this.scaleInterpolator = interpolator;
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

    private final ValueAnimator getOpeningWindowAnimators(RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3) {
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(this.transitionParams.getAPP_OPEN_APP_ENTER_SCALE_DURATION_MS());
        valueAnimatorOfFloat.setInterpolator(AppTransitionParams.TransitionParams.Companion.getLINEAR());
        if (remoteAnimationTargetArr != null) {
            if (!(remoteAnimationTargetArr.length == 0)) {
                Rect windowTargetBounds$default = TransitionUtils.Companion.getWindowTargetBounds$default(TransitionUtils.Companion, remoteAnimationTargetArr, 0, 0, true, 4, null);
                RectF rectF = new RectF();
                FloatingIconView.Companion companion = FloatingIconView.Companion;
                View targetView = getTargetView();
                Drawable drawable = this.icon;
                int i6 = this.iconSize;
                View view = this.rootView;
                if (view == null) {
                    k.Z("rootView");
                    throw null;
                }
                FloatingIconView floatingIconView = companion.getFloatingIconView(targetView, drawable, i6, view, null, null, true, rectF, true, (AppTransitionParams.TransitionParams.FLAG_ALPHA & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? false : false);
                final RemoteAnimationTargets remoteAnimationTargets = new RemoteAnimationTargets(remoteAnimationTargetArr, remoteAnimationTargetArr2, remoteAnimationTargetArr3, 0);
                SurfaceTransactionApplier surfaceTransactionApplier = new SurfaceTransactionApplier(floatingIconView);
                remoteAnimationTargets.addReleaseCheck(surfaceTransactionApplier);
                valueAnimatorOfFloat.addListener(floatingIconView);
                valueAnimatorOfFloat.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.transition.PairAppsShellTransitionRunner.getOpeningWindowAnimators.1
                    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        k.m(animator, "animation");
                        remoteAnimationTargets.release();
                    }
                });
                valueAnimatorOfFloat.addUpdateListener(getMultiValueUpdateListener(remoteAnimationTargetArr, surfaceTransactionApplier, windowTargetBounds$default, rectF, floatingIconView));
                return valueAnimatorOfFloat;
            }
        }
        return valueAnimatorOfFloat;
    }

    private final WallpaperAnimator getWallpaperAnimator() {
        return (WallpaperAnimator) zn.a.y(this.wallpaperAnimator$delegate, $$delegatedProperties[1].getName());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startAnimation$lambda$0(IRemoteTransitionFinishedCallback iRemoteTransitionFinishedCallback) {
        if (iRemoteTransitionFinishedCallback != null) {
            try {
                iRemoteTransitionFinishedCallback.onTransitionFinished((WindowContainerTransaction) null, (SurfaceControl.Transaction) null);
            } catch (RemoteException e3) {
                throw new IllegalStateException(("Failed to call transition finished callback: " + e3.getMessage()).toString());
            }
        }
    }

    public final Runnable getEndRunnable() {
        Runnable runnable = this.endRunnable;
        if (runnable != null) {
            return runnable;
        }
        k.Z("endRunnable");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final View getTargetView() {
        View view = this.targetView;
        if (view != null) {
            return view;
        }
        k.Z("targetView");
        throw null;
    }

    public void mergeAnimation(IBinder iBinder, TransitionInfo transitionInfo, SurfaceControl.Transaction transaction, IBinder iBinder2, IRemoteTransitionFinishedCallback iRemoteTransitionFinishedCallback) {
        LogTagBuildersKt.info(this, "mergeAnimation");
    }

    public final void setEndRunnable(Runnable runnable) {
        k.m(runnable, "<set-?>");
        this.endRunnable = runnable;
    }

    public final void setInfo(ShellTransition.Info info) {
        k.m(info, "info");
        setTargetView(info.getTargetView());
        this.icon = info.getIcon();
        this.iconSize = info.getIconSize();
        View rootView = info.getTargetView().getRootView();
        k.l(rootView, "info.targetView.rootView");
        this.rootView = rootView;
    }

    public final void setTargetView(View view) {
        k.m(view, "<set-?>");
        this.targetView = view;
    }

    public void startAnimation(IBinder iBinder, TransitionInfo transitionInfo, SurfaceControl.Transaction transaction, IRemoteTransitionFinishedCallback iRemoteTransitionFinishedCallback) {
        setEndRunnable(new a(iRemoteTransitionFinishedCallback, 0));
        BuildersKt__Builders_commonKt.launch$default(this.scope, Dispatchers.getMain(), null, new AnonymousClass2(transitionInfo, transaction, null), 2, null);
    }
}
