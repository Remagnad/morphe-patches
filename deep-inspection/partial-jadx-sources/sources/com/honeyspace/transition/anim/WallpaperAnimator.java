package com.honeyspace.transition.anim;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.IBinder;
import android.view.SurfaceControl;
import android.view.animation.Interpolator;
import android.view.animation.PathInterpolator;
import com.android.systemui.shared.launcher.WindowManagerWrapper;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.transition.datasource.RefreshRateSource;
import com.honeyspace.transition.utils.SurfaceTransaction;
import gi.k;
import java.util.concurrent.CancellationException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.ExecutorCoroutineDispatcher;
import kotlinx.coroutines.ExecutorsKt;
import kotlinx.coroutines.Job;
import mm.n;
import um.e;
import xn.s;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class WallpaperAnimator implements LogTag, BaseAppTransition {
    private static final float MAX_SCALE = 1.2f;
    private static final float MIN_SCALE = 1.0f;
    private static final long WALLPAPER_SCALE_DURATION_MS = 1200;
    private RectF currentRectF;
    private float currentValue;
    private final ExecutorCoroutineDispatcher dispatcher;
    private boolean isOpen;
    private final CoroutineDispatcher mainImmediateDispatcher;
    private Job pauseJob;

    @Inject
    public RefreshRateSource refreshRate;
    private ValueAnimator runningAnim;
    private final CoroutineScope scope;
    private float speedDelta;
    private final String tag;
    private SurfaceControl wallpaperSurface;
    private IBinder windowToken;
    public static final Companion Companion = new Companion(null);
    private static final PathInterpolator WALLPAPER_SCALE_INTERPOLATION = new PathInterpolator(0.3f, 0.3f, 0.0f, 1.0f);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.anim.WallpaperAnimator$closeStart$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.transition.anim.WallpaperAnimator$closeStart$1", f = "WallpaperAnimator.kt", i = {}, l = {93}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return WallpaperAnimator.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                long jIntValue = ((long) WallpaperAnimator.this.getRefreshRate().getSingleFrameMs().getValue().intValue()) * ((long) 2);
                this.label = 1;
                if (DelayKt.delay(jIntValue, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            ValueAnimator valueAnimator = WallpaperAnimator.this.runningAnim;
            if (valueAnimator != null) {
                valueAnimator.pause();
            }
            WallpaperAnimator.this.pauseJob = null;
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.anim.WallpaperAnimator$createWallpaperSurface$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.transition.anim.WallpaperAnimator$createWallpaperSurface$1", f = "WallpaperAnimator.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02301 extends SuspendLambda implements e {
        int label;

        public C02301(Continuation<? super C02301> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return WallpaperAnimator.this.new C02301(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            if (WallpaperAnimator.this.wallpaperSurface == null) {
                try {
                    SurfaceControl surfaceControlStartWallpaperAnimation = WindowManagerWrapper.getInstance().startWallpaperAnimation(WallpaperAnimator.this.windowToken, 0);
                    if (surfaceControlStartWallpaperAnimation != null) {
                        WallpaperAnimator.this.wallpaperSurface = surfaceControlStartWallpaperAnimation;
                    }
                } catch (NoSuchMethodError e3) {
                    LogTagBuildersKt.info(WallpaperAnimator.this, String.valueOf(e3));
                }
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02301) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.anim.WallpaperAnimator$destroyWallpaperSurface$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.transition.anim.WallpaperAnimator$destroyWallpaperSurface$1", f = "WallpaperAnimator.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02311 extends SuspendLambda implements e {
        int label;

        public C02311(Continuation<? super C02311> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return WallpaperAnimator.this.new C02311(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            try {
                WindowManagerWrapper.getInstance().finishWallpaperAnimation(WallpaperAnimator.this.windowToken);
            } catch (NoSuchMethodError e3) {
                LogTagBuildersKt.info(WallpaperAnimator.this, String.valueOf(e3));
            }
            SurfaceControl surfaceControl = WallpaperAnimator.this.wallpaperSurface;
            if (surfaceControl != null) {
                surfaceControl.release();
            }
            WallpaperAnimator.this.wallpaperSurface = null;
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02311) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.anim.WallpaperAnimator$setWallpaperScale$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.transition.anim.WallpaperAnimator$setWallpaperScale$1", f = "WallpaperAnimator.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02321 extends SuspendLambda implements e {
        final /* synthetic */ Rect $bounds;
        final /* synthetic */ float $scale;
        final /* synthetic */ SurfaceTransaction $transaction;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02321(float f10, Rect rect, SurfaceTransaction surfaceTransaction, Continuation<? super C02321> continuation) {
            super(2, continuation);
            this.$scale = f10;
            this.$bounds = rect;
            this.$transaction = surfaceTransaction;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return WallpaperAnimator.this.new C02321(this.$scale, this.$bounds, this.$transaction, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            SurfaceControl surfaceControl = WallpaperAnimator.this.wallpaperSurface;
            if (surfaceControl != null) {
                float f10 = this.$scale;
                Rect rect = this.$bounds;
                SurfaceTransaction surfaceTransaction = this.$transaction;
                Matrix matrix = new Matrix();
                matrix.setScale(f10, f10, rect.centerX(), rect.centerY());
                surfaceTransaction.forSurface(surfaceControl).setMatrix(matrix);
                surfaceTransaction.getTransaction().apply();
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02321) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public WallpaperAnimator(CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher) {
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "mainImmediateDispatcher");
        this.scope = coroutineScope;
        this.mainImmediateDispatcher = coroutineDispatcher;
        this.tag = "WallpaperAnimator";
        this.currentValue = 1.0f;
        this.isOpen = true;
        ExecutorService executorServiceNewSingleThreadExecutor = Executors.newSingleThreadExecutor();
        k.l(executorServiceNewSingleThreadExecutor, "newSingleThreadExecutor()");
        this.dispatcher = ExecutorsKt.from(executorServiceNewSingleThreadExecutor);
        this.currentRectF = new RectF();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final RectF calculateCurrentRectF(Rect rect, float f10) {
        return new RectF(rect.centerX() - ((rect.width() / 2) * f10), rect.centerY() - ((rect.height() / 2) * f10), ((rect.width() / 2) * f10) + rect.centerX(), ((rect.height() / 2) * f10) + rect.centerY());
    }

    public static /* synthetic */ void closeStart$default(WallpaperAnimator wallpaperAnimator, Rect rect, long j10, Interpolator interpolator, boolean z2, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            j10 = WALLPAPER_SCALE_DURATION_MS;
        }
        long j11 = j10;
        if ((i6 & 4) != 0) {
            interpolator = WALLPAPER_SCALE_INTERPOLATION;
        }
        Interpolator interpolator2 = interpolator;
        if ((i6 & 8) != 0) {
            z2 = false;
        }
        wallpaperAnimator.closeStart(rect, j11, interpolator2, z2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean completeScale() {
        float f10 = this.currentValue;
        if (f10 == 1.0f) {
            return true;
        }
        return (f10 > 1.2f ? 1 : (f10 == 1.2f ? 0 : -1)) == 0;
    }

    private final void createAndStart(Rect rect, long j10, Interpolator interpolator) {
        if (this.windowToken == null) {
            return;
        }
        float startValue = getStartValue(this.isOpen);
        boolean z2 = this.isOpen;
        float f10 = z2 ? 1.2f : 1.0f;
        LogTagBuildersKt.info(this, "isOpen: " + z2 + ", from: " + startValue + ", to: " + f10);
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(startValue, f10);
        valueAnimatorOfFloat.setDuration(j10);
        valueAnimatorOfFloat.setInterpolator(interpolator);
        valueAnimatorOfFloat.addUpdateListener(new d(this, new SurfaceTransaction(), 0, rect));
        this.runningAnim = valueAnimatorOfFloat;
        valueAnimatorOfFloat.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.transition.anim.WallpaperAnimator$createAndStart$lambda$3$$inlined$doOnStart$1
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
                this.this$0.setSpeedDelta(0.0f);
                this.this$0.setCurrentRectF(new RectF());
                this.this$0.createWallpaperSurface();
                LogTagBuildersKt.info(this.this$0, "wallpaper animation start");
            }
        });
        s.a(valueAnimatorOfFloat, new WallpaperAnimator$createAndStart$1$3(this), null, 2);
        s.a(valueAnimatorOfFloat, null, new WallpaperAnimator$createAndStart$1$4(this, rect), 1);
        valueAnimatorOfFloat.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.transition.anim.WallpaperAnimator$createAndStart$lambda$3$$inlined$doOnEnd$1
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animator");
                this.this$0.runningAnim = null;
                if (this.this$0.completeScale()) {
                    this.this$0.destroyWallpaperSurface();
                }
                LogTagBuildersKt.info(this.this$0, "wallpaper animation end");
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
        valueAnimatorOfFloat.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createAndStart$lambda$3$lambda$0(WallpaperAnimator wallpaperAnimator, SurfaceTransaction surfaceTransaction, Rect rect, ValueAnimator valueAnimator) {
        k.m(wallpaperAnimator, "this$0");
        k.m(surfaceTransaction, "$transaction");
        k.m(rect, "$bounds");
        Object animatedValue = valueAnimator.getAnimatedValue();
        k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
        float animatedFraction = (1.0f - (valueAnimator.getAnimatedFraction() * wallpaperAnimator.speedDelta)) * ((Float) animatedValue).floatValue();
        wallpaperAnimator.currentValue = animatedFraction;
        float fMax = Math.max(1.0f, Math.min(1.2f, animatedFraction));
        wallpaperAnimator.currentValue = fMax;
        wallpaperAnimator.setWallpaperScale(surfaceTransaction, fMax, rect);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void createWallpaperSurface() {
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.dispatcher, null, new C02301(null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void destroyWallpaperSurface() {
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.dispatcher, null, new C02311(null), 2, null);
    }

    private final float getStartValue(boolean z2) {
        if (completeScale()) {
            return z2 ? 1.0f : 1.2f;
        }
        ValueAnimator valueAnimator = this.runningAnim;
        if (valueAnimator != null) {
            valueAnimator.cancel();
        }
        return this.currentValue;
    }

    public static /* synthetic */ void openStart$default(WallpaperAnimator wallpaperAnimator, Rect rect, long j10, Interpolator interpolator, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            j10 = 350;
        }
        if ((i6 & 4) != 0) {
            interpolator = AppTransitionParams.TransitionParams.Companion.getLINEAR();
        }
        wallpaperAnimator.openStart(rect, j10, interpolator);
    }

    private final void setWallpaperScale(SurfaceTransaction surfaceTransaction, float f10, Rect rect) {
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.dispatcher, null, new C02321(f10, rect, surfaceTransaction, null), 2, null);
    }

    public final void closeStart(Rect rect, long j10, Interpolator interpolator, boolean z2) {
        ValueAnimator valueAnimator;
        k.m(rect, "bounds");
        k.m(interpolator, "interpolator");
        boolean z3 = false;
        if (!isRunning() || this.isOpen) {
            this.isOpen = false;
            createAndStart(rect, j10, interpolator);
            if (z2) {
                this.pauseJob = BuildersKt__Builders_commonKt.launch$default(this.scope, this.mainImmediateDispatcher, null, new AnonymousClass1(null), 2, null);
                return;
            }
            return;
        }
        LogTagBuildersKt.info(this, "already closing");
        Job job = this.pauseJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        ValueAnimator valueAnimator2 = this.runningAnim;
        if (valueAnimator2 != null && valueAnimator2.isPaused()) {
            z3 = true;
        }
        if (!z3 || (valueAnimator = this.runningAnim) == null) {
            return;
        }
        valueAnimator.resume();
    }

    public final void end() {
        this.currentValue = this.isOpen ? 1.2f : 1.0f;
        ValueAnimator valueAnimator = this.runningAnim;
        if (valueAnimator != null) {
            valueAnimator.end();
        }
    }

    public final RectF getCurrentRectF() {
        return this.currentRectF;
    }

    public final RefreshRateSource getRefreshRate() {
        RefreshRateSource refreshRateSource = this.refreshRate;
        if (refreshRateSource != null) {
            return refreshRateSource;
        }
        k.Z("refreshRate");
        throw null;
    }

    public final float getSpeedDelta() {
        return this.speedDelta;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.transition.anim.BaseAppTransition
    public boolean isRunning() {
        return this.runningAnim != null;
    }

    public final void openStart(Rect rect, long j10, Interpolator interpolator) {
        k.m(rect, "bounds");
        k.m(interpolator, "interpolator");
        if (isRunning() && this.isOpen) {
            LogTagBuildersKt.info(this, "already opening");
        } else {
            this.isOpen = true;
            createAndStart(rect, j10, interpolator);
        }
    }

    public final void resume() {
        ValueAnimator valueAnimator;
        ValueAnimator valueAnimator2 = this.runningAnim;
        boolean z2 = false;
        if (valueAnimator2 != null && valueAnimator2.isPaused()) {
            z2 = true;
        }
        if (!z2 || (valueAnimator = this.runningAnim) == null) {
            return;
        }
        valueAnimator.resume();
    }

    public final void setCurrentRectF(RectF rectF) {
        k.m(rectF, "<set-?>");
        this.currentRectF = rectF;
    }

    public final void setRefreshRate(RefreshRateSource refreshRateSource) {
        k.m(refreshRateSource, "<set-?>");
        this.refreshRate = refreshRateSource;
    }

    public final void setSpeedDelta(float f10) {
        this.speedDelta = f10;
    }

    public final void setToken(IBinder iBinder) {
        this.windowToken = iBinder;
    }
}
