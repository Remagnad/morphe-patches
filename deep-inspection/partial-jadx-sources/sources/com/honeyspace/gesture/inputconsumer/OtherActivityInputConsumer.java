package com.honeyspace.gesture.inputconsumer;

import android.content.Context;
import android.graphics.PointF;
import android.graphics.RectF;
import android.view.MotionEvent;
import androidx.fragment.app.y;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.gesture.entity.ActionEvent;
import com.honeyspace.gesture.entity.DeviceState;
import com.honeyspace.gesture.entity.SettledEvent;
import com.honeyspace.gesture.motiondetector.GestureMotionDetector;
import com.honeyspace.gesture.motiondetector.GestureMotionEvent;
import com.honeyspace.gesture.region.RegionPosition;
import com.honeyspace.gesture.usecase.TopTaskUseCase;
import com.honeyspace.gesture.utils.Vibrator;
import com.honeyspace.sdk.HoneySystemController;
import dagger.hilt.EntryPoints;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.SharedFlowKt;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class OtherActivityInputConsumer extends InputConsumer {
    public static final Companion Companion = new Companion(null);
    public static final float QUICK_SWITCH_DISPLAY_THRESHOLD = 0.9f;
    private MutableStateFlow<Boolean> _motionPaused;
    private final int actionDownRunningTaskId;
    private final Context context;
    private final DeviceState deviceState;
    private final PointF downPos;
    private final boolean enableGestureHomeVibration;
    private final int extraTouchSlop;
    private boolean flingDown;
    private final float flingThreshold;
    private boolean flingUp;
    private final RectF insensitiveRegion;
    private final um.a isCreatedOverlayWindow;
    private final mm.d isDeferredDown$delegate;
    private final boolean isDisableQuickSwitch;
    private boolean isFinishTaskMoveAnimation;
    private final mm.d isInDeferredRegion$delegate;
    private boolean isStartTaskMoveAnimation;
    private boolean longPress;
    private final MutableSharedFlow<GestureMotionEvent> motionEvent;
    private boolean multiTouched;
    private final String name;
    private final RegionPosition regionPosition;
    private final CoroutineScope scope;
    private boolean singleTapUp;
    private final boolean systemDeferredDown;
    private final TopTaskUseCase topTaskUseCase;
    private Vibrator vibrator;

    /* JADX INFO: renamed from: com.honeyspace.gesture.inputconsumer.OtherActivityInputConsumer$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.inputconsumer.OtherActivityInputConsumer$1", f = "OtherActivityInputConsumer.kt", i = {}, l = {77}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        private /* synthetic */ Object L$0;
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass1 anonymousClass1 = OtherActivityInputConsumer.this.new AnonymousClass1(continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                final CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
                final MutableStateFlow mutableStateFlow = OtherActivityInputConsumer.this._motionPaused;
                Flow<Boolean> flow = new Flow<Boolean>() { // from class: com.honeyspace.gesture.inputconsumer.OtherActivityInputConsumer$1$invokeSuspend$$inlined$filter$1

                    /* JADX INFO: renamed from: com.honeyspace.gesture.inputconsumer.OtherActivityInputConsumer$1$invokeSuspend$$inlined$filter$1$2, reason: invalid class name */
                    public static final class AnonymousClass2<T> implements FlowCollector {
                        final /* synthetic */ FlowCollector $this_unsafeFlow;

                        /* JADX INFO: renamed from: com.honeyspace.gesture.inputconsumer.OtherActivityInputConsumer$1$invokeSuspend$$inlined$filter$1$2$1, reason: invalid class name */
                        @DebugMetadata(c = "com.honeyspace.gesture.inputconsumer.OtherActivityInputConsumer$1$invokeSuspend$$inlined$filter$1$2", f = "OtherActivityInputConsumer.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
                        public static final class AnonymousClass1 extends ContinuationImpl {
                            Object L$0;
                            Object L$1;
                            int label;
                            /* synthetic */ Object result;

                            public AnonymousClass1(Continuation continuation) {
                                super(continuation);
                            }

                            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                            public final Object invokeSuspend(Object obj) {
                                this.result = obj;
                                this.label |= Integer.MIN_VALUE;
                                return AnonymousClass2.this.emit(null, this);
                            }
                        }

                        public AnonymousClass2(FlowCollector flowCollector) {
                            this.$this_unsafeFlow = flowCollector;
                        }

                        /* JADX WARN: Code duplicated, block: B:7:0x0013  */
                        @Override // kotlinx.coroutines.flow.FlowCollector
                        public final Object emit(Object obj, Continuation continuation) {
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
                            Object obj2 = anonymousClass1.result;
                            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                            int i10 = anonymousClass1.label;
                            if (i10 == 0) {
                                uh.a.l0(obj2);
                                FlowCollector flowCollector = this.$this_unsafeFlow;
                                if (((Boolean) obj).booleanValue()) {
                                    anonymousClass1.label = 1;
                                    if (flowCollector.emit(obj, anonymousClass1) == coroutine_suspended) {
                                        return coroutine_suspended;
                                    }
                                }
                            } else {
                                if (i10 != 1) {
                                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                                }
                                uh.a.l0(obj2);
                            }
                            return n.f17980a;
                        }
                    }

                    @Override // kotlinx.coroutines.flow.Flow
                    public Object collect(FlowCollector<? super Boolean> flowCollector, Continuation continuation) {
                        Object objCollect = mutableStateFlow.collect(new AnonymousClass2(flowCollector), continuation);
                        return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : n.f17980a;
                    }
                };
                final OtherActivityInputConsumer otherActivityInputConsumer = OtherActivityInputConsumer.this;
                FlowCollector<? super Boolean> flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.inputconsumer.OtherActivityInputConsumer.1.2
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit(((Boolean) obj2).booleanValue(), (Continuation<? super n>) continuation);
                    }

                    public final Object emit(boolean z2, Continuation<? super n> continuation) {
                        otherActivityInputConsumer.getVibrator().vibrate(Vibrator.Companion.getVIBRATION_COMMON_W());
                        CoroutineScopeKt.cancel$default(coroutineScope, null, 1, null);
                        return n.f17980a;
                    }
                };
                this.label = 1;
                if (flow.collect(flowCollector, this) == coroutine_suspended) {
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
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.inputconsumer.OtherActivityInputConsumer$isDeferredDown$2, reason: invalid class name */
    public static final class AnonymousClass2 extends k implements um.a {
        public AnonymousClass2() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public final Boolean mo181invoke() {
            return Boolean.valueOf(OtherActivityInputConsumer.this.systemDeferredDown || OtherActivityInputConsumer.this.getUseKeyInject() || OtherActivityInputConsumer.this.getSystemController().isRunning(HoneySystemController.RunningTransition.APP_LAUNCH) || OtherActivityInputConsumer.this.isInDeferredRegion());
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.inputconsumer.OtherActivityInputConsumer$isInDeferredRegion$2, reason: invalid class name and case insensitive filesystem */
    public static final class C01582 extends k implements um.a {
        public C01582() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public final Boolean mo181invoke() {
            return Boolean.valueOf(OtherActivityInputConsumer.this.insensitiveRegion.contains(OtherActivityInputConsumer.this.downPos.x, OtherActivityInputConsumer.this.downPos.y));
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.inputconsumer.OtherActivityInputConsumer$onGestureMotionEvent$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.inputconsumer.OtherActivityInputConsumer$onGestureMotionEvent$1", f = "OtherActivityInputConsumer.kt", i = {}, l = {114}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01591 extends SuspendLambda implements e {
        final /* synthetic */ GestureMotionEvent $event;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01591(GestureMotionEvent gestureMotionEvent, Continuation<? super C01591> continuation) {
            super(2, continuation);
            this.$event = gestureMotionEvent;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return OtherActivityInputConsumer.this.new C01591(this.$event, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                LogTagBuildersKt.info(OtherActivityInputConsumer.this, "motionEvent = " + this.$event);
                MutableSharedFlow mutableSharedFlow = OtherActivityInputConsumer.this.motionEvent;
                GestureMotionEvent gestureMotionEvent = this.$event;
                this.label = 1;
                if (mutableSharedFlow.emit(gestureMotionEvent, this) == coroutine_suspended) {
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
            return ((C01591) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.inputconsumer.OtherActivityInputConsumer$startCollect$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.inputconsumer.OtherActivityInputConsumer$startCollect$1", f = "OtherActivityInputConsumer.kt", i = {}, l = {142}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01601 extends SuspendLambda implements e {
        private /* synthetic */ Object L$0;
        int label;

        public C01601(Continuation<? super C01601> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            C01601 c01601 = OtherActivityInputConsumer.this.new C01601(continuation);
            c01601.L$0 = obj;
            return c01601;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
                MutableSharedFlow mutableSharedFlow = OtherActivityInputConsumer.this.motionEvent;
                C00191 c00191 = new C00191(OtherActivityInputConsumer.this, coroutineScope);
                this.label = 1;
                if (mutableSharedFlow.collect(c00191, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            throw new y();
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01601) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }

        /* JADX INFO: renamed from: com.honeyspace.gesture.inputconsumer.OtherActivityInputConsumer$startCollect$1$1, reason: invalid class name and collision with other inner class name */
        public static final class C00191<T> implements FlowCollector {
            final /* synthetic */ CoroutineScope $$this$launch;
            final /* synthetic */ OtherActivityInputConsumer this$0;

            public C00191(OtherActivityInputConsumer otherActivityInputConsumer, CoroutineScope coroutineScope) {
                this.this$0 = otherActivityInputConsumer;
                this.$$this$launch = coroutineScope;
            }

            /* JADX WARN: Code duplicated, block: B:7:0x0013  */
            public final Object emit(GestureMotionEvent gestureMotionEvent, Continuation<? super n> continuation) {
                OtherActivityInputConsumer$startCollect$1$1$emit$1 otherActivityInputConsumer$startCollect$1$1$emit$1;
                if (continuation instanceof OtherActivityInputConsumer$startCollect$1$1$emit$1) {
                    otherActivityInputConsumer$startCollect$1$1$emit$1 = (OtherActivityInputConsumer$startCollect$1$1$emit$1) continuation;
                    int i6 = otherActivityInputConsumer$startCollect$1$1$emit$1.label;
                    if ((i6 & Integer.MIN_VALUE) != 0) {
                        otherActivityInputConsumer$startCollect$1$1$emit$1.label = i6 - Integer.MIN_VALUE;
                    } else {
                        otherActivityInputConsumer$startCollect$1$1$emit$1 = new OtherActivityInputConsumer$startCollect$1$1$emit$1(this, continuation);
                    }
                } else {
                    otherActivityInputConsumer$startCollect$1$1$emit$1 = new OtherActivityInputConsumer$startCollect$1$1$emit$1(this, continuation);
                }
                Object obj = otherActivityInputConsumer$startCollect$1$1$emit$1.result;
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i10 = otherActivityInputConsumer$startCollect$1$1$emit$1.label;
                n nVar = n.f17980a;
                if (i10 == 0) {
                    uh.a.l0(obj);
                    LogTagBuildersKt.info(this.this$0, "collect " + gestureMotionEvent);
                    if (this.this$0.getCancelByActivated()) {
                        LogTagBuildersKt.info(this.this$0, "collect cancel by activated");
                        CoroutineScopeKt.cancel$default(this.$$this$launch, null, 1, null);
                        return nVar;
                    }
                    if (gestureMotionEvent instanceof GestureMotionEvent.SwipeLeft) {
                        if (this.this$0.isDisableQuickSwitch) {
                            this.this$0.finishTaskMoveAnimation();
                            CoroutineScopeKt.cancel$default(this.$$this$launch, null, 1, null);
                            return nVar;
                        }
                        this.this$0.activate();
                        if (this.this$0.isDeferredDown()) {
                            OtherActivityInputConsumer.startTaskMoveAnimation$default(this.this$0, ((GestureMotionEvent.SwipeLeft) gestureMotionEvent).getEvent(), 0, 2, null);
                        }
                        this.this$0.getAction().onActionEvent(new ActionEvent.AppearTaskList(false, ((GestureMotionEvent.SwipeLeft) gestureMotionEvent).getEvent()));
                    } else if (gestureMotionEvent instanceof GestureMotionEvent.SwipeRight) {
                        if (this.this$0.isDisableQuickSwitch) {
                            this.this$0.finishTaskMoveAnimation();
                            CoroutineScopeKt.cancel$default(this.$$this$launch, null, 1, null);
                            return nVar;
                        }
                        this.this$0.activate();
                        if (this.this$0.isDeferredDown()) {
                            OtherActivityInputConsumer.startTaskMoveAnimation$default(this.this$0, ((GestureMotionEvent.SwipeRight) gestureMotionEvent).getEvent(), 0, 2, null);
                        }
                        this.this$0.getAction().onActionEvent(new ActionEvent.AppearTaskList(false, ((GestureMotionEvent.SwipeRight) gestureMotionEvent).getEvent()));
                    } else {
                        if (gestureMotionEvent instanceof GestureMotionEvent.SwipeDown) {
                            this.this$0.finishTaskMoveAnimation();
                            CoroutineScopeKt.cancel$default(this.$$this$launch, null, 1, null);
                            return nVar;
                        }
                        if (gestureMotionEvent instanceof GestureMotionEvent.SwipeUp) {
                            if (this.this$0.getUseKeyInject()) {
                                this.this$0.finishTaskMoveAnimation();
                                CoroutineScopeKt.cancel$default(this.$$this$launch, null, 1, null);
                                return nVar;
                            }
                            this.this$0.activate();
                            if (this.this$0.isDeferredDown()) {
                                this.this$0.startTaskMoveAnimation(((GestureMotionEvent.SwipeUp) gestureMotionEvent).getEvent(), this.this$0.extraTouchSlop);
                            }
                        } else if (gestureMotionEvent instanceof GestureMotionEvent.ActionDrag) {
                            this.this$0.moveRecentsAnimation(((GestureMotionEvent.ActionDrag) gestureMotionEvent).getEvent());
                        } else if (gestureMotionEvent instanceof GestureMotionEvent.MotionPause) {
                            MutableStateFlow mutableStateFlow = this.this$0._motionPaused;
                            Boolean boolBoxBoolean = Boxing.boxBoolean(((GestureMotionEvent.MotionPause) gestureMotionEvent).isPaused());
                            otherActivityInputConsumer$startCollect$1$1$emit$1.L$0 = this;
                            otherActivityInputConsumer$startCollect$1$1$emit$1.L$1 = gestureMotionEvent;
                            otherActivityInputConsumer$startCollect$1$1$emit$1.label = 1;
                            if (mutableStateFlow.emit(boolBoxBoolean, otherActivityInputConsumer$startCollect$1$1$emit$1) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        } else if (gestureMotionEvent instanceof GestureMotionEvent.FlingUp) {
                            if (this.this$0.getUseKeyInject() && !this.this$0.getActivated()) {
                                this.this$0.finishTaskMoveAnimation();
                                CoroutineScopeKt.cancel$default(this.$$this$launch, null, 1, null);
                                return nVar;
                            }
                            this.this$0.flingUp = true;
                        } else if (gestureMotionEvent instanceof GestureMotionEvent.FlingDown) {
                            this.this$0.flingDown = true;
                        } else if (gestureMotionEvent instanceof GestureMotionEvent.ActionCancel) {
                            this.this$0.finishTaskMoveAnimation();
                        } else if (gestureMotionEvent instanceof GestureMotionEvent.SingleTapUp) {
                            this.this$0.singleTapUp = true;
                        } else if (gestureMotionEvent instanceof GestureMotionEvent.LongPress) {
                            this.this$0.longPress = true;
                        } else if (gestureMotionEvent instanceof GestureMotionEvent.ActionUp) {
                            OtherActivityInputConsumer otherActivityInputConsumer = this.this$0;
                            LogTagBuildersKt.info(otherActivityInputConsumer, "action up: " + otherActivityInputConsumer._motionPaused.getValue() + " " + this.this$0.isStartTaskMoveAnimation);
                            this.this$0.getAction().onActionEvent(new ActionEvent.WallPaperAnimationStart());
                            if (((Boolean) this.this$0._motionPaused.getValue()).booleanValue()) {
                                if (!this.this$0.isStartTaskMoveAnimation) {
                                    this.this$0.activate();
                                    OtherActivityInputConsumer.startTaskMoveAnimation$default(this.this$0, ((GestureMotionEvent.ActionUp) gestureMotionEvent).getEvent(), 0, 2, null);
                                }
                                this.this$0.getAction().onActionEvent(new ActionEvent.AppearTaskList(true, ((GestureMotionEvent.ActionUp) gestureMotionEvent).getEvent()));
                                this.this$0.getAction().onActionEvent(new ActionEvent.StartRecentsActivity());
                                this.this$0.getAction().onActionEvent(new ActionEvent.StartRecentsScreenAnimation());
                                this.this$0.getAction().onActionEvent(new ActionEvent.RequestTaskViewPosition(false, 1, null));
                            } else {
                                GestureMotionEvent.ActionUp actionUp = (GestureMotionEvent.ActionUp) gestureMotionEvent;
                                if (this.this$0.isQuickSwitchAction(actionUp.getEvent(), actionUp.getVelocityX(), actionUp.getVelocityY())) {
                                    if (!this.this$0.isStartTaskMoveAnimation) {
                                        this.this$0.activate();
                                        OtherActivityInputConsumer.startTaskMoveAnimation$default(this.this$0, actionUp.getEvent(), 0, 2, null);
                                    }
                                    this.this$0.getAction().onActionEvent(new ActionEvent.StartQuickSwitchLaunchTask(this.this$0.getQuickSwitchVelocity(actionUp.getVelocityX(), actionUp.getVelocityY()), actionUp.getEvent(), false, 4, null));
                                    return nVar;
                                }
                                if (this.this$0.isNotActivatedWhenOverlayWindowExist()) {
                                    LogTagBuildersKt.info(this.this$0, "isNotActivatedWhenOverlayWindowExist");
                                    this.this$0.getAction().onActionEvent(new ActionEvent.StartQuickSwitchLaunchTask(0.0f, actionUp.getEvent(), false, 4, null));
                                    return nVar;
                                }
                                if (!this.this$0.singleTapUp && !this.this$0.longPress && !this.this$0.multiTouched && !this.this$0.flingDown) {
                                    OtherActivityInputConsumer otherActivityInputConsumer2 = this.this$0;
                                    LogTagBuildersKt.info(otherActivityInputConsumer2, "startCollect, StartHomeScreenAnimation flingUp = " + otherActivityInputConsumer2.flingUp + ", activated = " + this.this$0.getActivated());
                                    if (!this.this$0.isStartTaskMoveAnimation) {
                                        this.this$0.activate();
                                        OtherActivityInputConsumer.startTaskMoveAnimation$default(this.this$0, actionUp.getEvent(), 0, 2, null);
                                    }
                                    this.this$0.getAction().onActionEvent(new ActionEvent.StartHomeScreenAnimation());
                                    this.this$0.closeSystemWindows(ActivityManagerWrapper.CLOSE_SYSTEM_WINDOWS_REASON_HOME_KEY);
                                    if (this.this$0.enableGestureHomeVibration) {
                                        this.this$0.getVibrator().vibrate(Vibrator.Companion.getVIBRATION_COMMON_V());
                                    }
                                }
                            }
                            this.this$0.finishTaskMoveAnimation();
                        }
                    }
                    return nVar;
                }
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                gestureMotionEvent = (GestureMotionEvent) otherActivityInputConsumer$startCollect$1$1$emit$1.L$1;
                this = (C00191) otherActivityInputConsumer$startCollect$1$1$emit$1.L$0;
                uh.a.l0(obj);
                if (this.this$0.isStartTaskMoveAnimation) {
                    this.this$0.getAction().onActionEvent(new ActionEvent.AppearTaskList(true, ((GestureMotionEvent.MotionPause) gestureMotionEvent).getEvent()));
                    return nVar;
                }
                LogTagBuildersKt.info(this.this$0, "Not started TaskMoveAnimation, AppearTaskList skipped.");
                return nVar;
            }

            @Override // kotlinx.coroutines.flow.FlowCollector
            public /* bridge */ /* synthetic */ Object emit(Object obj, Continuation continuation) {
                return emit((GestureMotionEvent) obj, (Continuation<? super n>) continuation);
            }
        }
    }

    public OtherActivityInputConsumer(CoroutineScope coroutineScope, Context context, TopTaskUseCase topTaskUseCase, DeviceState deviceState, int i6, boolean z2, Vibrator vibrator, boolean z3, RegionPosition regionPosition, RectF rectF, um.a aVar, boolean z9) {
        gi.k.m(coroutineScope, "scope");
        gi.k.m(context, "context");
        gi.k.m(topTaskUseCase, "topTaskUseCase");
        gi.k.m(deviceState, "deviceState");
        gi.k.m(vibrator, "vibrator");
        gi.k.m(regionPosition, "regionPosition");
        gi.k.m(rectF, "insensitiveRegion");
        gi.k.m(aVar, "isCreatedOverlayWindow");
        this.scope = coroutineScope;
        this.context = context;
        this.topTaskUseCase = topTaskUseCase;
        this.deviceState = deviceState;
        this.actionDownRunningTaskId = i6;
        this.isDisableQuickSwitch = z2;
        this.vibrator = vibrator;
        this.systemDeferredDown = z3;
        this.regionPosition = regionPosition;
        this.insensitiveRegion = rectF;
        this.isCreatedOverlayWindow = aVar;
        this.enableGestureHomeVibration = z9;
        this.name = "OtherActivityInputConsumer";
        this.motionEvent = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this.downPos = new PointF();
        this._motionPaused = StateFlowKt.MutableStateFlow(Boolean.FALSE);
        this.isDeferredDown$delegate = gi.k.G(new AnonymousClass2());
        this.isInDeferredRegion$delegate = gi.k.G(new C01582());
        BuildersKt__Builders_commonKt.launch$default(getInputConsumerScope(), null, null, new AnonymousClass1(null), 3, null);
        GestureMotionDetector.Companion companion = GestureMotionDetector.Companion;
        this.flingThreshold = companion.flingThreshold(context);
        this.extraTouchSlop = GestureMotionDetector.Companion.extraTouchSlop$default(companion, context, 0, 2, null);
    }

    private final void actionStartTaskMoveAnimation(MotionEvent motionEvent, int i6) {
        getAction().onActionEvent(new ActionEvent.StartTaskMoveAnimation(this.topTaskUseCase.taskId(), this.deviceState.getDisplaySize(), motionEvent, this.downPos, this.actionDownRunningTaskId, i6));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void activate() {
        if (getActivated()) {
            return;
        }
        setActivated(true);
        closeSystemWindows("recentapps");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void closeSystemWindows(String str) {
        getSettledAction().onSettledEvent(new SettledEvent.CloseSystemWindowEvent(str));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final float getQuickSwitchVelocity(float f10, float f11) {
        RegionPosition regionPosition = this.regionPosition;
        if (regionPosition instanceof RegionPosition.RIGHT) {
            return f11 * (-1.0f);
        }
        return regionPosition instanceof RegionPosition.LEFT ? f11 : f10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final HoneySystemController getSystemController() {
        return HoneySpaceUtility.DefaultImpls.getHoneySystemController$default(((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.context), SingletonEntryPoint.class)).getHoneySpaceUtility(), 0, 1, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isDeferredDown() {
        return ((Boolean) this.isDeferredDown$delegate.getValue()).booleanValue();
    }

    private final boolean isFlingHorizontal(float f10) {
        return Math.abs(f10) > this.flingThreshold;
    }

    private final boolean isFlingUp(float f10) {
        return f10 < 0.0f && Math.abs(f10) > this.flingThreshold;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isInDeferredRegion() {
        return ((Boolean) this.isInDeferredRegion$delegate.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isNotActivatedWhenOverlayWindowExist() {
        return this.isStartTaskMoveAnimation && !getActivated() && ((Boolean) this.isCreatedOverlayWindow.mo181invoke()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isQuickSwitchAction(MotionEvent motionEvent, float f10, float f11) {
        if (this.singleTapUp || this.flingUp || this.longPress || this.multiTouched) {
            return false;
        }
        if (!(this.regionPosition instanceof RegionPosition.BOTTOM)) {
            return isFlingHorizontal(f11);
        }
        if (Math.abs(f11) <= Math.abs(f10) || !isFlingUp(f11)) {
            return isFlingHorizontal(f10) || motionEvent.getY() > ((float) this.deviceState.getDisplaySize().y) * 0.9f;
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void moveRecentsAnimation(MotionEvent motionEvent) {
        getAction().onActionEvent(new ActionEvent.TaskMoveAnimation(motionEvent));
    }

    private final void startCollect() {
        BuildersKt__Builders_commonKt.launch$default(getInputConsumerScope(), null, null, new C01601(null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void startTaskMoveAnimation(MotionEvent motionEvent, int i6) {
        if (this.isStartTaskMoveAnimation) {
            return;
        }
        LogTagBuildersKt.info(this, "startTaskMoveAnimation");
        this.isStartTaskMoveAnimation = true;
        actionStartTaskMoveAnimation(motionEvent, i6);
    }

    public static /* synthetic */ void startTaskMoveAnimation$default(OtherActivityInputConsumer otherActivityInputConsumer, MotionEvent motionEvent, int i6, int i10, Object obj) {
        if ((i10 & 2) != 0) {
            i6 = 0;
        }
        otherActivityInputConsumer.startTaskMoveAnimation(motionEvent, i6);
    }

    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
    public void finishTaskMoveAnimation() {
        if (this.isFinishTaskMoveAnimation || !this.isStartTaskMoveAnimation) {
            return;
        }
        LogTagBuildersKt.info(this, "finishTaskMoveAnimation");
        this.isFinishTaskMoveAnimation = true;
        getAction().onActionEvent(new ActionEvent.FinishTaskMoveAnimation());
    }

    public final Context getContext() {
        return this.context;
    }

    public final DeviceState getDeviceState() {
        return this.deviceState;
    }

    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
    public String getName() {
        return this.name;
    }

    public final CoroutineScope getScope() {
        return this.scope;
    }

    public final Vibrator getVibrator() {
        return this.vibrator;
    }

    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
    public void onGestureMotionEvent(GestureMotionEvent gestureMotionEvent) {
        gi.k.m(gestureMotionEvent, "event");
        if (getCancelByActivated()) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(getInputConsumerScope(), null, null, new C01591(gestureMotionEvent, null), 3, null);
    }

    @Override // com.honeyspace.gesture.inputconsumer.InputConsumer
    public void onMotionEvent(MotionEvent motionEvent) {
        gi.k.m(motionEvent, "event");
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.downPos.set(motionEvent.getX(), motionEvent.getY());
            if (isDeferredDown()) {
                LogTagBuildersKt.info(this, "deferred: " + this.systemDeferredDown + ", " + getUseKeyInject() + ", " + isInDeferredRegion() + "}");
            } else {
                startTaskMoveAnimation$default(this, motionEvent, 0, 2, null);
            }
            startCollect();
        } else if (actionMasked == 3) {
            finishTaskMoveAnimation();
        } else if (actionMasked == 5) {
            LogTagBuildersKt.info(this, "multi touched");
            this.multiTouched = true;
        }
        super.onMotionEvent(motionEvent);
    }

    public final void setVibrator(Vibrator vibrator) {
        gi.k.m(vibrator, "<set-?>");
        this.vibrator = vibrator;
    }
}
