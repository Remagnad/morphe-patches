package com.honeyspace.gesture.inputconsumer;

import android.content.Context;
import android.view.ViewConfiguration;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.motiondetector.GestureMotionDetector;
import com.honeyspace.gesture.motiondetector.GestureMotionEvent;
import com.honeyspace.sdk.systemui.SystemUiProxy;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.concurrent.CancellationException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Job;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class SearcleInputConsumer extends InputConsumer {
    public static final long AWAIT_RECENTS_ANIMATION_TIME_MS = 10;
    public static final Companion Companion = new Companion(null);
    private final int extraTouchSlop;
    private Job invokeSearcleJob;
    private final long invokeSearcleTimeout;
    private final int motionPauseMinDisplacement;
    private final String name;
    private boolean noMoreDetectSearcle;
    private final SystemUiProxy systemUiProxy;
    private final CoroutineDispatcher transitionDispatcher;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.inputconsumer.SearcleInputConsumer$awaitRecentsAnimationFinished$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.inputconsumer.SearcleInputConsumer", f = "SearcleInputConsumer.kt", i = {0}, l = {89}, m = "awaitRecentsAnimationFinished", n = {"callback"}, s = {"L$0"})
    public static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SearcleInputConsumer.this.awaitRecentsAnimationFinished(null, this);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.inputconsumer.SearcleInputConsumer$invokeSearcle$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.inputconsumer.SearcleInputConsumer$invokeSearcle$1", f = "SearcleInputConsumer.kt", i = {}, l = {115}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01611 extends SuspendLambda implements e {
        int label;

        /* JADX INFO: renamed from: com.honeyspace.gesture.inputconsumer.SearcleInputConsumer$invokeSearcle$1$1, reason: invalid class name and collision with other inner class name */
        public static final class C00201 extends k implements um.a {
            final /* synthetic */ SearcleInputConsumer this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C00201(SearcleInputConsumer searcleInputConsumer) {
                super(0);
                this.this$0 = searcleInputConsumer;
            }

            @Override // um.a
            /* JADX INFO: renamed from: invoke */
            public /* bridge */ /* synthetic */ Object mo181invoke() {
                m72invoke();
                return n.f17980a;
            }

            /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
            public final void m72invoke() {
                this.this$0.systemUiProxy.invokeSearcle();
            }
        }

        public C01611(Continuation<? super C01611> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return SearcleInputConsumer.this.new C01611(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                SearcleInputConsumer searcleInputConsumer = SearcleInputConsumer.this;
                C00201 c00201 = new C00201(searcleInputConsumer);
                this.label = 1;
                if (searcleInputConsumer.awaitRecentsAnimationFinished(c00201, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01611) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.inputconsumer.SearcleInputConsumer$invokeSearcleTimeout$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.inputconsumer.SearcleInputConsumer$invokeSearcleTimeout$1", f = "SearcleInputConsumer.kt", i = {}, l = {39}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01621 extends SuspendLambda implements e {
        int label;

        public C01621(Continuation<? super C01621> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return SearcleInputConsumer.this.new C01621(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                long j10 = SearcleInputConsumer.this.invokeSearcleTimeout;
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
            LogTagBuildersKt.info(SearcleInputConsumer.this, "invokeSearcle by timeout");
            SearcleInputConsumer.this.invokeSearcle();
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01621) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public SearcleInputConsumer(@ApplicationContext Context context, CoroutineDispatcher coroutineDispatcher, SystemUiProxy systemUiProxy) {
        gi.k.m(context, "context");
        gi.k.m(coroutineDispatcher, "transitionDispatcher");
        gi.k.m(systemUiProxy, "systemUiProxy");
        this.transitionDispatcher = coroutineDispatcher;
        this.systemUiProxy = systemUiProxy;
        this.name = "SearcleInputConsumer";
        this.motionPauseMinDisplacement = context.getResources().getDimensionPixelSize(R.dimen.searcle_detect_min_displacement);
        this.invokeSearcleTimeout = ViewConfiguration.getLongPressTimeout();
        this.extraTouchSlop = GestureMotionDetector.Companion.extraTouchSlop$default(GestureMotionDetector.Companion, context, 0, 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object awaitRecentsAnimationFinished(um.a aVar, Continuation<? super n> continuation) {
        AnonymousClass1 anonymousClass1;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            int i6 = anonymousClass1.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label = i6 - Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(continuation);
        }
        Object obj = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = anonymousClass1.label;
        try {
            if (i10 == 0) {
                uh.a.l0(obj);
                anonymousClass1.L$0 = aVar;
                anonymousClass1.label = 1;
                if (DelayKt.delay(10L, anonymousClass1) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                aVar = (um.a) anonymousClass1.L$0;
                uh.a.l0(obj);
            }
            aVar.mo181invoke();
            return n.f17980a;
        } catch (Throwable th2) {
            aVar.mo181invoke();
            throw th2;
        }
    }

    private final void cancelSearcle() {
        LogTagBuildersKt.info(this, "cancelSearcle");
        this.noMoreDetectSearcle = true;
        Job job = this.invokeSearcleJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.systemUiProxy.cancelSearcle();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void invokeSearcle() {
        if (this.noMoreDetectSearcle) {
            return;
        }
        LogTagBuildersKt.info(this, "invokeSearcle");
        this.noMoreDetectSearcle = true;
        setActivated(true);
        BuildersKt__Builders_commonKt.launch$default(getInputConsumerScope(), this.transitionDispatcher, null, new C01611(null), 2, null);
    }

    private final void invokeSearcleTimeout() {
        if (this.noMoreDetectSearcle) {
            return;
        }
        this.invokeSearcleJob = BuildersKt__Builders_commonKt.launch$default(getInputConsumerScope(), null, null, new C01621(null), 3, null);
    }

    private final void startSearcle() {
        LogTagBuildersKt.info(this, "startSearcle");
        this.systemUiProxy.startSearcle();
    }

    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
    public String getName() {
        return this.name;
    }

    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
    public void onGestureMotionEvent(GestureMotionEvent gestureMotionEvent) {
        gi.k.m(gestureMotionEvent, "event");
        if (gestureMotionEvent instanceof GestureMotionEvent.ActionDown) {
            startSearcle();
            return;
        }
        if (gestureMotionEvent instanceof GestureMotionEvent.SwipeUp) {
            invokeSearcleTimeout();
            return;
        }
        if (gestureMotionEvent instanceof GestureMotionEvent.SwipeLeft ? true : gestureMotionEvent instanceof GestureMotionEvent.SwipeRight ? true : gestureMotionEvent instanceof GestureMotionEvent.MotionPause ? true : gestureMotionEvent instanceof GestureMotionEvent.ActionCancel ? true : gestureMotionEvent instanceof GestureMotionEvent.ActionUp) {
            cancelSearcle();
            return;
        }
        boolean z2 = gestureMotionEvent instanceof GestureMotionEvent.ActionDragInTaskbar;
        if (!(z2 ? true : gestureMotionEvent instanceof GestureMotionEvent.ActionDrag)) {
            if (gestureMotionEvent instanceof GestureMotionEvent.LongPress) {
                LogTagBuildersKt.info(this, "long press: invokeSearcle");
                invokeSearcle();
                return;
            }
            return;
        }
        if (this.noMoreDetectSearcle) {
            return;
        }
        GestureMotionEvent.ActionDrag actionDragAsActionDrag = z2 ? ((GestureMotionEvent.ActionDragInTaskbar) gestureMotionEvent).asActionDrag() : (GestureMotionEvent.ActionDrag) gestureMotionEvent;
        int iMax = Math.max(this.motionPauseMinDisplacement, this.extraTouchSlop);
        boolean z3 = false;
        boolean z9 = Math.abs(actionDragAsActionDrag.getDistanceY()) >= ((float) iMax);
        this.noMoreDetectSearcle = z9;
        if (z9) {
            cancelSearcle();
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
    }
}
