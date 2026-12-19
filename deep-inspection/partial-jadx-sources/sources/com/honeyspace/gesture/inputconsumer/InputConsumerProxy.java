package com.honeyspace.gesture.inputconsumer;

import android.graphics.Point;
import android.view.InputEvent;
import android.view.MotionEvent;
import com.android.systemui.shared.system.InputConsumerController;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.usecase.DisplayRotationUseCase;
import com.honeyspace.gesture.utils.RoleComponentObserver;
import com.honeyspace.ui.common.gesture.GestureTouchEventTrackerImpl;
import gi.k;
import javax.inject.Inject;
import javax.inject.Provider;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class InputConsumerProxy implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final float EDGE_WIDTH_RATIO = 0.04f;
    private InputConsumerController controller;
    private final DisplayRotationUseCase displayRotationUseCase;
    private Point displaySize;
    private Runnable endListenerCallback;
    private final GestureTouchEventTrackerImpl gestureTouchEventTracker;
    private final CoroutineDispatcher mainDispatcher;
    private final mm.d roleComponentObserver$delegate;

    @Inject
    public Provider<RoleComponentObserver> roleComponentObserverProvider;
    private final CoroutineScope scope;
    private final String tag;
    private boolean touchInProgress;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.inputconsumer.InputConsumerProxy$sendToInputProxy$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.inputconsumer.InputConsumerProxy$sendToInputProxy$1", f = "InputConsumerProxy.kt", i = {}, l = {101, 102}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ boolean $forRecent;
        final /* synthetic */ MotionEvent $obtainEvent;
        int label;
        final /* synthetic */ InputConsumerProxy this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(MotionEvent motionEvent, InputConsumerProxy inputConsumerProxy, boolean z2, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$obtainEvent = motionEvent;
            this.this$0 = inputConsumerProxy;
            this.$forRecent = z2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$obtainEvent, this.this$0, this.$forRecent, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                if (this.$obtainEvent.getActionMasked() == 0) {
                    InputConsumerProxy inputConsumerProxy = this.this$0;
                    MotionEvent motionEvent = this.$obtainEvent;
                    k.l(motionEvent, "obtainEvent");
                    if (!inputConsumerProxy.inEdgeHandleRegion(motionEvent) && this.this$0.displayRotationUseCase.rotationSame() && this.this$0.getRoleComponentObserver().isDefaultHome()) {
                        this.this$0.touchInProgress = true;
                        LogTagBuildersKt.info(this.this$0, "touchInProgress true");
                    }
                }
                if (this.this$0.touchInProgress) {
                    if (this.$forRecent) {
                        MutableSharedFlow<MotionEvent> eventForRecent = this.this$0.gestureTouchEventTracker.getEventForRecent();
                        MotionEvent motionEvent2 = this.$obtainEvent;
                        k.l(motionEvent2, "obtainEvent");
                        this.label = 1;
                        if (eventForRecent.emit(motionEvent2, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    } else {
                        MutableSharedFlow<MotionEvent> eventForHome = this.this$0.gestureTouchEventTracker.getEventForHome();
                        MotionEvent motionEvent3 = this.$obtainEvent;
                        k.l(motionEvent3, "obtainEvent");
                        this.label = 2;
                        if (eventForHome.emit(motionEvent3, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                }
                return n.f17980a;
            }
            if (i6 != 1 && i6 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            if (this.$obtainEvent.getActionMasked() == 1 || this.$obtainEvent.getActionMasked() == 3) {
                this.this$0.touchInProgress = false;
                LogTagBuildersKt.info(this.this$0, "touchInProgress false");
                Runnable runnable = this.this$0.endListenerCallback;
                if (runnable != null) {
                    runnable.run();
                }
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.inputconsumer.InputConsumerProxy$sendToRecentsMotionEvent$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.inputconsumer.InputConsumerProxy$sendToRecentsMotionEvent$1", f = "InputConsumerProxy.kt", i = {}, l = {80}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01571 extends SuspendLambda implements e {
        final /* synthetic */ MotionEvent $event;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01571(MotionEvent motionEvent, Continuation<? super C01571> continuation) {
            super(2, continuation);
            this.$event = motionEvent;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return InputConsumerProxy.this.new C01571(this.$event, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow<MotionEvent> eventForGestureArea = InputConsumerProxy.this.gestureTouchEventTracker.getEventForGestureArea();
                MotionEvent motionEvent = this.$event;
                this.label = 1;
                if (eventForGestureArea.emit(motionEvent, this) == coroutine_suspended) {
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
            return ((C01571) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public InputConsumerProxy(CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, GestureTouchEventTrackerImpl gestureTouchEventTrackerImpl, DisplayRotationUseCase displayRotationUseCase) {
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "mainDispatcher");
        k.m(gestureTouchEventTrackerImpl, "gestureTouchEventTracker");
        k.m(displayRotationUseCase, "displayRotationUseCase");
        this.scope = coroutineScope;
        this.mainDispatcher = coroutineDispatcher;
        this.gestureTouchEventTracker = gestureTouchEventTrackerImpl;
        this.displayRotationUseCase = displayRotationUseCase;
        this.tag = "InputConsumerProxy";
        this.roleComponentObserver$delegate = k.G(new InputConsumerProxy$roleComponentObserver$2(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void end$lambda$0(InputConsumerProxy inputConsumerProxy) {
        k.m(inputConsumerProxy, "this$0");
        inputConsumerProxy.endListening();
    }

    private final void endListening() {
        LogTagBuildersKt.info(this, "end");
        InputConsumerController inputConsumerController = this.controller;
        if (inputConsumerController != null) {
            inputConsumerController.setInputListener(null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final RoleComponentObserver getRoleComponentObserver() {
        Object value = this.roleComponentObserver$delegate.getValue();
        k.l(value, "<get-roleComponentObserver>(...)");
        return (RoleComponentObserver) value;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean inEdgeHandleRegion(MotionEvent motionEvent) {
        Point point = this.displaySize;
        if (point != null) {
            return motionEvent.getX() < ((float) point.x) * EDGE_WIDTH_RATIO || motionEvent.getX() > ((float) point.x) * 0.96f;
        }
        k.Z("displaySize");
        throw null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean sendToHomeInputProxy(InputEvent inputEvent) {
        return sendToInputProxy$default(this, inputEvent, false, 2, null);
    }

    private final boolean sendToInputProxy(InputEvent inputEvent, boolean z2) {
        if (!(inputEvent instanceof MotionEvent)) {
            return false;
        }
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.mainDispatcher, null, new AnonymousClass1(MotionEvent.obtain((MotionEvent) inputEvent), this, z2, null), 2, null);
        return true;
    }

    public static /* synthetic */ boolean sendToInputProxy$default(InputConsumerProxy inputConsumerProxy, InputEvent inputEvent, boolean z2, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            z2 = false;
        }
        return inputConsumerProxy.sendToInputProxy(inputEvent, z2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean sendToRecentInputProxy(InputEvent inputEvent) {
        return sendToInputProxy(inputEvent, true);
    }

    public final void end() {
        if (this.touchInProgress) {
            this.endListenerCallback = new androidx.activity.b(16, this);
        } else {
            endListening();
        }
    }

    public final InputConsumerController getController() {
        return this.controller;
    }

    public final Provider<RoleComponentObserver> getRoleComponentObserverProvider() {
        Provider<RoleComponentObserver> provider = this.roleComponentObserverProvider;
        if (provider != null) {
            return provider;
        }
        k.Z("roleComponentObserverProvider");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void sendLauncher(Point point) {
        k.m(point, "displaySize");
        LogTagBuildersKt.info(this, "start launcher proxy");
        this.displaySize = point;
        this.endListenerCallback = null;
        InputConsumerController inputConsumerController = this.controller;
        if (inputConsumerController != null) {
            inputConsumerController.setInputListener(new d(this, 0));
        }
    }

    public final void sendRecent(Point point) {
        k.m(point, "displaySize");
        LogTagBuildersKt.info(this, "start recent proxy");
        this.displaySize = point;
        this.endListenerCallback = null;
        InputConsumerController inputConsumerController = this.controller;
        if (inputConsumerController != null) {
            inputConsumerController.setInputListener(new d(this, 1));
        }
    }

    public final void sendToRecentsMotionEvent(MotionEvent motionEvent) {
        k.m(motionEvent, "event");
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.mainDispatcher, null, new C01571(motionEvent, null), 2, null);
    }

    public final void setController(InputConsumerController inputConsumerController) {
        this.controller = inputConsumerController;
    }

    public final void setRoleComponentObserverProvider(Provider<RoleComponentObserver> provider) {
        k.m(provider, "<set-?>");
        this.roleComponentObserverProvider = provider;
    }
}
