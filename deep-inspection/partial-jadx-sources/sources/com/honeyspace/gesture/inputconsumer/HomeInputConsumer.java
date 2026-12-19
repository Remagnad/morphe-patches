package com.honeyspace.gesture.inputconsumer;

import android.content.Context;
import android.view.ViewConfiguration;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.entity.SettledEvent;
import com.honeyspace.gesture.motiondetector.GestureMotionDetector;
import com.honeyspace.gesture.motiondetector.GestureMotionEvent;
import com.honeyspace.gesture.region.RegionManager;
import com.honeyspace.gesture.utils.Vibrator;
import com.honeyspace.sdk.systemui.SystemUiProxy;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.concurrent.CancellationException;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Job;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class HomeInputConsumer extends InputConsumer {
    private final Context context;
    private final boolean enableAssistant;
    private final boolean enableRecentsKeyInject;
    private final boolean enableSearcle;
    private final int extraTouchSlop;
    private Runnable injectAppSwitch;
    private Runnable injectKey;
    private boolean invokeSearcle;
    private Job invokeSearcleJob;
    private final long invokeSearcleTimeout;
    private Job job;
    private boolean keyPressed;
    private final int motionPauseMinDisplacement;
    private final String name;
    private boolean noMoreDetectSearcle;
    private final RegionManager regionManager;
    private final CoroutineScope scope;
    private final um.c sendKeyEvent;
    private boolean startAssistant;
    private final SystemUiProxy systemUiProxy;
    private final Vibrator vibrator;

    /* JADX INFO: renamed from: com.honeyspace.gesture.inputconsumer.HomeInputConsumer$invokeSearcleTimeout$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.inputconsumer.HomeInputConsumer$invokeSearcleTimeout$1", f = "HomeInputConsumer.kt", i = {}, l = {89}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return HomeInputConsumer.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                long j10 = HomeInputConsumer.this.invokeSearcleTimeout;
                this.label = 1;
                if (DelayKt.delay(j10, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            LogTagBuildersKt.info(HomeInputConsumer.this, "invokeSearcle by timeout");
            HomeInputConsumer.this.invokeSearcle();
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.inputconsumer.HomeInputConsumer$startAssistantTimeout$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.inputconsumer.HomeInputConsumer$startAssistantTimeout$1", f = "HomeInputConsumer.kt", i = {}, l = {77}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01551 extends SuspendLambda implements e {
        int label;

        public C01551(Continuation<? super C01551> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return HomeInputConsumer.this.new C01551(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                this.label = 1;
                if (DelayKt.delay(500L, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            LogTagBuildersKt.info(HomeInputConsumer.this, "start assistant by timeout");
            HomeInputConsumer.this.startAssistant();
            HomeInputConsumer.this.cancelAssistantTimeout();
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01551) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public /* synthetic */ HomeInputConsumer(Context context, CoroutineScope coroutineScope, boolean z2, RegionManager regionManager, Vibrator vibrator, boolean z3, boolean z9, SystemUiProxy systemUiProxy, int i6, f fVar) {
        this(context, coroutineScope, z2, regionManager, vibrator, z3, (i6 & 64) != 0 ? false : z9, systemUiProxy);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void cancelAssistantTimeout() {
        Job job = this.job;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.job = null;
    }

    private final void cancelSearcle() {
        if (this.enableSearcle) {
            LogTagBuildersKt.info(this, "cancelSearcle");
            this.noMoreDetectSearcle = true;
            Job job = this.invokeSearcleJob;
            if (job != null) {
                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
            }
            this.systemUiProxy.cancelSearcle();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void injectAppSwitch$lambda$1(HomeInputConsumer homeInputConsumer) {
        k.m(homeInputConsumer, "this$0");
        homeInputConsumer.sendKeyEvent.invoke(187);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void injectKey$lambda$0(HomeInputConsumer homeInputConsumer) {
        k.m(homeInputConsumer, "this$0");
        homeInputConsumer.sendKeyEvent.invoke(3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void invokeSearcle() {
        if (!this.enableSearcle || this.noMoreDetectSearcle) {
            return;
        }
        LogTagBuildersKt.info(this, "invokeSearcle");
        this.noMoreDetectSearcle = true;
        setActivated(true);
        this.invokeSearcle = true;
        this.systemUiProxy.invokeSearcle();
    }

    private final void invokeSearcleTimeout() {
        if (this.noMoreDetectSearcle) {
            return;
        }
        this.invokeSearcleJob = BuildersKt__Builders_commonKt.launch$default(getInputConsumerScope(), null, null, new AnonymousClass1(null), 3, null);
    }

    private final boolean isStartedAssistantOrSearcle() {
        return this.startAssistant || this.invokeSearcle;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void startAssistant() {
        if (this.enableAssistant && getActivated()) {
            cancelSearcle();
            this.startAssistant = true;
            getSettledAction().onSettledEvent(new SettledEvent.StartAssistantEvent());
        }
    }

    private final void startAssistantTimeout() {
        cancelAssistantTimeout();
        this.job = BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C01551(null), 3, null);
    }

    private final void startSearcle() {
        if (this.enableSearcle) {
            LogTagBuildersKt.info(this, "startSearcle");
            this.systemUiProxy.startSearcle();
        }
    }

    public final Context getContext() {
        return this.context;
    }

    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
    public String getName() {
        return this.name;
    }

    public final CoroutineScope getScope() {
        return this.scope;
    }

    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
    public void onGestureMotionEvent(GestureMotionEvent gestureMotionEvent) {
        k.m(gestureMotionEvent, "event");
        if (getCancelByActivated()) {
            LogTagBuildersKt.info(this, "onGestureMotionEvent return by cancelByActivated");
            return;
        }
        if (gestureMotionEvent instanceof GestureMotionEvent.ActionDown) {
            startSearcle();
            return;
        }
        if (gestureMotionEvent instanceof GestureMotionEvent.SwipeUp) {
            this.vibrator.vibrate(Vibrator.Companion.getVIBRATION_COMMON_V());
            setActivated(true);
            invokeSearcleTimeout();
            return;
        }
        if (gestureMotionEvent instanceof GestureMotionEvent.SwipeLeft ? true : gestureMotionEvent instanceof GestureMotionEvent.SwipeRight) {
            cancelSearcle();
            return;
        }
        boolean z2 = gestureMotionEvent instanceof GestureMotionEvent.ActionDragInTaskbar;
        if (z2 ? true : gestureMotionEvent instanceof GestureMotionEvent.ActionDrag) {
            GestureMotionEvent.ActionDrag actionDragAsActionDrag = z2 ? ((GestureMotionEvent.ActionDragInTaskbar) gestureMotionEvent).asActionDrag() : (GestureMotionEvent.ActionDrag) gestureMotionEvent;
            if (this.noMoreDetectSearcle) {
                isNoGestureRegion(actionDragAsActionDrag.getEvent(), RegionManager.RegionType.HOME, this.regionManager);
                return;
            }
            int iMax = Math.max(this.motionPauseMinDisplacement, this.extraTouchSlop);
            boolean z3 = false;
            boolean z9 = Math.abs(actionDragAsActionDrag.getDistanceY()) >= ((float) iMax);
            this.noMoreDetectSearcle = z9;
            if (z9) {
                cancelSearcle();
                startAssistantTimeout();
                return;
            }
            if (actionDragAsActionDrag.isEasyLongPress(iMax)) {
                Job job = this.invokeSearcleJob;
                if (job != null && !job.isCancelled()) {
                    z3 = true;
                }
                if (z3) {
                    return;
                }
            }
            LogTagBuildersKt.info(this, "restart timer: " + actionDragAsActionDrag.getDistanceX() + ", " + actionDragAsActionDrag.getDistanceY());
            Job job2 = this.invokeSearcleJob;
            if (job2 != null) {
                Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
            }
            invokeSearcleTimeout();
            return;
        }
        if (gestureMotionEvent instanceof GestureMotionEvent.ActionCancel) {
            cancelSearcle();
            cancelAssistantTimeout();
            return;
        }
        if (gestureMotionEvent instanceof GestureMotionEvent.ActionUp) {
            cancelSearcle();
            if (getActivated() && !isStartedAssistantOrSearcle() && !getDelegateActivated() && !isNoGestureRegion(((GestureMotionEvent.ActionUp) gestureMotionEvent).getEvent(), RegionManager.RegionType.HOME, this.regionManager)) {
                this.injectKey.run();
            }
            cancelAssistantTimeout();
            return;
        }
        if (gestureMotionEvent instanceof GestureMotionEvent.FlingUp) {
            if (getActivated() || isStartedAssistantOrSearcle() || getDelegateActivated()) {
                return;
            }
            setActivated(true);
            this.injectKey.run();
            return;
        }
        if (!(gestureMotionEvent instanceof GestureMotionEvent.MotionPause)) {
            if (gestureMotionEvent instanceof GestureMotionEvent.LongPress) {
                invokeSearcle();
                return;
            }
            return;
        }
        cancelSearcle();
        if (getActivated() || isStartedAssistantOrSearcle() || getDelegateActivated() || !this.enableRecentsKeyInject) {
            return;
        }
        setActivated(true);
        this.injectAppSwitch.run();
    }

    @Inject
    public HomeInputConsumer(@ApplicationContext Context context, CoroutineScope coroutineScope, boolean z2, RegionManager regionManager, Vibrator vibrator, boolean z3, boolean z9, SystemUiProxy systemUiProxy) {
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        k.m(regionManager, "regionManager");
        k.m(vibrator, "vibrator");
        k.m(systemUiProxy, "systemUiProxy");
        this.context = context;
        this.scope = coroutineScope;
        this.enableAssistant = z2;
        this.regionManager = regionManager;
        this.vibrator = vibrator;
        this.enableSearcle = z3;
        this.enableRecentsKeyInject = z9;
        this.systemUiProxy = systemUiProxy;
        this.name = "HomeInputConsumer";
        this.sendKeyEvent = new HomeInputConsumer$sendKeyEvent$1(this);
        final int i6 = 0;
        this.injectKey = new Runnable(this) { // from class: com.honeyspace.gesture.inputconsumer.a

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ HomeInputConsumer f6218h;

            {
                this.f6218h = this;
            }

            @Override // java.lang.Runnable
            public final void run() {
                int i10 = i6;
                HomeInputConsumer homeInputConsumer = this.f6218h;
                switch (i10) {
                    case 0:
                        HomeInputConsumer.injectKey$lambda$0(homeInputConsumer);
                        break;
                    default:
                        HomeInputConsumer.injectAppSwitch$lambda$1(homeInputConsumer);
                        break;
                }
            }
        };
        final int i10 = 1;
        this.injectAppSwitch = new Runnable(this) { // from class: com.honeyspace.gesture.inputconsumer.a

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ HomeInputConsumer f6218h;

            {
                this.f6218h = this;
            }

            @Override // java.lang.Runnable
            public final void run() {
                int i11 = i10;
                HomeInputConsumer homeInputConsumer = this.f6218h;
                switch (i11) {
                    case 0:
                        HomeInputConsumer.injectKey$lambda$0(homeInputConsumer);
                        break;
                    default:
                        HomeInputConsumer.injectAppSwitch$lambda$1(homeInputConsumer);
                        break;
                }
            }
        };
        this.motionPauseMinDisplacement = context.getResources().getDimensionPixelSize(R.dimen.searcle_detect_min_displacement);
        this.invokeSearcleTimeout = ViewConfiguration.getLongPressTimeout();
        this.extraTouchSlop = GestureMotionDetector.Companion.extraTouchSlop$default(GestureMotionDetector.Companion, context, 0, 2, null);
    }
}
