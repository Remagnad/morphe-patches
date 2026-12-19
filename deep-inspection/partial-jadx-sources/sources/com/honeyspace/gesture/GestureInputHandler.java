package com.honeyspace.gesture;

import android.content.Context;
import android.content.res.Configuration;
import android.view.InputEvent;
import android.view.MotionEvent;
import com.android.systemui.shared.system.InputChannelCompat;
import com.android.systemui.shared.system.InputMonitorCompat;
import com.honeyspace.common.Rune;
import com.honeyspace.common.boost.TaskBooster;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.common.utils.UserUnlockSource;
import com.honeyspace.gesture.datasource.MinusOnePageSource;
import com.honeyspace.gesture.entity.ActionEvent;
import com.honeyspace.gesture.entity.DeviceState;
import com.honeyspace.gesture.entity.SettledEvent;
import com.honeyspace.gesture.extradisplaygesture.ExtraDisplayInputHandler;
import com.honeyspace.gesture.hint.GestureHintHelper;
import com.honeyspace.gesture.inputconsumer.InputConsumer;
import com.honeyspace.gesture.inputconsumer.InputConsumerFactory;
import com.honeyspace.gesture.inputproxy.InputMonitorProxy;
import com.honeyspace.gesture.keyinject.KeyInjector;
import com.honeyspace.gesture.recentinteraction.RecentInteraction;
import com.honeyspace.gesture.recentinteraction.TaskViewInteraction;
import com.honeyspace.gesture.region.RegionManager;
import com.honeyspace.gesture.repository.UserUnlockRepository;
import com.honeyspace.gesture.repository.systemui.SystemUiRepository;
import com.honeyspace.gesture.session.ActionListener;
import com.honeyspace.gesture.session.AnimationSession;
import com.honeyspace.gesture.session.InputSession;
import com.honeyspace.gesture.session.SettledListener;
import com.honeyspace.gesture.usecase.DeviceStateUseCase;
import com.honeyspace.gesture.usecase.SystemGestureUseCase;
import com.honeyspace.gesture.usecase.TaskChangerUseCase;
import com.honeyspace.gesture.usecase.TopTaskUseCase;
import com.honeyspace.gesture.utils.RoleComponentObserver;
import com.honeyspace.gesture.utils.Vibrator;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySpaceManager;
import com.honeyspace.sdk.NaviMode;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.OverviewEventSource;
import com.honeyspace.sdk.source.entity.OverviewEvent;
import com.honeyspace.sdk.source.entity.RecentsToggleEvent;
import com.honeyspace.sdk.source.entity.TaskViewEvent;
import com.honeyspace.sdk.systemui.SystemUiProxy;
import com.honeyspace.transition.datasource.RefreshRateSource;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.stream.Stream;
import javax.inject.Inject;
import javax.inject.Provider;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import mm.d;
import mm.f;
import mm.n;
import nm.u;
import u4.o0;
import uh.a;
import um.c;
import um.e;
import um.g;

/* JADX INFO: loaded from: classes.dex */
public final class GestureInputHandler implements ActionListener, SettledListener, LogTag {
    private AnimationSession animationSession;

    @Inject
    public Provider<AnimationSession> animationSessionProvider;
    private final CoroutineScope applicationScope;
    private final Context context;
    private DeviceStateUseCase deviceStateUseCase;
    private boolean dontFinishByCommand;
    private ExtraDisplayInputHandler extraDisplayInputHandler;

    @Inject
    public InputMonitorProxy extraInputMonitor;

    @Inject
    public GestureHintHelper gestureHintHelper;
    private final GlobalSettingsDataSource globalSettingsDataSource;
    private int hintId;

    @Inject
    public InputConsumerFactory inputConsumerFactory;

    @Inject
    public InputMonitorProxy inputMonitor;
    public InputSession inputSession;

    @Inject
    public KeyInjector keyInjector;
    private final CoroutineDispatcher mainDispatcher;
    private final CoroutineDispatcher mainImmediateDispatcher;

    @Inject
    public MinusOnePageSource minusOnePageSource;
    private final OverviewEventSource overviewEventSource;
    private final d recentInteraction$delegate;

    @Inject
    public Provider<RecentInteraction> recentInteractionProvider;

    @Inject
    public g5.d recentTasks;

    @Inject
    public RefreshRateSource refreshRateSource;
    private final RegionManager regionManager;
    private final RoleComponentObserver roleComponentObserver;
    public CoroutineScope scope;

    @Inject
    public SettledListener settledListener;

    @Inject
    public Provider<HoneySpaceUtility> spaceUtilityProvider;
    private final SystemGestureUseCase systemGestureUseCase;

    @Inject
    public SystemUiProxy systemUiProxy;

    @Inject
    public SystemUiRepository systemUiRepository;
    private final String tag;
    private boolean taskBarGestureActive;

    @Inject
    public TaskBooster taskBooster;
    private final TaskChangerUseCase taskChangerUseCase;

    @Inject
    public TaskViewInteraction taskViewInteraction;
    private final TopTaskUseCase topTaskUseCase;
    private final UserUnlockRepository userUnlockRepository;
    private final UserUnlockSource userUnlockSource;

    @Inject
    public Vibrator vibrator;

    /* JADX INFO: renamed from: com.honeyspace.gesture.GestureInputHandler$init$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.GestureInputHandler$init$1", f = "GestureInputHandler.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        /* synthetic */ Object L$0;
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass1 anonymousClass1 = GestureInputHandler.this.new AnonymousClass1(continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        @Override // um.e
        public final Object invoke(DeviceState deviceState, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(deviceState, continuation)).invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            DeviceState deviceState = (DeviceState) this.L$0;
            LogTagBuildersKt.info(GestureInputHandler.this, "deviceState changed " + deviceState);
            GestureInputHandler.this.regionManager.resetSwipeRegion(deviceState);
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.GestureInputHandler$init$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.GestureInputHandler$init$2", f = "GestureInputHandler.kt", i = {}, l = {538}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        int label;

        /* JADX INFO: renamed from: com.honeyspace.gesture.GestureInputHandler$init$2$1, reason: invalid class name */
        @DebugMetadata(c = "com.honeyspace.gesture.GestureInputHandler$init$2$1", f = "GestureInputHandler.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class AnonymousClass1 extends SuspendLambda implements e {
            /* synthetic */ Object L$0;
            int label;
            final /* synthetic */ GestureInputHandler this$0;

            /* JADX INFO: renamed from: com.honeyspace.gesture.GestureInputHandler$init$2$1$2, reason: invalid class name and collision with other inner class name */
            public static final class C00142 extends k implements um.a {
                final /* synthetic */ GestureInputHandler this$0;

                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                public C00142(GestureInputHandler gestureInputHandler) {
                    super(0);
                    this.this$0 = gestureInputHandler;
                }

                @Override // um.a
                /* JADX INFO: renamed from: invoke */
                public /* bridge */ /* synthetic */ Object mo181invoke() {
                    m66invoke();
                    return n.f17980a;
                }

                /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
                public final void m66invoke() {
                    this.this$0.toggleRecents();
                }
            }

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(GestureInputHandler gestureInputHandler, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.this$0 = gestureInputHandler;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.this$0, continuation);
                anonymousClass1.L$0 = obj;
                return anonymousClass1;
            }

            @Override // um.e
            public final Object invoke(TaskViewEvent taskViewEvent, Continuation<? super n> continuation) {
                return ((AnonymousClass1) create(taskViewEvent, continuation)).invokeSuspend(n.f17980a);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
                if (((TaskViewEvent) this.L$0) instanceof RecentsToggleEvent) {
                    LogTagBuildersKt.info(this.this$0, "RecentsToggleEvent");
                    if (this.this$0.animationSession != null) {
                        AnimationSession animationSession = this.this$0.animationSession;
                        if (animationSession == null) {
                            gi.k.Z("animationSession");
                            throw null;
                        }
                        animationSession.runToggleRecents(new C00142(this.this$0));
                    } else {
                        this.this$0.toggleRecents();
                    }
                }
                return n.f17980a;
            }
        }

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return GestureInputHandler.this.new AnonymousClass2(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Flow flowOnEach;
            Flow flowFlowOn;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                StateFlow<Boolean> userUnlocked = GestureInputHandler.this.userUnlockSource.getUserUnlocked();
                GestureInputHandler$init$2$invokeSuspend$$inlined$awaitUserUnlocked$1 gestureInputHandler$init$2$invokeSuspend$$inlined$awaitUserUnlocked$1 = new GestureInputHandler$init$2$invokeSuspend$$inlined$awaitUserUnlocked$1(null);
                this.label = 1;
                if (FlowKt.first(userUnlocked, gestureInputHandler$init$2$invokeSuspend$$inlined$awaitUserUnlocked$1, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            MutableSharedFlow taskPositionEvent = GestureInputHandler.this.getTaskPositionEvent();
            if (taskPositionEvent != null && (flowOnEach = FlowKt.onEach(taskPositionEvent, new AnonymousClass1(GestureInputHandler.this, null))) != null && (flowFlowOn = FlowKt.flowOn(flowOnEach, GestureInputHandler.this.mainImmediateDispatcher)) != null) {
                FlowKt.launchIn(flowFlowOn, GestureInputHandler.this.getScope());
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.GestureInputHandler$init$3, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.GestureInputHandler$init$3", f = "GestureInputHandler.kt", i = {}, l = {227}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass3 extends SuspendLambda implements e {
        int label;

        /* JADX INFO: renamed from: com.honeyspace.gesture.GestureInputHandler$init$3$1, reason: invalid class name */
        @DebugMetadata(c = "com.honeyspace.gesture.GestureInputHandler$init$3$1", f = "GestureInputHandler.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class AnonymousClass1 extends SuspendLambda implements g {
            /* synthetic */ Object L$0;
            /* synthetic */ Object L$1;
            /* synthetic */ Object L$2;
            int label;

            public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
                super(4, continuation);
            }

            @Override // um.g
            public final Object invoke(Integer num, Integer num2, Integer num3, Continuation<? super Boolean> continuation) {
                AnonymousClass1 anonymousClass1 = new AnonymousClass1(continuation);
                anonymousClass1.L$0 = num;
                anonymousClass1.L$1 = num2;
                anonymousClass1.L$2 = num3;
                return anonymousClass1.invokeSuspend(n.f17980a);
            }

            /* JADX WARN: Code duplicated, block: B:21:0x0041  */
            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                boolean z2;
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
                Integer num = (Integer) this.L$0;
                Integer num2 = (Integer) this.L$1;
                Integer num3 = (Integer) this.L$2;
                Rune.Companion companion = Rune.Companion;
                if ((companion.getHOME_SUPPORT_TASKBAR() || companion.getHOME_SUPPORT_FLOATING_TASKBAR()) && num != null) {
                    z2 = num.intValue() == 1 && num3 != null && num3.intValue() == 1 && num2 != null && num2.intValue() == 0;
                }
                return Boxing.boxBoolean(z2);
            }
        }

        public AnonymousClass3(Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return GestureInputHandler.this.new AnonymousClass3(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                GlobalSettingsDataSource globalSettingsDataSource = GestureInputHandler.this.globalSettingsDataSource;
                GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
                Flow flowCombine = FlowKt.combine(globalSettingsDataSource.get(globalSettingKeys.getTASK_BAR_ENABLED()), GestureInputHandler.this.globalSettingsDataSource.get(globalSettingKeys.getTASK_BAR_TYPE()), GestureInputHandler.this.globalSettingsDataSource.get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()), new AnonymousClass1(null));
                final GestureInputHandler gestureInputHandler = GestureInputHandler.this;
                FlowCollector flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.GestureInputHandler.init.3.2
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit(((Boolean) obj2).booleanValue(), (Continuation<? super n>) continuation);
                    }

                    public final Object emit(boolean z2, Continuation<? super n> continuation) {
                        LogTagBuildersKt.info(gestureInputHandler, "floatingTaskBarActive : " + z2);
                        gestureInputHandler.taskBarGestureActive = z2;
                        return n.f17980a;
                    }
                };
                this.label = 1;
                if (flowCombine.collect(flowCollector, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.GestureInputHandler$init$4, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.GestureInputHandler$init$4", f = "GestureInputHandler.kt", i = {}, l = {234}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass4 extends SuspendLambda implements e {
        int label;

        public AnonymousClass4(Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return GestureInputHandler.this.new AnonymousClass4(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                Flow<OverviewEvent> overviewEvent = GestureInputHandler.this.overviewEventSource.getOverviewEvent();
                final GestureInputHandler gestureInputHandler = GestureInputHandler.this;
                FlowCollector<? super OverviewEvent> flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.GestureInputHandler.init.4.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit((OverviewEvent) obj2, (Continuation<? super n>) continuation);
                    }

                    public final Object emit(OverviewEvent overviewEvent2, Continuation<? super n> continuation) {
                        if (overviewEvent2 instanceof OverviewEvent.TouchpadSwipeWithThreeFinger) {
                            if (((OverviewEvent.TouchpadSwipeWithThreeFinger) overviewEvent2).getDirection()) {
                                gestureInputHandler.onTouchpadEventWithThreeFinger(true);
                            } else {
                                gestureInputHandler.onTouchpadEventWithThreeFinger(false);
                            }
                        } else if (overviewEvent2 instanceof OverviewEvent.ExecuteSearcle) {
                            gestureInputHandler.getSystemUiProxy().invokeSearcle();
                        }
                        return n.f17980a;
                    }
                };
                this.label = 1;
                if (overviewEvent.collect(flowCollector, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass4) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.GestureInputHandler$onActionEvent$3, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.GestureInputHandler$onActionEvent$3", f = "GestureInputHandler.kt", i = {}, l = {440}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01513 extends SuspendLambda implements e {
        final /* synthetic */ ActionEvent $event;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01513(ActionEvent actionEvent, Continuation<? super C01513> continuation) {
            super(2, continuation);
            this.$event = actionEvent;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return GestureInputHandler.this.new C01513(this.$event, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                AnimationSession animationSession = GestureInputHandler.this.animationSession;
                if (animationSession == null) {
                    gi.k.Z("animationSession");
                    throw null;
                }
                ActionEvent actionEvent = this.$event;
                this.label = 1;
                if (animationSession.doAction(actionEvent, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01513) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.GestureInputHandler$onActionEvent$4, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.GestureInputHandler$onActionEvent$4", f = "GestureInputHandler.kt", i = {}, l = {449}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01524 extends SuspendLambda implements e {
        final /* synthetic */ ActionEvent $event;
        int label;
        final /* synthetic */ GestureInputHandler this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01524(ActionEvent actionEvent, GestureInputHandler gestureInputHandler, Continuation<? super C01524> continuation) {
            super(2, continuation);
            this.$event = actionEvent;
            this.this$0 = gestureInputHandler;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new C01524(this.$event, this.this$0, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                ActionEvent actionEvent = this.$event;
                if (actionEvent instanceof ActionEvent.FinishTaskMoveAnimation ? true : actionEvent instanceof ActionEvent.StartQuickSwitchLaunchTask) {
                    AnimationSession animationSession = this.this$0.animationSession;
                    if (animationSession == null) {
                        gi.k.Z("animationSession");
                        throw null;
                    }
                    ActionEvent.ForceRecentsAnimationFinish forceRecentsAnimationFinish = new ActionEvent.ForceRecentsAnimationFinish();
                    this.label = 1;
                    if (animationSession.doAction(forceRecentsAnimationFinish, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01524) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.GestureInputHandler$onSettledEvent$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.GestureInputHandler$onSettledEvent$1", f = "GestureInputHandler.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01531 extends SuspendLambda implements e {
        final /* synthetic */ SettledEvent $event;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01531(SettledEvent settledEvent, Continuation<? super C01531> continuation) {
            super(2, continuation);
            this.$event = settledEvent;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return GestureInputHandler.this.new C01531(this.$event, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            GestureInputHandler.this.getSettledListener().onSettledEvent(this.$event);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01531) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public GestureInputHandler(@ApplicationContext Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, DeviceStateUseCase deviceStateUseCase, RegionManager regionManager, SystemGestureUseCase systemGestureUseCase, TopTaskUseCase topTaskUseCase, UserUnlockRepository userUnlockRepository, UserUnlockSource userUnlockSource, GlobalSettingsDataSource globalSettingsDataSource, TaskChangerUseCase taskChangerUseCase, RoleComponentObserver roleComponentObserver, OverviewEventSource overviewEventSource) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "applicationScope");
        gi.k.m(coroutineDispatcher, "mainImmediateDispatcher");
        gi.k.m(coroutineDispatcher2, "mainDispatcher");
        gi.k.m(deviceStateUseCase, "deviceStateUseCase");
        gi.k.m(regionManager, "regionManager");
        gi.k.m(systemGestureUseCase, "systemGestureUseCase");
        gi.k.m(topTaskUseCase, "topTaskUseCase");
        gi.k.m(userUnlockRepository, "userUnlockRepository");
        gi.k.m(userUnlockSource, "userUnlockSource");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        gi.k.m(taskChangerUseCase, "taskChangerUseCase");
        gi.k.m(roleComponentObserver, "roleComponentObserver");
        gi.k.m(overviewEventSource, "overviewEventSource");
        this.context = context;
        this.applicationScope = coroutineScope;
        this.mainImmediateDispatcher = coroutineDispatcher;
        this.mainDispatcher = coroutineDispatcher2;
        this.deviceStateUseCase = deviceStateUseCase;
        this.regionManager = regionManager;
        this.systemGestureUseCase = systemGestureUseCase;
        this.topTaskUseCase = topTaskUseCase;
        this.userUnlockRepository = userUnlockRepository;
        this.userUnlockSource = userUnlockSource;
        this.globalSettingsDataSource = globalSettingsDataSource;
        this.taskChangerUseCase = taskChangerUseCase;
        this.roleComponentObserver = roleComponentObserver;
        this.overviewEventSource = overviewEventSource;
        this.tag = "GestureInputHandler";
        this.recentInteraction$delegate = gi.k.G(new GestureInputHandler$recentInteraction$2(this));
        this.hintId = 1;
    }

    private final Map<String, Object> createCurrentBreadCrumbs(int i6, MotionEvent motionEvent) {
        return u.u0(new f("deviceState", this.deviceStateUseCase.getDeviceState().getValue()), new f("region", this.regionManager.getRegion()), new f("regionPosition", this.regionManager.getRegionPosition()), new f("insensitiveRegion", this.regionManager.getInsensitiveRegion()), new f("disableQuickSwitchRegion", this.regionManager.getDisableQuickSwitchRegion()), new f("topTask", this.topTaskUseCase), new f("event", motionEvent), new f("systemGestureUseCase", this.systemGestureUseCase), new f("systemUiFlags", Long.valueOf(getSystemUiRepository().getSystemUiFlags())), new f("userUnlockRepository", this.userUnlockRepository), new f("assistantAvailable", Boolean.valueOf(getSystemUiRepository().getAssistantAvailable())), new f("spayWidth", Integer.valueOf(getSystemUiRepository().getSpayWidth())), new f("inputMonitor", getInputMonitor(i6)), new f("runningTaskId", Integer.valueOf(getCurrentRunningTaskId())), new f("possibleHomeQuickSwitch", Boolean.valueOf(getPossibleHomeQuickSwitch())), new f("taskBarGestureActive", Boolean.valueOf(this.taskBarGestureActive)), new f("taskChangerUseCase", this.taskChangerUseCase), new f("taskViewInteraction", getTaskViewInteraction()));
    }

    private final int getCurrentRunningTaskId() {
        MutableStateFlow state;
        if (!this.userUnlockSource.getUserUnlocked().getValue().booleanValue() || getTaskViewInteraction().isAnimatingToRecents() || (state = HoneySharedDataKt.getState(getHoneySpaceManager().getHoneySharedData(), "RunningTaskId")) == null) {
            return -1;
        }
        return ((Number) state.getValue()).intValue();
    }

    private final int getExtraDisplayHintId(MotionEvent motionEvent) {
        if (this.deviceStateUseCase.getDeviceState().getValue().getNaviMode() == NaviMode.THREE_BUTTON) {
            return -1;
        }
        if (this.systemGestureUseCase.isNavbarGone() || this.deviceStateUseCase.getDeviceState().getValue().getNaviMode() != NaviMode.S_GESTURE) {
            return 1;
        }
        if (Rune.Companion.getSUPPORT_LARGE_EXTRA_DISPLAY()) {
            if (this.regionManager.getRegionType(motionEvent.getX(), motionEvent.getY()) == RegionManager.RegionType.BACK) {
                return this.systemGestureUseCase.isDefaultKeyOrder() ? 2 : 1;
            }
            return this.systemGestureUseCase.isDefaultKeyOrder() ? 1 : 0;
        }
        if (this.regionManager.getRegionType(motionEvent.getX(), motionEvent.getY()) == RegionManager.RegionType.BACK) {
            return this.systemGestureUseCase.isDefaultKeyOrder() ? 2 : 0;
        }
        return 1;
    }

    /* JADX WARN: Code restructure failed: missing block: B:13:0x0063, code lost:
    
        if (r6.systemGestureUseCase.isDefaultKeyOrder() != false) goto L14;
     */
    /* JADX WARN: Code restructure failed: missing block: B:19:0x007b, code lost:
    
        if (r6.systemGestureUseCase.isDefaultKeyOrder() != false) goto L15;
     */
    /* JADX WARN: Code restructure failed: missing block: B:27:?, code lost:
    
        return 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:28:?, code lost:
    
        return 2;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private final int getHintId(List<? extends InputConsumer> list) {
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            if (Stream.of((Object[]) new String[]{"Recent", "Home", "Back"}).anyMatch(new o0(16, new GestureInputHandler$getHintId$1$1(((InputConsumer) obj).getTag())))) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        if (!it.hasNext()) {
            return 1;
        }
        InputConsumer inputConsumer = (InputConsumer) it.next();
        if (!gi.k.d(inputConsumer.getTag(), "RecentInputConsumer")) {
            if (!gi.k.d(inputConsumer.getTag(), "BackInputConsumer")) {
                return 1;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean getHintId$lambda$2$lambda$1(c cVar, Object obj) {
        gi.k.m(cVar, "$tmp0");
        return ((Boolean) cVar.invoke(obj)).booleanValue();
    }

    private final HoneySpaceManager getHoneySpaceManager() {
        HoneySpaceUtility honeySpaceUtility = getSpaceUtilityProvider().get();
        gi.k.l(honeySpaceUtility, "spaceUtilityProvider.get()");
        return HoneySpaceUtility.DefaultImpls.getHoneySpaceManager$default(honeySpaceUtility, 0, 1, null);
    }

    private final boolean getPossibleHomeQuickSwitch() {
        if (!this.userUnlockSource.getUserUnlocked().getValue().booleanValue()) {
            return false;
        }
        if (this.roleComponentObserver.isDefaultHome()) {
            HoneySpaceUtility honeySpaceUtility = getSpaceUtilityProvider().get();
            gi.k.l(honeySpaceUtility, "spaceUtilityProvider.get()");
            if (!HoneySpaceUtility.DefaultImpls.getHoneySystemController$default(honeySpaceUtility, 0, 1, null).possibleHomeQuickSwitch() || getMinusOnePageSource().isMinusOnePage()) {
                return false;
            }
        }
        return true;
    }

    private final RecentInteraction getRecentInteraction() {
        Object value = this.recentInteraction$delegate.getValue();
        gi.k.l(value, "<get-recentInteraction>(...)");
        return (RecentInteraction) value;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final MutableSharedFlow<TaskViewEvent> getTaskPositionEvent() {
        return HoneySharedDataKt.getEvent(getHoneySpaceManager().getHoneySharedData(), "TaskPositionEvent");
    }

    private final boolean isClassicDex(Configuration configuration) {
        return configuration.dexMode == 1;
    }

    private final boolean isSpayRegion(MotionEvent motionEvent) {
        return this.regionManager.getRegion().contains(motionEvent.getX(), motionEvent.getY()) && this.regionManager.getRegionType(motionEvent.getX(), motionEvent.getY(), getSystemUiRepository().getSpayWidth()) == RegionManager.RegionType.SPAY;
    }

    private final void onExtraDisplayInputEvent(MotionEvent motionEvent) {
        if (Rune.Companion.getSUPPORT_LARGE_EXTRA_DISPLAY() || this.systemGestureUseCase.isShowNavigationForSubscreen()) {
            if (motionEvent.getActionMasked() == 0 && this.regionManager.contains(motionEvent.getX(), motionEvent.getY()) && this.systemGestureUseCase.canStartSystemGestureOnExtraDisplay()) {
                this.hintId = getExtraDisplayHintId(motionEvent);
                this.extraDisplayInputHandler = new ExtraDisplayInputHandler(getScope(), this.context, this.topTaskUseCase, this.regionManager, this.systemGestureUseCase, this.deviceStateUseCase.getDeviceState().getValue(), getInputMonitor(), getKeyInjector(), getVibrator(), getRecentTasks());
            }
            ExtraDisplayInputHandler extraDisplayInputHandler = this.extraDisplayInputHandler;
            if (extraDisplayInputHandler != null) {
                getGestureHintHelper().onMotionEvent(this.hintId, motionEvent);
                extraDisplayInputHandler.onMotionEvent(motionEvent);
            }
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 1 || actionMasked == 3) {
                this.extraDisplayInputHandler = null;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onTouchpadEventWithThreeFinger(boolean z2) {
        AnimationSession animationSession = this.animationSession;
        if (animationSession != null) {
            if (animationSession == null) {
                gi.k.Z("animationSession");
                throw null;
            }
            animationSession.setAlreadyClosed(false);
        }
        onActionEvent(new ActionEvent.StartQuickSwitchNextPrevTask(z2, this.deviceStateUseCase.getDeviceState().getValue().getDisplaySize(), getCurrentRunningTaskId()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void toggleRecents() {
        LogTagBuildersKt.info(this, "toggleRecents() called");
        if (this.topTaskUseCase.isRecentsTaks()) {
            LogTagBuildersKt.info(this, "already toptask is recents");
            return;
        }
        AnimationSession animationSession = this.animationSession;
        if (animationSession != null) {
            if (animationSession == null) {
                gi.k.Z("animationSession");
                throw null;
            }
            animationSession.setAlreadyClosed(false);
        }
        getTaskBooster().boost();
        onActionEvent(new ActionEvent.StartRecentsToggle(this.topTaskUseCase.taskId(), this.deviceStateUseCase.getDeviceState().getValue().getDisplaySize()));
        if (this.topTaskUseCase.isHomeTask()) {
            getRecentInteraction().prepareToggleHomeToRecents();
        }
    }

    public final void dump(PrintWriter printWriter, String[] strArr) {
        gi.k.m(printWriter, "pw");
        gi.k.m(strArr, "args");
        printWriter.println("GestureInputHandler:");
        printWriter.println("  recentInteraction=" + getRecentInteraction());
        printWriter.println("  regionManager=" + this.regionManager.getRegion() + "," + this.regionManager.getInsensitiveRegion());
        DeviceState value = this.deviceStateUseCase.getDeviceState().getValue();
        StringBuilder sb2 = new StringBuilder("  deviceState=");
        sb2.append(value);
        printWriter.println(sb2.toString());
        for (String str : strArr) {
            if (dn.n.h0(str, "--liveTileOn", false)) {
                printWriter.println("set live tile On");
                this.dontFinishByCommand = true;
            }
            if (dn.n.h0(str, "--liveTileOff", false)) {
                printWriter.println("set live tile Off");
                this.dontFinishByCommand = false;
            }
        }
        if (this.inputSession != null) {
            getInputSession().dump(printWriter);
        }
        AnimationSession animationSession = this.animationSession;
        if (animationSession != null) {
            animationSession.dump(printWriter);
        }
    }

    public final Provider<AnimationSession> getAnimationSessionProvider() {
        Provider<AnimationSession> provider = this.animationSessionProvider;
        if (provider != null) {
            return provider;
        }
        gi.k.Z("animationSessionProvider");
        throw null;
    }

    public final CoroutineScope getApplicationScope() {
        return this.applicationScope;
    }

    public final Context getContext() {
        return this.context;
    }

    public final InputMonitorProxy getExtraInputMonitor() {
        InputMonitorProxy inputMonitorProxy = this.extraInputMonitor;
        if (inputMonitorProxy != null) {
            return inputMonitorProxy;
        }
        gi.k.Z("extraInputMonitor");
        throw null;
    }

    public final GestureHintHelper getGestureHintHelper() {
        GestureHintHelper gestureHintHelper = this.gestureHintHelper;
        if (gestureHintHelper != null) {
            return gestureHintHelper;
        }
        gi.k.Z("gestureHintHelper");
        throw null;
    }

    public final InputConsumerFactory getInputConsumerFactory() {
        InputConsumerFactory inputConsumerFactory = this.inputConsumerFactory;
        if (inputConsumerFactory != null) {
            return inputConsumerFactory;
        }
        gi.k.Z("inputConsumerFactory");
        throw null;
    }

    public final InputMonitorProxy getInputMonitor() {
        InputMonitorProxy inputMonitorProxy = this.inputMonitor;
        if (inputMonitorProxy != null) {
            return inputMonitorProxy;
        }
        gi.k.Z("inputMonitor");
        throw null;
    }

    public final InputSession getInputSession() {
        InputSession inputSession = this.inputSession;
        if (inputSession != null) {
            return inputSession;
        }
        gi.k.Z("inputSession");
        throw null;
    }

    public final KeyInjector getKeyInjector() {
        KeyInjector keyInjector = this.keyInjector;
        if (keyInjector != null) {
            return keyInjector;
        }
        gi.k.Z("keyInjector");
        throw null;
    }

    public final MinusOnePageSource getMinusOnePageSource() {
        MinusOnePageSource minusOnePageSource = this.minusOnePageSource;
        if (minusOnePageSource != null) {
            return minusOnePageSource;
        }
        gi.k.Z("minusOnePageSource");
        throw null;
    }

    public final Provider<RecentInteraction> getRecentInteractionProvider() {
        Provider<RecentInteraction> provider = this.recentInteractionProvider;
        if (provider != null) {
            return provider;
        }
        gi.k.Z("recentInteractionProvider");
        throw null;
    }

    public final g5.d getRecentTasks() {
        g5.d dVar = this.recentTasks;
        if (dVar != null) {
            return dVar;
        }
        gi.k.Z("recentTasks");
        throw null;
    }

    public final RefreshRateSource getRefreshRateSource() {
        RefreshRateSource refreshRateSource = this.refreshRateSource;
        if (refreshRateSource != null) {
            return refreshRateSource;
        }
        gi.k.Z("refreshRateSource");
        throw null;
    }

    public final CoroutineScope getScope() {
        CoroutineScope coroutineScope = this.scope;
        if (coroutineScope != null) {
            return coroutineScope;
        }
        gi.k.Z("scope");
        throw null;
    }

    public final SettledListener getSettledListener() {
        SettledListener settledListener = this.settledListener;
        if (settledListener != null) {
            return settledListener;
        }
        gi.k.Z("settledListener");
        throw null;
    }

    public final Provider<HoneySpaceUtility> getSpaceUtilityProvider() {
        Provider<HoneySpaceUtility> provider = this.spaceUtilityProvider;
        if (provider != null) {
            return provider;
        }
        gi.k.Z("spaceUtilityProvider");
        throw null;
    }

    public final SystemUiProxy getSystemUiProxy() {
        SystemUiProxy systemUiProxy = this.systemUiProxy;
        if (systemUiProxy != null) {
            return systemUiProxy;
        }
        gi.k.Z("systemUiProxy");
        throw null;
    }

    public final SystemUiRepository getSystemUiRepository() {
        SystemUiRepository systemUiRepository = this.systemUiRepository;
        if (systemUiRepository != null) {
            return systemUiRepository;
        }
        gi.k.Z("systemUiRepository");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final TaskBooster getTaskBooster() {
        TaskBooster taskBooster = this.taskBooster;
        if (taskBooster != null) {
            return taskBooster;
        }
        gi.k.Z("taskBooster");
        throw null;
    }

    public final TaskViewInteraction getTaskViewInteraction() {
        TaskViewInteraction taskViewInteraction = this.taskViewInteraction;
        if (taskViewInteraction != null) {
            return taskViewInteraction;
        }
        gi.k.Z("taskViewInteraction");
        throw null;
    }

    public final Vibrator getVibrator() {
        Vibrator vibrator = this.vibrator;
        if (vibrator != null) {
            return vibrator;
        }
        gi.k.Z("vibrator");
        throw null;
    }

    public final void init(CoroutineScope coroutineScope) {
        gi.k.m(coroutineScope, "lifecycleScope");
        setScope(coroutineScope);
        FlowKt.launchIn(FlowKt.onEach(this.deviceStateUseCase.getDeviceState(), new AnonymousClass1(null)), getScope());
        BuildersKt__Builders_commonKt.launch$default(getScope(), null, null, new AnonymousClass2(null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(getScope(), null, null, new AnonymousClass3(null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(getScope(), null, null, new AnonymousClass4(null), 3, null);
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0027  */
    @Override // com.honeyspace.gesture.session.ActionListener
    public void onActionEvent(ActionEvent actionEvent) {
        gi.k.m(actionEvent, "event");
        AnimationSession animationSession = this.animationSession;
        if (animationSession == null) {
            AnimationSession animationSession2 = getAnimationSessionProvider().get();
            animationSession2.setDontFinishByCommand(this.dontFinishByCommand);
            gi.k.l(animationSession2, "animationSessionProvider…shByCommand\n            }");
            AnimationSession animationSession3 = animationSession2;
            this.animationSession = animationSession3;
            animationSession3.open();
        } else {
            if (animationSession == null) {
                gi.k.Z("animationSession");
                throw null;
            }
            if (!animationSession.getAlreadyClosed()) {
                AnimationSession animationSession4 = this.animationSession;
                if (animationSession4 == null) {
                    gi.k.Z("animationSession");
                    throw null;
                }
                if (animationSession4.getClosed()) {
                    AnimationSession animationSession5 = getAnimationSessionProvider().get();
                    animationSession5.setDontFinishByCommand(this.dontFinishByCommand);
                    gi.k.l(animationSession5, "animationSessionProvider…shByCommand\n            }");
                    AnimationSession animationSession6 = animationSession5;
                    this.animationSession = animationSession6;
                    animationSession6.open();
                }
            }
        }
        AnimationSession animationSession7 = this.animationSession;
        if (animationSession7 == null) {
            gi.k.Z("animationSession");
            throw null;
        }
        BuildersKt__Builders_commonKt.launch$default(animationSession7.getSessionScope(), null, null, new C01513(actionEvent, null), 3, null);
        AnimationSession animationSession8 = this.animationSession;
        if (animationSession8 == null) {
            gi.k.Z("animationSession");
            throw null;
        }
        if (CoroutineScopeKt.isActive(animationSession8.getSessionScope())) {
            return;
        }
        AnimationSession animationSession9 = this.animationSession;
        if (animationSession9 == null) {
            gi.k.Z("animationSession");
            throw null;
        }
        if (animationSession9.getAlreadyClosed()) {
            BuildersKt__Builders_commonKt.launch$default(this.applicationScope, this.mainDispatcher, null, new C01524(actionEvent, this, null), 2, null);
        }
    }

    public final void onInputEvent(int i6, InputEvent inputEvent) {
        MotionEvent motionEvent;
        MotionEvent motionEvent2;
        gi.k.m(inputEvent, "event");
        if (inputEvent instanceof MotionEvent) {
            MotionEvent motionEvent3 = (MotionEvent) inputEvent;
            if ((motionEvent3.getFlags() & 536870912) != 0) {
                return;
            }
            if (i6 == 1) {
                onExtraDisplayInputEvent(motionEvent3);
                return;
            }
            Configuration configuration = this.context.getResources().getConfiguration();
            gi.k.l(configuration, "context.resources.configuration");
            if (isClassicDex(configuration)) {
                return;
            }
            if (motionEvent3.getActionMasked() == 0) {
                List<InputConsumer> listCreate = getInputConsumerFactory().create(createCurrentBreadCrumbs(i6, motionEvent3));
                LogTagBuildersKt.info(this, "inputConsumers = " + listCreate);
                this.hintId = getHintId(listCreate);
                motionEvent = motionEvent3;
                setInputSession(new InputSession(getScope(), this.context, getInputMonitor(i6), listCreate, this, this.regionManager.getRegionPosition(), this.deviceStateUseCase.getDeviceState().getValue(), this.systemGestureUseCase.taskbarSize(), isSpayRegion(motionEvent3), this, this.userUnlockSource, this.systemGestureUseCase.isOverviewDisabled()));
                if (getInputSession().getHasValidInputConsumer()) {
                    getTaskBooster().start();
                }
                getInputSession().open();
                AnimationSession animationSession = this.animationSession;
                if (animationSession != null) {
                    if (animationSession == null) {
                        gi.k.Z("animationSession");
                        throw null;
                    }
                    animationSession.setAlreadyClosed(false);
                }
            } else {
                motionEvent = motionEvent3;
            }
            if (this.inputSession == null) {
                LogTagBuildersKt.debug(this, "not isInitialized: " + i6 + " " + inputEvent);
                return;
            }
            if (getInputSession().getHasValidInputConsumer()) {
                getTaskBooster().keepBoosting();
                motionEvent2 = motionEvent;
                getGestureHintHelper().onMotionEvent(this.hintId, motionEvent2);
            } else {
                motionEvent2 = motionEvent;
            }
            getInputSession().onMotionEvent(this.hintId, motionEvent2);
            int actionMasked = motionEvent2.getActionMasked();
            if (actionMasked == 1 || actionMasked == 3) {
                LogTagBuildersKt.info(this, "reset");
                getInputSession().close();
            }
        }
    }

    @Override // com.honeyspace.gesture.session.SettledListener
    public void onSettledEvent(SettledEvent settledEvent) {
        gi.k.m(settledEvent, "event");
        BuildersKt__Builders_commonKt.launch$default(getScope(), null, null, new C01531(settledEvent, null), 3, null);
    }

    public final void setAnimationSessionProvider(Provider<AnimationSession> provider) {
        gi.k.m(provider, "<set-?>");
        this.animationSessionProvider = provider;
    }

    public final void setExtraInputMonitor(InputMonitorProxy inputMonitorProxy) {
        gi.k.m(inputMonitorProxy, "<set-?>");
        this.extraInputMonitor = inputMonitorProxy;
    }

    public final void setExtraMonitor(InputMonitorCompat inputMonitorCompat, InputChannelCompat.InputEventReceiver inputEventReceiver) {
        getExtraInputMonitor().bind(inputMonitorCompat, inputEventReceiver);
    }

    public final void setGestureHintHelper(GestureHintHelper gestureHintHelper) {
        gi.k.m(gestureHintHelper, "<set-?>");
        this.gestureHintHelper = gestureHintHelper;
    }

    public final void setInputConsumerFactory(InputConsumerFactory inputConsumerFactory) {
        gi.k.m(inputConsumerFactory, "<set-?>");
        this.inputConsumerFactory = inputConsumerFactory;
    }

    public final void setInputMonitor(InputMonitorProxy inputMonitorProxy) {
        gi.k.m(inputMonitorProxy, "<set-?>");
        this.inputMonitor = inputMonitorProxy;
    }

    public final void setInputSession(InputSession inputSession) {
        gi.k.m(inputSession, "<set-?>");
        this.inputSession = inputSession;
    }

    public final void setKeyInjector(KeyInjector keyInjector) {
        gi.k.m(keyInjector, "<set-?>");
        this.keyInjector = keyInjector;
    }

    public final void setMinusOnePageSource(MinusOnePageSource minusOnePageSource) {
        gi.k.m(minusOnePageSource, "<set-?>");
        this.minusOnePageSource = minusOnePageSource;
    }

    public final void setMonitor(InputMonitorCompat inputMonitorCompat, InputChannelCompat.InputEventReceiver inputEventReceiver) {
        getInputMonitor().bind(inputMonitorCompat, inputEventReceiver);
    }

    public final void setRecentInteractionProvider(Provider<RecentInteraction> provider) {
        gi.k.m(provider, "<set-?>");
        this.recentInteractionProvider = provider;
    }

    public final void setRecentTasks(g5.d dVar) {
        gi.k.m(dVar, "<set-?>");
        this.recentTasks = dVar;
    }

    public final void setRefreshRateSource(RefreshRateSource refreshRateSource) {
        gi.k.m(refreshRateSource, "<set-?>");
        this.refreshRateSource = refreshRateSource;
    }

    public final void setScope(CoroutineScope coroutineScope) {
        gi.k.m(coroutineScope, "<set-?>");
        this.scope = coroutineScope;
    }

    public final void setSettledListener(SettledListener settledListener) {
        gi.k.m(settledListener, "<set-?>");
        this.settledListener = settledListener;
    }

    public final void setSpaceUtilityProvider(Provider<HoneySpaceUtility> provider) {
        gi.k.m(provider, "<set-?>");
        this.spaceUtilityProvider = provider;
    }

    public final void setSystemUiProxy(SystemUiProxy systemUiProxy) {
        gi.k.m(systemUiProxy, "<set-?>");
        this.systemUiProxy = systemUiProxy;
    }

    public final void setSystemUiRepository(SystemUiRepository systemUiRepository) {
        gi.k.m(systemUiRepository, "<set-?>");
        this.systemUiRepository = systemUiRepository;
    }

    public final void setTaskBooster(TaskBooster taskBooster) {
        gi.k.m(taskBooster, "<set-?>");
        this.taskBooster = taskBooster;
    }

    public final void setTaskViewInteraction(TaskViewInteraction taskViewInteraction) {
        gi.k.m(taskViewInteraction, "<set-?>");
        this.taskViewInteraction = taskViewInteraction;
    }

    public final void setVibrator(Vibrator vibrator) {
        gi.k.m(vibrator, "<set-?>");
        this.vibrator = vibrator;
    }

    private final InputMonitorProxy getInputMonitor(int i6) {
        return i6 == 0 ? getInputMonitor() : getExtraInputMonitor();
    }
}
