package com.honeyspace.gesture.extradisplaygesture;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.app.ActivityOptions;
import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.Matrix;
import android.graphics.PointF;
import android.graphics.Rect;
import android.os.RemoteException;
import android.os.UserHandle;
import android.view.IRecentsAnimationController;
import android.view.IRecentsAnimationRunner;
import android.view.MotionEvent;
import android.view.RemoteAnimationTarget;
import android.view.SurfaceControl;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.PathInterpolator;
import android.window.TaskSnapshot;
import androidx.activity.b;
import com.android.systemui.shared.launcher.ActivityOptionsCompat;
import com.android.systemui.shared.launcher.ContextCompat;
import com.android.systemui.shared.launcher.ContextUtils;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.android.systemui.shared.system.RecentsAnimationControllerCompat;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.entity.DeviceState;
import com.honeyspace.gesture.inputproxy.InputMonitorProxy;
import com.honeyspace.gesture.keyinject.KeyInjector;
import com.honeyspace.gesture.motiondetector.GestureMotionDetector;
import com.honeyspace.gesture.motiondetector.GestureMotionEvent;
import com.honeyspace.gesture.region.RegionManager;
import com.honeyspace.gesture.usecase.SystemGestureUseCase;
import com.honeyspace.gesture.usecase.TopTaskUseCase;
import com.honeyspace.gesture.utils.MultiStateCallback;
import com.honeyspace.gesture.utils.Vibrator;
import com.honeyspace.sdk.NaviMode;
import com.honeyspace.transition.utils.SurfaceTransaction;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import g5.d;
import gi.k;
import java.util.function.Consumer;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class ExtraDisplayInputHandler implements LogTag {
    public static final long ANIMATION_DURATION_MS = 100;
    public static final float CORNER_RADIUS_SIZE = 42.0f;
    public static final Companion Companion;
    public static final long FLING_ANIMATION_DURATION_MS = 450;
    private static final PathInterpolator FLING_INTERPOLATOR;
    private static final AccelerateInterpolator INTERPOLATOR;
    public static final float MAX_FLING_SCALE_DOWN_HALF_SIZE = 0.1f;
    public static final float MAX_FLING_SCALE_DOWN_SIZE = 0.2f;
    public static final float MAX_SCALE_DOWN_HALF_SIZE = 0.075f;
    public static final float MAX_SCALE_DOWN_SIZE = 0.15f;
    public static final float MIN_PROGRESS_GESTURE = 0.3f;
    private static final int STATE_ANIMATION_ENDED;
    private static final int STATE_ANIMATION_INITIALIZED;
    private static final int STATE_ANIMATION_STARTED;
    private static final String[] STATE_NAMES;
    public static final String SUB_HOME_CLASS_NAME = "com.android.systemui.subscreen.SubHomeActivity";
    public static final String SUB_HOME_PACKAGE_NAME = "com.android.systemui";
    private RemoteAnimationTarget[] appTargets;
    private final Context context;
    private final DeviceState deviceState;
    private final PointF downPos;
    private Consumer<Boolean> finish;
    private final GestureMotionDetector gestureMotionDetector;
    private final InputMonitorProxy inputMonitor;
    private final boolean isSGestureNaviMode;
    private final boolean isTopSubHomeTask;
    private final KeyInjector keyInjector;
    private float lastProgress;
    private final PendingIntent pendingIntent;
    private float progress;
    private final d recentTasks;
    private RecentsAnimationControllerCompat recentsAnimationController;
    private final RegionManager regionManager;
    private final CoroutineScope scope;
    private boolean startSubHome;
    private MultiStateCallback stateCallbacks;
    private final int swipeUpDistance;
    private final String tag;
    private final Vibrator vibrator;
    private final Rect windowCropRect;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final int getFlagForIndex(int i6, String str) {
            ExtraDisplayInputHandler.STATE_NAMES[i6] = str;
            return 1 << i6;
        }

        public final PathInterpolator getFLING_INTERPOLATOR() {
            return ExtraDisplayInputHandler.FLING_INTERPOLATOR;
        }

        public final AccelerateInterpolator getINTERPOLATOR() {
            return ExtraDisplayInputHandler.INTERPOLATOR;
        }

        public final int getSTATE_ANIMATION_ENDED() {
            return ExtraDisplayInputHandler.STATE_ANIMATION_ENDED;
        }

        public final int getSTATE_ANIMATION_INITIALIZED() {
            return ExtraDisplayInputHandler.STATE_ANIMATION_INITIALIZED;
        }

        public final int getSTATE_ANIMATION_STARTED() {
            return ExtraDisplayInputHandler.STATE_ANIMATION_STARTED;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.extradisplaygesture.ExtraDisplayInputHandler$closeSystemWindow$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.extradisplaygesture.ExtraDisplayInputHandler$closeSystemWindow$1", f = "ExtraDisplayInputHandler.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ String $reason;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(String str, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$reason = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$reason, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            ActivityManagerWrapper.getInstance().closeSystemWindows(this.$reason);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    static {
        Companion companion = new Companion(null);
        Companion = companion;
        FLING_INTERPOLATOR = new PathInterpolator(0.22f, 0.25f, 0.0f, 1.0f);
        INTERPOLATOR = new AccelerateInterpolator();
        STATE_NAMES = new String[3];
        STATE_ANIMATION_INITIALIZED = companion.getFlagForIndex(0, "STATE_ANIMATION_INITIALIZED");
        STATE_ANIMATION_STARTED = companion.getFlagForIndex(1, "STATE_ANIMATION_STARTED");
        STATE_ANIMATION_ENDED = companion.getFlagForIndex(2, "STATE_ANIMATION_ENDED");
    }

    public ExtraDisplayInputHandler(CoroutineScope coroutineScope, @ApplicationContext Context context, TopTaskUseCase topTaskUseCase, RegionManager regionManager, SystemGestureUseCase systemGestureUseCase, DeviceState deviceState, InputMonitorProxy inputMonitorProxy, KeyInjector keyInjector, Vibrator vibrator, d dVar) {
        k.m(coroutineScope, "scope");
        k.m(context, "context");
        k.m(topTaskUseCase, "topTaskUseCase");
        k.m(regionManager, "regionManager");
        k.m(systemGestureUseCase, "systemGestureUseCase");
        k.m(deviceState, "deviceState");
        k.m(inputMonitorProxy, "inputMonitor");
        k.m(keyInjector, "keyInjector");
        k.m(vibrator, "vibrator");
        k.m(dVar, "recentTasks");
        this.scope = coroutineScope;
        this.context = context;
        this.regionManager = regionManager;
        this.deviceState = deviceState;
        this.inputMonitor = inputMonitorProxy;
        this.keyInjector = keyInjector;
        this.vibrator = vibrator;
        this.recentTasks = dVar;
        this.tag = "ExtraDisplayInputHandler";
        this.isSGestureNaviMode = !systemGestureUseCase.isNavbarGone() && deviceState.getNaviMode() == NaviMode.S_GESTURE;
        this.isTopSubHomeTask = topTaskUseCase.isSubHomeTask();
        this.gestureMotionDetector = new GestureMotionDetector(context, regionManager.getRegionPosition(), 0, new ExtraDisplayInputHandler$gestureMotionDetector$1(this), false);
        this.swipeUpDistance = context.getResources().getDimensionPixelSize(R.dimen.extra_display_gesture_swipe_up_distance);
        this.finish = new com.android.systemui.shared.condition.d(4, this);
        this.downPos = new PointF();
        this.stateCallbacks = new MultiStateCallback(STATE_NAMES, coroutineScope);
        PendingIntent activity = PendingIntent.getActivity(context, 0, new Intent().setPackage("com.android.systemui"), 50331656);
        k.l(activity, "getActivity(\n           …LL_IN_COMPONENT\n        )");
        this.pendingIntent = activity;
        this.windowCropRect = new Rect(0, 0, deviceState.getExtraDisplayInfo().getDisplaySize().x, deviceState.getExtraDisplayInfo().getDisplaySize().y);
        this.stateCallbacks.runOnceAtState(STATE_ANIMATION_STARTED | STATE_ANIMATION_ENDED, new b(14, this));
    }

    private final void apply(Matrix matrix, float f10) {
        if (this.appTargets == null) {
            return;
        }
        SurfaceTransaction surfaceTransaction = new SurfaceTransaction();
        RemoteAnimationTarget[] remoteAnimationTargetArr = this.appTargets;
        if (remoteAnimationTargetArr != null) {
            for (RemoteAnimationTarget remoteAnimationTarget : remoteAnimationTargetArr) {
                SurfaceControl surfaceControl = remoteAnimationTarget.leash;
                k.l(surfaceControl, "target.leash");
                SurfaceTransaction.SurfaceProperties surfacePropertiesForSurface = surfaceTransaction.forSurface(surfaceControl);
                if (remoteAnimationTarget.windowConfiguration.getActivityType() == 2) {
                    surfacePropertiesForSurface.setAlpha(1.0f - f10);
                } else {
                    surfacePropertiesForSurface.setMatrix(matrix).setWindowCrop(this.windowCropRect).setAlpha(f10).setCornerRadius(42.0f);
                }
            }
        }
        surfaceTransaction.getTransaction().apply();
    }

    private final void closeSystemWindow(String str) {
        if (this.isSGestureNaviMode) {
            return;
        }
        LogTagBuildersKt.info(this, "closeSystemWindow, " + str);
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new AnonymousClass1(str, null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void endSubHomeGestureTransition() {
        LogTagBuildersKt.info(this, "endSubHomeGestureTransition, starSubHome=" + this.startSubHome);
        RecentsAnimationControllerCompat recentsAnimationControllerCompat = this.recentsAnimationController;
        if (recentsAnimationControllerCompat != null) {
            recentsAnimationControllerCompat.finish(this.startSubHome, false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void finish$lambda$0(ExtraDisplayInputHandler extraDisplayInputHandler, Boolean bool) {
        k.m(extraDisplayInputHandler, "this$0");
        k.m(bool, "isFling");
        extraDisplayInputHandler.finish = null;
        if (extraDisplayInputHandler.stateCallbacks.hasState(STATE_ANIMATION_INITIALIZED)) {
            extraDisplayInputHandler.finishTouchTracking(bool.booleanValue());
        } else {
            extraDisplayInputHandler.injectKey(extraDisplayInputHandler.getKeyCode(), bool.booleanValue());
        }
    }

    private final void finishTouchTracking(boolean z2) {
        LogTagBuildersKt.info(this, "finishTouchTracking, isFling=" + z2);
        if (z2) {
            closeSystemWindow(ActivityManagerWrapper.CLOSE_SYSTEM_WINDOWS_REASON_HOME_KEY);
            vibrate(3);
        }
        float f10 = this.progress;
        this.lastProgress = f10;
        final int i6 = 0;
        if (z2) {
            final ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(1.0f, 0.0f);
            valueAnimatorOfFloat.setDuration(450L);
            valueAnimatorOfFloat.setInterpolator(FLING_INTERPOLATOR);
            valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener(this) { // from class: com.honeyspace.gesture.extradisplaygesture.a

                /* JADX INFO: renamed from: h, reason: collision with root package name */
                public final /* synthetic */ ExtraDisplayInputHandler f6215h;

                {
                    this.f6215h = this;
                }

                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    int i10 = i6;
                    ValueAnimator valueAnimator2 = valueAnimatorOfFloat;
                    ExtraDisplayInputHandler extraDisplayInputHandler = this.f6215h;
                    switch (i10) {
                        case 0:
                            ExtraDisplayInputHandler.finishTouchTracking$lambda$3$lambda$1(extraDisplayInputHandler, valueAnimator2, valueAnimator);
                            break;
                        default:
                            ExtraDisplayInputHandler.finishTouchTracking$lambda$6$lambda$4(extraDisplayInputHandler, valueAnimator2, valueAnimator);
                            break;
                    }
                }
            });
            valueAnimatorOfFloat.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.gesture.extradisplaygesture.ExtraDisplayInputHandler$finishTouchTracking$lambda$3$$inlined$doOnEnd$1
                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationCancel(Animator animator) {
                    k.m(animator, "animator");
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    k.m(animator, "animator");
                    this.this$0.startSubHomeActivity();
                    this.this$0.stateCallbacks.setState(ExtraDisplayInputHandler.STATE_ANIMATION_ENDED);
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
            return;
        }
        final int i10 = 1;
        final ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(f10, 0.0f);
        valueAnimatorOfFloat2.setDuration(100L);
        valueAnimatorOfFloat2.setInterpolator(INTERPOLATOR);
        valueAnimatorOfFloat2.addUpdateListener(new ValueAnimator.AnimatorUpdateListener(this) { // from class: com.honeyspace.gesture.extradisplaygesture.a

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ ExtraDisplayInputHandler f6215h;

            {
                this.f6215h = this;
            }

            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                int i11 = i10;
                ValueAnimator valueAnimator2 = valueAnimatorOfFloat2;
                ExtraDisplayInputHandler extraDisplayInputHandler = this.f6215h;
                switch (i11) {
                    case 0:
                        ExtraDisplayInputHandler.finishTouchTracking$lambda$3$lambda$1(extraDisplayInputHandler, valueAnimator2, valueAnimator);
                        break;
                    default:
                        ExtraDisplayInputHandler.finishTouchTracking$lambda$6$lambda$4(extraDisplayInputHandler, valueAnimator2, valueAnimator);
                        break;
                }
            }
        });
        valueAnimatorOfFloat2.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.gesture.extradisplaygesture.ExtraDisplayInputHandler$finishTouchTracking$lambda$6$$inlined$doOnEnd$1
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                k.m(animator, "animator");
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                k.m(animator, "animator");
                this.this$0.stateCallbacks.setState(ExtraDisplayInputHandler.STATE_ANIMATION_ENDED);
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
        valueAnimatorOfFloat2.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void finishTouchTracking$lambda$3$lambda$1(ExtraDisplayInputHandler extraDisplayInputHandler, ValueAnimator valueAnimator, ValueAnimator valueAnimator2) {
        k.m(extraDisplayInputHandler, "this$0");
        Object animatedValue = valueAnimator.getAnimatedValue();
        k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
        extraDisplayInputHandler.progress = ((Float) animatedValue).floatValue();
        extraDisplayInputHandler.updateFlingAnimatedTarget();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void finishTouchTracking$lambda$6$lambda$4(ExtraDisplayInputHandler extraDisplayInputHandler, ValueAnimator valueAnimator, ValueAnimator valueAnimator2) {
        k.m(extraDisplayInputHandler, "this$0");
        Object animatedValue = valueAnimator.getAnimatedValue();
        k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
        extraDisplayInputHandler.progress = ((Float) animatedValue).floatValue();
        extraDisplayInputHandler.updateTarget();
    }

    private final int getKeyCode() {
        if (!this.isSGestureNaviMode) {
            return 3;
        }
        RegionManager regionManager = this.regionManager;
        PointF pointF = this.downPos;
        return regionManager.getRegionType(pointF.x, pointF.y) == RegionManager.RegionType.BACK ? 4 : 3;
    }

    private final void injectKey(int i6, boolean z2) {
        LogTagBuildersKt.info(this, "injectKey, keyCode=" + i6 + ", isSGestureNaviMode=" + this.isSGestureNaviMode + ", isTopSubHomeTask=" + this.isTopSubHomeTask + ", isFling=" + z2);
        if (z2) {
            closeSystemWindow(ActivityManagerWrapper.CLOSE_SYSTEM_WINDOWS_REASON_HOME_KEY);
            vibrate(i6);
            if (this.isSGestureNaviMode || !this.isTopSubHomeTask) {
                this.keyInjector.injectKey(i6, ActivityManagerWrapper.getInstance().getCurrentUserId(), 1);
            }
        }
    }

    private final void pilferPointers() {
        if (this.isSGestureNaviMode || !this.isTopSubHomeTask) {
            closeSystemWindow("recentapps");
            this.inputMonitor.pilferPointers();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void startSubHomeActivity() {
        LogTagBuildersKt.info(this, "startSubHomeActivity");
        ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
        activityOptionsMakeBasic.setLaunchDisplayId(1);
        ContextUtils.startActivityAsUser(this.context, subHomeIntent(), activityOptionsMakeBasic.toBundle(), UserHandle.getUserHandleForUid(0));
        this.startSubHome = true;
    }

    private final void startSubHomeGestureTransition() {
        if (this.isSGestureNaviMode || this.isTopSubHomeTask || !Rune.Companion.getSUPPORT_LARGE_EXTRA_DISPLAY()) {
            return;
        }
        LogTagBuildersKt.info(this, "startSubHomeGestureTransition");
        IRecentsAnimationRunner iRecentsAnimationRunner = new IRecentsAnimationRunner.Stub() { // from class: com.honeyspace.gesture.extradisplaygesture.ExtraDisplayInputHandler$startSubHomeGestureTransition$runner$1
            public void onAnimationCanceled(int[] iArr, TaskSnapshot[] taskSnapshotArr) {
                LogTagBuildersKt.info(this.this$0, "onAnimationCanceled");
                this.this$0.recentsAnimationController = null;
                this.this$0.appTargets = null;
            }

            public void onAnimationStart(IRecentsAnimationController iRecentsAnimationController, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, Rect rect, Rect rect2) {
                LogTagBuildersKt.info(this.this$0, "onAnimationStart");
                this.this$0.recentsAnimationController = new RecentsAnimationControllerCompat(iRecentsAnimationController);
                this.this$0.appTargets = remoteAnimationTargetArr;
                RemoteAnimationTarget[] remoteAnimationTargetArr3 = this.this$0.appTargets;
                if (remoteAnimationTargetArr3 != null) {
                    ExtraDisplayInputHandler extraDisplayInputHandler = this.this$0;
                    for (RemoteAnimationTarget remoteAnimationTarget : remoteAnimationTargetArr3) {
                        LogTagBuildersKt.debug(extraDisplayInputHandler, "target=" + remoteAnimationTarget.taskInfo);
                    }
                }
                this.this$0.stateCallbacks.setState(ExtraDisplayInputHandler.Companion.getSTATE_ANIMATION_STARTED());
            }

            public void onTasksAppeared(RemoteAnimationTarget[] remoteAnimationTargetArr) {
                LogTagBuildersKt.info(this.this$0, "onTasksAppeared");
            }
        };
        try {
            ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
            activityOptionsMakeBasic.setLaunchDisplayId(1);
            ActivityOptionsCompat.setTransientLaunch(activityOptionsMakeBasic);
            this.recentTasks.S(this.pendingIntent, subHomeIntent(), activityOptionsMakeBasic.toBundle(), ContextCompat.getIApplicationThread(this.context), iRecentsAnimationRunner);
            this.stateCallbacks.setState(STATE_ANIMATION_INITIALIZED);
        } catch (RemoteException e3) {
            throw new IllegalStateException(("startSubHomeGestureTransition, " + e3).toString());
        }
    }

    private final Intent subHomeIntent() {
        Intent flags = new Intent("android.intent.action.MAIN").addCategory("android.intent.category.SECONDARY_HOME").setPackage("com.android.systemui").setComponent(new ComponentName("com.android.systemui", "com.android.systemui.subscreen.SubHomeActivity")).setFlags(268500992);
        k.l(flags, "Intent(Intent.ACTION_MAI…AG_ACTIVITY_NO_ANIMATION)");
        return flags;
    }

    private final void updateFlingAnimatedTarget() {
        Matrix matrix = new Matrix();
        float f10 = this.lastProgress;
        matrix.setScale(1.0f - (f10 * 0.2f), 1.0f - (f10 * 0.2f));
        matrix.postTranslate(this.lastProgress * this.deviceState.getExtraDisplayInfo().getDisplaySize().x * 0.1f, (1.0f - this.progress) * this.swipeUpDistance);
        apply(matrix, Math.max(0.0f, (this.progress * 2) - 1.0f));
    }

    private final void updateTarget() {
        Matrix matrix = new Matrix();
        float f10 = this.progress;
        matrix.setScale(1.0f - (f10 * 0.15f), 1.0f - (f10 * 0.15f));
        matrix.postTranslate(this.progress * this.deviceState.getExtraDisplayInfo().getDisplaySize().x * 0.075f, this.progress * this.deviceState.getExtraDisplayInfo().getDisplaySize().y * 0.075f);
        apply(matrix, 1.0f);
    }

    private final void vibrate(int i6) {
        this.vibrator.vibrate(i6 == 3 ? Vibrator.Companion.getVIBRATION_COMMON_V() : Vibrator.Companion.getVIBRATION_COMMON_W());
    }

    public final Context getContext() {
        return this.context;
    }

    public final CoroutineScope getScope() {
        return this.scope;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void onGestureMotionEvent(GestureMotionEvent gestureMotionEvent) {
        Consumer<Boolean> consumer;
        k.m(gestureMotionEvent, "event");
        LogTagBuildersKt.info(this, "onGestureMotionEvent, event=" + gestureMotionEvent);
        if (gestureMotionEvent instanceof GestureMotionEvent.ActionDown) {
            GestureMotionEvent.ActionDown actionDown = (GestureMotionEvent.ActionDown) gestureMotionEvent;
            this.downPos.set(actionDown.getEvent().getX(), actionDown.getEvent().getY());
            return;
        }
        if (gestureMotionEvent instanceof GestureMotionEvent.SwipeUp) {
            pilferPointers();
            startSubHomeGestureTransition();
            return;
        }
        if (gestureMotionEvent instanceof GestureMotionEvent.ActionDrag) {
            this.progress = Math.abs(((GestureMotionEvent.ActionDrag) gestureMotionEvent).getDistanceY()) / this.swipeUpDistance;
            updateTarget();
        } else {
            if (gestureMotionEvent instanceof GestureMotionEvent.FlingUp) {
                Consumer<Boolean> consumer2 = this.finish;
                if (consumer2 != null) {
                    consumer2.accept(Boolean.TRUE);
                    return;
                }
                return;
            }
            if (!(gestureMotionEvent instanceof GestureMotionEvent.ActionUp ? true : gestureMotionEvent instanceof GestureMotionEvent.ActionCancel) || (consumer = this.finish) == null) {
                return;
            }
            consumer.accept(Boolean.valueOf(this.progress >= 0.3f));
        }
    }

    public final void onMotionEvent(MotionEvent motionEvent) {
        k.m(motionEvent, "event");
        this.gestureMotionDetector.onTouchEvent(motionEvent);
    }
}
