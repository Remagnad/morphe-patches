package com.honeyspace.gesture.session;

import android.content.Context;
import android.graphics.Point;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.Trace;
import android.view.MotionEvent;
import androidx.fragment.app.y;
import bn.o;
import com.android.systemui.shared.launcher.WindowManagerGlobalCompat;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.recents.model.ThumbnailData;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.android.systemui.shared.system.MultiWindowManagerWrapper;
import com.google.api.client.http.HttpStatusCodes;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.gesture.entity.ActionEvent;
import com.honeyspace.gesture.recentinteraction.LeashSizeCalculator;
import com.honeyspace.gesture.recentinteraction.RecentInteraction;
import com.honeyspace.gesture.recentinteraction.TaskViewInteraction;
import com.honeyspace.gesture.recentsanimation.RecentsAnimationAction;
import com.honeyspace.gesture.region.RegionManager;
import com.honeyspace.gesture.repository.navigation.NavigationRepository;
import com.honeyspace.gesture.usecase.TaskListUseCase;
import com.honeyspace.gesture.usecase.TopTaskUseCase;
import com.honeyspace.gesture.utils.TimeoutJobHelper;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.NaviMode;
import com.honeyspace.sdk.source.entity.LeashTask;
import com.honeyspace.sdk.source.entity.ScreenshotTask;
import com.honeyspace.sdk.source.entity.TaskViewInfo;
import com.honeyspace.transition.delegate.TopTasksDrawManager;
import com.honeyspace.ui.common.util.GroupTask;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.io.PrintWriter;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CancellationException;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.j;
import kotlin.jvm.internal.k;
import kotlin.jvm.internal.m;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.SharedFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.n;
import um.c;
import um.e;
import um.f;
import um.g;
import xm.b;
import xm.d;

/* JADX INFO: loaded from: classes.dex */
public final class AnimationSession extends Session {
    static final /* synthetic */ o[] $$delegatedProperties;
    public static final Companion Companion;
    private static final int FLAG_DARK_NAV = 2;
    private static final int FLAG_DARK_STATUS = 8;
    private static final int FLAG_LIGHT_NAV = 1;
    private static final int FLAG_LIGHT_STATUS = 4;
    private static final float HOME_QUICK_SWITCH_DISPLACEMENT_Y_FACTOR = 0.15f;
    private MutableStateFlow<Boolean> _recentsActivityStarted;
    private boolean animationStarted;
    private final Context context;
    private final d controlByView$delegate;
    private final CoroutineDispatcher defaultDispatcher;
    private boolean dontFinishByCommand;
    private final PointF downPos;
    private int extraTouchSlop;
    private boolean hasPendingAnimation;
    private boolean homeIsOnTop;
    private final HomeQuickSwitchSession homeQuickSwitchSession;
    private final CoroutineDispatcher immediateDispatcher;
    private final LeashSizeCalculator leashSizeCalculator;
    private final RecentInteraction recentInteraction;
    private RecentsAnimationAction recentsAnimationAction;
    private final RegionManager regionManager;
    private int runningTask;
    private final String tag;
    private List<GroupTask> taskList;

    @Inject
    public TaskListUseCase taskListUseCase;
    private final d taskListViewAppeared$delegate;
    private final TaskViewInteraction taskViewInteraction;
    private TimeoutJobHelper timeoutRecentEnteringAnimHelper;
    private um.a toggleRecentsCallback;
    private final MutableStateFlow<LeashTask> topPositionByGesture;
    private final TopTaskUseCase topTaskUseCase;
    private boolean willGoToRecents;

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$1, reason: invalid class name */
    public /* synthetic */ class AnonymousClass1 extends j implements um.a {
        public AnonymousClass1(Object obj) {
            super(0, obj, AnimationSession.class, "requestFinishRecentAnimation", "requestFinishRecentAnimation()V");
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m79invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m79invoke() {
            ((AnimationSession) this.receiver).requestFinishRecentAnimation();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$10, reason: invalid class name */
    public static final class AnonymousClass10 extends k implements c {
        public AnonymousClass10() {
            super(1);
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke(((Number) obj).intValue());
            return n.f17980a;
        }

        public final void invoke(int i6) {
            AnimationSession.this.runningTask = i6;
            AnimationSession.this.taskViewInteraction.setRunningTaskInfo(i6);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$11, reason: invalid class name */
    public static final class AnonymousClass11 extends k implements um.a {
        public AnonymousClass11() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m80invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m80invoke() {
            AnimationSession.this.animationStarted = true;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$12, reason: invalid class name */
    public static final class AnonymousClass12 extends k implements um.a {
        public AnonymousClass12() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m81invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m81invoke() {
            AnimationSession.this._recentsActivityStarted.setValue(Boolean.TRUE);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$13, reason: invalid class name */
    public static final class AnonymousClass13 extends k implements um.a {
        public AnonymousClass13() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m82invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m82invoke() {
            AnimationSession.this.taskViewInteraction.setRunningTaskInfo(-1);
            AnimationSession.this.taskViewInteraction.removeOverlayWindow();
            AnimationSession.this.recentInteraction.onCancelRecentAnimation();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$14, reason: invalid class name */
    public static final class AnonymousClass14 extends k implements um.a {

        /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$14$1, reason: invalid class name */
        public static final class AnonymousClass1 extends k implements um.a {
            public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

            public AnonymousClass1() {
                super(0);
            }

            /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
            public final void m84invoke() {
            }

            @Override // um.a
            /* JADX INFO: renamed from: invoke */
            public /* bridge */ /* synthetic */ Object mo181invoke() {
                m84invoke();
                return n.f17980a;
            }
        }

        public AnonymousClass14() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m83invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m83invoke() {
            AnimationSession.this.runningTask = -1;
            AnimationSession.this.taskViewInteraction.setRunningTaskInfo(-1);
            AnimationSession.this.taskViewInteraction.removeOverlayWindow();
            AnimationSession.this.recentInteraction.onFinishRecentAnimation();
            AnimationSession.this.homeQuickSwitchSession.finish();
            AnimationSession.this.taskList = nm.o.f18313e;
            AnimationSession.this.homeIsOnTop = false;
            AnimationSession.this.close();
            AnimationSession.this.toggleRecentsCallback.mo181invoke();
            AnimationSession.this.toggleRecentsCallback = AnonymousClass1.INSTANCE;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$15, reason: invalid class name */
    public static final class AnonymousClass15 extends k implements e {
        public AnonymousClass15() {
            super(2);
        }

        @Override // um.e
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            invoke((List<? extends ThumbnailData>) obj, (List<Integer>) obj2);
            return n.f17980a;
        }

        public final void invoke(List<? extends ThumbnailData> list, List<Integer> list2) {
            gi.k.m(list, "thumbnailDataList");
            gi.k.m(list2, "taskIds");
            AnimationSession.this.recentInteraction.screenShotTask(list, list2);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$16, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.session.AnimationSession$16", f = "AnimationSession.kt", i = {}, l = {213, 213}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass16 extends SuspendLambda implements e {
        int label;

        /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$16$3, reason: invalid class name */
        @DebugMetadata(c = "com.honeyspace.gesture.session.AnimationSession$16$3", f = "AnimationSession.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class AnonymousClass3 extends SuspendLambda implements g {
            /* synthetic */ int I$0;
            /* synthetic */ boolean Z$0;
            /* synthetic */ boolean Z$1;
            int label;

            public AnonymousClass3(Continuation<? super AnonymousClass3> continuation) {
                super(4, continuation);
            }

            @Override // um.g
            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3, Object obj4) {
                return invoke(((Boolean) obj).booleanValue(), ((Boolean) obj2).booleanValue(), ((Number) obj3).intValue(), (Continuation<? super Boolean>) obj4);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                return Boxing.boxBoolean(this.Z$0 || (this.Z$1 && this.I$0 != 0));
            }

            public final Object invoke(boolean z2, boolean z3, int i6, Continuation<? super Boolean> continuation) {
                AnonymousClass3 anonymousClass3 = new AnonymousClass3(continuation);
                anonymousClass3.Z$0 = z2;
                anonymousClass3.Z$1 = z3;
                anonymousClass3.I$0 = i6;
                return anonymousClass3.invokeSuspend(n.f17980a);
            }
        }

        public AnonymousClass16(Continuation<? super AnonymousClass16> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return AnimationSession.this.new AnonymousClass16(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 != 0) {
                if (i6 == 1) {
                    uh.a.l0(obj);
                } else {
                    if (i6 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj);
                }
                throw new y();
            }
            uh.a.l0(obj);
            StateFlow<Boolean> swipeUpThresholdPassed = AnimationSession.this.recentsAnimationAction.getSwipeUpThresholdPassed();
            final MutableStateFlow<Integer> centerMostTaskId = AnimationSession.this.taskViewInteraction.getCenterMostTaskId();
            final AnimationSession animationSession = AnimationSession.this;
            Flow<Boolean> flow = new Flow<Boolean>() { // from class: com.honeyspace.gesture.session.AnimationSession$16$invokeSuspend$$inlined$map$1

                /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$16$invokeSuspend$$inlined$map$1$2, reason: invalid class name */
                public static final class AnonymousClass2<T> implements FlowCollector {
                    final /* synthetic */ FlowCollector $this_unsafeFlow;
                    final /* synthetic */ AnimationSession this$0;

                    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$16$invokeSuspend$$inlined$map$1$2$1, reason: invalid class name */
                    @DebugMetadata(c = "com.honeyspace.gesture.session.AnimationSession$16$invokeSuspend$$inlined$map$1$2", f = "AnimationSession.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
                    public static final class AnonymousClass1 extends ContinuationImpl {
                        Object L$0;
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

                    public AnonymousClass2(FlowCollector flowCollector, AnimationSession animationSession) {
                        this.$this_unsafeFlow = flowCollector;
                        this.this$0 = animationSession;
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
                            int iIntValue = ((Number) obj).intValue();
                            Boolean boolBoxBoolean = Boxing.boxBoolean((iIntValue == -1 || iIntValue == this.this$0.runningTask) ? false : true);
                            anonymousClass1.label = 1;
                            if (flowCollector.emit(boolBoxBoolean, anonymousClass1) == coroutine_suspended) {
                                return coroutine_suspended;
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
                    Object objCollect = centerMostTaskId.collect(new AnonymousClass2(flowCollector, animationSession), continuation);
                    return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : n.f17980a;
                }
            };
            final MutableStateFlow<Integer> centerMostTaskAppearance = AnimationSession.this.taskViewInteraction.getCenterMostTaskAppearance();
            final AnimationSession animationSession2 = AnimationSession.this;
            Flow flowCombine = FlowKt.combine(swipeUpThresholdPassed, flow, new Flow<Integer>() { // from class: com.honeyspace.gesture.session.AnimationSession$16$invokeSuspend$$inlined$map$2

                /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$16$invokeSuspend$$inlined$map$2$2, reason: invalid class name */
                public static final class AnonymousClass2<T> implements FlowCollector {
                    final /* synthetic */ FlowCollector $this_unsafeFlow;
                    final /* synthetic */ AnimationSession this$0;

                    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$16$invokeSuspend$$inlined$map$2$2$1, reason: invalid class name */
                    @DebugMetadata(c = "com.honeyspace.gesture.session.AnimationSession$16$invokeSuspend$$inlined$map$2$2", f = "AnimationSession.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
                    public static final class AnonymousClass1 extends ContinuationImpl {
                        Object L$0;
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

                    public AnonymousClass2(FlowCollector flowCollector, AnimationSession animationSession) {
                        this.$this_unsafeFlow = flowCollector;
                        this.this$0 = animationSession;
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
                            Integer numBoxInt = Boxing.boxInt(this.this$0.getSysUiStatusNavFlags(((Number) obj).intValue()));
                            anonymousClass1.label = 1;
                            if (flowCollector.emit(numBoxInt, anonymousClass1) == coroutine_suspended) {
                                return coroutine_suspended;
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
                public Object collect(FlowCollector<? super Integer> flowCollector, Continuation continuation) {
                    Object objCollect = centerMostTaskAppearance.collect(new AnonymousClass2(flowCollector, animationSession2), continuation);
                    return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : n.f17980a;
                }
            }, new AnonymousClass3(null));
            CoroutineScope sessionScope = AnimationSession.this.getSessionScope();
            this.label = 1;
            obj = FlowKt.stateIn(flowCombine, sessionScope, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            final AnimationSession animationSession3 = AnimationSession.this;
            FlowCollector flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.session.AnimationSession.16.4

                /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$16$4$1, reason: invalid class name */
                @DebugMetadata(c = "com.honeyspace.gesture.session.AnimationSession$16$4$1", f = "AnimationSession.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
                public static final class AnonymousClass1 extends SuspendLambda implements e {
                    final /* synthetic */ boolean $useLauncherSysBarFlags;
                    int label;

                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    public AnonymousClass1(boolean z2, Continuation<? super AnonymousClass1> continuation) {
                        super(2, continuation);
                        this.$useLauncherSysBarFlags = z2;
                    }

                    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                        return new AnonymousClass1(this.$useLauncherSysBarFlags, continuation);
                    }

                    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                    public final Object invokeSuspend(Object obj) {
                        IntrinsicsKt.getCOROUTINE_SUSPENDED();
                        if (this.label != 0) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        uh.a.l0(obj);
                        WindowManagerGlobalCompat.setRecentsAppBehindSystemBars(this.$useLauncherSysBarFlags);
                        return n.f17980a;
                    }

                    @Override // um.e
                    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                        return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
                    }
                }

                @Override // kotlinx.coroutines.flow.FlowCollector
                public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                    return emit(((Boolean) obj2).booleanValue(), (Continuation<? super n>) continuation);
                }

                public final Object emit(boolean z2, Continuation<? super n> continuation) {
                    LogTagBuildersKt.info(animationSession3, "useLauncherSysBarFlags: " + z2);
                    Object objWithContext = BuildersKt.withContext(Dispatchers.getDefault(), new AnonymousClass1(z2, null), continuation);
                    return objWithContext == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objWithContext : n.f17980a;
                }
            };
            this.label = 2;
            if (((StateFlow) obj).collect(flowCollector, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            throw new y();
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass16) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$17, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.session.AnimationSession$17", f = "AnimationSession.kt", i = {}, l = {225}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass17 extends SuspendLambda implements e {
        int label;

        public AnonymousClass17(Continuation<? super AnonymousClass17> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return AnimationSession.this.new AnonymousClass17(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                SharedFlow<List<Integer>> screenShotTask = AnimationSession.this.taskViewInteraction.getScreenShotTask();
                final AnimationSession animationSession = AnimationSession.this;
                FlowCollector<? super List<Integer>> flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.session.AnimationSession.17.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit((List<Integer>) obj2, (Continuation<? super n>) continuation);
                    }

                    public final Object emit(List<Integer> list, Continuation<? super n> continuation) {
                        animationSession.recentsAnimationAction.screenshotTasks(list);
                        return n.f17980a;
                    }
                };
                this.label = 1;
                if (screenShotTask.collect(flowCollector, this) == coroutine_suspended) {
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
            return ((AnonymousClass17) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$2, reason: invalid class name */
    public /* synthetic */ class AnonymousClass2 extends j implements um.a {
        public AnonymousClass2(Object obj) {
            super(0, obj, AnimationSession.class, "onBackToHomeAfterHomeQuickSwitch", "onBackToHomeAfterHomeQuickSwitch()V");
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m85invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m85invoke() {
            ((AnimationSession) this.receiver).onBackToHomeAfterHomeQuickSwitch();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$3, reason: invalid class name */
    public /* synthetic */ class AnonymousClass3 extends j implements um.a {
        public AnonymousClass3(Object obj) {
            super(0, obj, RecentsAnimationAction.class, "hideLeashOverlayTarget", "hideLeashOverlayTarget()V");
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m86invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m86invoke() {
            ((RecentsAnimationAction) this.receiver).hideLeashOverlayTarget();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$4, reason: invalid class name */
    public static final class AnonymousClass4 extends k implements c {
        public AnonymousClass4() {
            super(1);
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((ScreenshotTask) obj);
            return n.f17980a;
        }

        public final void invoke(ScreenshotTask screenshotTask) {
            gi.k.m(screenshotTask, "thumbnailData");
            AnimationSession.this.recentInteraction.sendPreloadThumbnailData(screenshotTask);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$5, reason: invalid class name */
    public static final class AnonymousClass5 extends k implements um.a {
        public AnonymousClass5() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m87invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m87invoke() {
            TimeoutJobHelper timeoutJobHelper = AnimationSession.this.timeoutRecentEnteringAnimHelper;
            if (timeoutJobHelper != null) {
                timeoutJobHelper.cancelCurrentJob();
            }
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$6, reason: invalid class name */
    public /* synthetic */ class AnonymousClass6 extends j implements c {
        public AnonymousClass6(Object obj) {
            super(1, obj, AnimationSession.class, "startRecentEnterAnimation", "startRecentEnterAnimation(Lcom/honeyspace/sdk/source/entity/TaskViewInfo;)V");
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((TaskViewInfo) obj);
            return n.f17980a;
        }

        public final void invoke(TaskViewInfo taskViewInfo) {
            gi.k.m(taskViewInfo, "p0");
            ((AnimationSession) this.receiver).startRecentEnterAnimation(taskViewInfo);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$7, reason: invalid class name */
    public /* synthetic */ class AnonymousClass7 extends j implements um.a {
        public AnonymousClass7(Object obj) {
            super(0, obj, AnimationSession.class, "requestFinishRecentAnimation", "requestFinishRecentAnimation()V");
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m88invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m88invoke() {
            ((AnimationSession) this.receiver).requestFinishRecentAnimation();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$8, reason: invalid class name */
    public static final class AnonymousClass8 extends k implements c {
        public AnonymousClass8() {
            super(1);
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((RectF) obj);
            return n.f17980a;
        }

        public final void invoke(RectF rectF) {
            gi.k.m(rectF, "it");
            AnimationSession.this.leashSizeCalculator.getTopDrawnRect().set(rectF);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$9, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.session.AnimationSession$9", f = "AnimationSession.kt", i = {}, l = {159}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass9 extends SuspendLambda implements e {
        int label;

        /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$9$1, reason: invalid class name */
        @DebugMetadata(c = "com.honeyspace.gesture.session.AnimationSession$9$1", f = "AnimationSession.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class AnonymousClass1 extends SuspendLambda implements f {
            /* synthetic */ Object L$0;
            /* synthetic */ Object L$1;
            int label;
            final /* synthetic */ AnimationSession this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(AnimationSession animationSession, Continuation<? super AnonymousClass1> continuation) {
                super(3, continuation);
                this.this$0 = animationSession;
            }

            @Override // um.f
            public final Object invoke(LeashTask leashTask, LeashTask leashTask2, Continuation<? super LeashTask> continuation) {
                AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.this$0, continuation);
                anonymousClass1.L$0 = leashTask;
                anonymousClass1.L$1 = leashTask2;
                return anonymousClass1.invokeSuspend(n.f17980a);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                LeashTask leashTask = (LeashTask) this.L$0;
                LeashTask leashTask2 = (LeashTask) this.L$1;
                if (this.this$0.getTaskListViewAppeared() && this.this$0.getControlByView()) {
                    return leashTask2;
                }
                return (leashTask2.getTargetRect().isEmpty() || !this.this$0.hasPendingAnimation) ? leashTask : new LeashTask(null, 0.0f, new Rect(), 0.0f, 0.0f, false, 32, null);
            }
        }

        public AnonymousClass9(Continuation<? super AnonymousClass9> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return AnimationSession.this.new AnonymousClass9(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                final Flow flowCombine = FlowKt.combine(AnimationSession.this.topPositionByGesture, AnimationSession.this.taskViewInteraction.getTopPosition(), new AnonymousClass1(AnimationSession.this, null));
                Flow<LeashTask> flow = new Flow<LeashTask>() { // from class: com.honeyspace.gesture.session.AnimationSession$9$invokeSuspend$$inlined$filter$1

                    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$9$invokeSuspend$$inlined$filter$1$2, reason: invalid class name */
                    public static final class AnonymousClass2<T> implements FlowCollector {
                        final /* synthetic */ FlowCollector $this_unsafeFlow;

                        /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$9$invokeSuspend$$inlined$filter$1$2$1, reason: invalid class name */
                        @DebugMetadata(c = "com.honeyspace.gesture.session.AnimationSession$9$invokeSuspend$$inlined$filter$1$2", f = "AnimationSession.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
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
                                LeashTask leashTask = (LeashTask) obj;
                                if (!leashTask.getTargetRect().isEmpty() || leashTask.getCanHidden()) {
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
                    public Object collect(FlowCollector<? super LeashTask> flowCollector, Continuation continuation) {
                        Object objCollect = flowCombine.collect(new AnonymousClass2(flowCollector), continuation);
                        return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : n.f17980a;
                    }
                };
                final AnimationSession animationSession = AnimationSession.this;
                FlowCollector<? super LeashTask> flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.session.AnimationSession.9.3
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit((LeashTask) obj2, (Continuation<? super n>) continuation);
                    }

                    public final Object emit(LeashTask leashTask, Continuation<? super n> continuation) {
                        LogTagBuildersKt.info(animationSession, "collect taskPosition " + leashTask);
                        animationSession.recentsAnimationAction.move(leashTask);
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
            return ((AnonymousClass9) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$doAction$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.session.AnimationSession", f = "AnimationSession.kt", i = {0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5}, l = {265, 272, 293, 298, 303, 336, 389, HttpStatusCodes.STATUS_CODE_FORBIDDEN}, m = "doAction", n = {"this", "event", "this", "event", "this", "event", "this", "event", "this", "event", "this"}, s = {"L$0", "L$1", "L$0", "L$1", "L$0", "L$1", "L$0", "L$1", "L$0", "L$1", "L$0"})
    public static final class C01941 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public C01941(Continuation<? super C01941> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AnimationSession.this.doAction(null, this);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$doAction$4, reason: invalid class name and case insensitive filesystem */
    public static final class C01954 extends k implements um.a {
        public C01954() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m89invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m89invoke() {
            Trace.endAsyncSection("GoToRecents", AnimationSession.this.hashCode());
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$doAction$5, reason: invalid class name and case insensitive filesystem */
    public static final class C01965 extends k implements um.a {
        final /* synthetic */ ActionEvent $event;
        final /* synthetic */ MotionEvent $motionEvent;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01965(ActionEvent actionEvent, MotionEvent motionEvent) {
            super(0);
            this.$event = actionEvent;
            this.$motionEvent = motionEvent;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m90invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m90invoke() {
            AnimationSession.this.taskViewInteraction.startQuickSwitchLaunchTask(((ActionEvent.StartQuickSwitchLaunchTask) this.$event).getVelocity(), this.$motionEvent);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$minimizeAllTasksForLauncher$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.session.AnimationSession$minimizeAllTasksForLauncher$1", f = "AnimationSession.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01971 extends SuspendLambda implements e {
        int label;

        public C01971(Continuation<? super C01971> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return AnimationSession.this.new C01971(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            boolean zSupportsFreeformMultiWindow = ActivityManagerWrapper.getInstance().supportsFreeformMultiWindow(AnimationSession.this.getContext());
            n nVar = n.f17980a;
            if (!zSupportsFreeformMultiWindow) {
                LogTagBuildersKt.info(AnimationSession.this, "not support freeform");
                return nVar;
            }
            LogTagBuildersKt.info(AnimationSession.this, "minimizePopupWindows");
            MultiWindowManagerWrapper.getInstance().minimizeAllTasksForLauncher();
            return nVar;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01971) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$prepareQuickSwitch$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.session.AnimationSession", f = "AnimationSession.kt", i = {0, 0, 1, 1}, l = {722, 727}, m = "prepareQuickSwitch", n = {"this", "displaySize", "this", "displaySize"}, s = {"L$0", "L$1", "L$0", "L$1"})
    public static final class C01981 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public C01981(Continuation<? super C01981> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AnimationSession.this.prepareQuickSwitch(null, 0, this);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$quickSwitchLaunchTask$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.session.AnimationSession", f = "AnimationSession.kt", i = {0, 1, 2, 3, 3}, l = {700, 701, 702, 706}, m = "quickSwitchLaunchTask", n = {"this", "this", "this", "this", "direction"}, s = {"L$0", "L$0", "L$0", "L$0", "Z$0"})
    public static final class C01991 extends ContinuationImpl {
        Object L$0;
        boolean Z$0;
        int label;
        /* synthetic */ Object result;

        public C01991(Continuation<? super C01991> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AnimationSession.this.quickSwitchLaunchTask(false, null, 0, this);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$quickSwitchLaunchTask$3, reason: invalid class name and case insensitive filesystem */
    public static final class C02003 extends k implements um.a {
        final /* synthetic */ boolean $direction;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02003(boolean z2) {
            super(0);
            this.$direction = z2;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m91invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m91invoke() {
            AnimationSession.this.taskViewInteraction.startQuickSwitchWithThreeFinger(this.$direction);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$sendMoveEventToGestureTaskListView$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.session.AnimationSession$sendMoveEventToGestureTaskListView$1", f = "AnimationSession.kt", i = {}, l = {568}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02011 extends SuspendLambda implements e {
        final /* synthetic */ Rect $leashTargetRect;
        final /* synthetic */ Rect $topRect;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02011(Rect rect, Rect rect2, Continuation<? super C02011> continuation) {
            super(2, continuation);
            this.$topRect = rect;
            this.$leashTargetRect = rect2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return AnimationSession.this.new C02011(this.$topRect, this.$leashTargetRect, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                LeashSizeCalculator leashSizeCalculator = AnimationSession.this.leashSizeCalculator;
                Rect rect = this.$topRect;
                AnimationSession animationSession = AnimationSession.this;
                Rect rect2 = this.$leashTargetRect;
                leashSizeCalculator.setFullscreenProgress(rect);
                MutableStateFlow mutableStateFlow = animationSession.topPositionByGesture;
                LeashTask leashTask = new LeashTask(null, leashSizeCalculator.getCurrentCornerRadius(leashSizeCalculator.getFullScreenProgress(), 0.0f), rect2, 0.0f, leashSizeCalculator.getFullScreenProgress(), false, 32, null);
                LogTagBuildersKt.info(animationSession, "gesture taskPosition " + leashTask.getTargetRect());
                this.L$0 = leashSizeCalculator;
                this.label = 1;
                if (mutableStateFlow.emit(leashTask, this) == coroutine_suspended) {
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
            return ((C02011) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$sendRequestTaskViewPosition$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.session.AnimationSession$sendRequestTaskViewPosition$1", f = "AnimationSession.kt", i = {}, l = {515}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02021 extends SuspendLambda implements e {
        final /* synthetic */ boolean $isToggle;
        final /* synthetic */ int $targetTaskAdapterPosition;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02021(boolean z2, int i6, Continuation<? super C02021> continuation) {
            super(2, continuation);
            this.$isToggle = z2;
            this.$targetTaskAdapterPosition = i6;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            C02021 c02021 = AnimationSession.this.new C02021(this.$isToggle, this.$targetTaskAdapterPosition, continuation);
            c02021.L$0 = obj;
            return c02021;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                final CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
                LogTagBuildersKt.info(AnimationSession.this, "toggleRecents - wait recents activity started");
                MutableStateFlow mutableStateFlow = AnimationSession.this._recentsActivityStarted;
                final AnimationSession animationSession = AnimationSession.this;
                final boolean z2 = this.$isToggle;
                final int i10 = this.$targetTaskAdapterPosition;
                FlowCollector flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.session.AnimationSession.sendRequestTaskViewPosition.1.1

                    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$sendRequestTaskViewPosition$1$1$1, reason: invalid class name and collision with other inner class name */
                    public /* synthetic */ class C00391 extends j implements um.a {
                        public C00391(Object obj) {
                            super(0, obj, AnimationSession.class, "requestScreenshotRunningTask", "requestScreenshotRunningTask()V");
                        }

                        @Override // um.a
                        /* JADX INFO: renamed from: invoke */
                        public /* bridge */ /* synthetic */ Object mo181invoke() {
                            m92invoke();
                            return n.f17980a;
                        }

                        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
                        public final void m92invoke() {
                            ((AnimationSession) this.receiver).requestScreenshotRunningTask();
                        }
                    }

                    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$sendRequestTaskViewPosition$1$1$2, reason: invalid class name */
                    public static final class AnonymousClass2 extends k implements um.a {
                        final /* synthetic */ CoroutineScope $$this$launch;
                        final /* synthetic */ AnimationSession this$0;

                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        public AnonymousClass2(AnimationSession animationSession, CoroutineScope coroutineScope) {
                            super(0);
                            this.this$0 = animationSession;
                            this.$$this$launch = coroutineScope;
                        }

                        @Override // um.a
                        /* JADX INFO: renamed from: invoke */
                        public /* bridge */ /* synthetic */ Object mo181invoke() {
                            m93invoke();
                            return n.f17980a;
                        }

                        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
                        public final void m93invoke() {
                            this.this$0.requestFinishRecentAnimation();
                            CoroutineScopeKt.cancel$default(this.$$this$launch, null, 1, null);
                        }
                    }

                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit(((Boolean) obj2).booleanValue(), (Continuation<? super n>) continuation);
                    }

                    public final Object emit(boolean z3, Continuation<? super n> continuation) {
                        LogTagBuildersKt.info(animationSession, "toggleRecents recentsActivityStarted: " + z3);
                        if (z3) {
                            animationSession.recentInteraction.sendRequestTaskViewPositionEvent(z2, i10);
                            animationSession.timeoutStartFinishRecentAnimation(new C00391(animationSession), "Request TaskView position.");
                            CoroutineScopeKt.cancel$default(coroutineScope, null, 1, null);
                        } else {
                            AnimationSession animationSession2 = animationSession;
                            animationSession2.timeoutStartFinishRecentAnimation(new AnonymousClass2(animationSession2, coroutineScope), "Waiting Recents activity started.");
                        }
                        return n.f17980a;
                    }
                };
                this.label = 1;
                if (mutableStateFlow.collect(flowCollector, this) == coroutine_suspended) {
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
            return ((C02021) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$startHomeBindGestureTaskListView$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.session.AnimationSession", f = "AnimationSession.kt", i = {0, 0, 0}, l = {458}, m = "startHomeBindGestureTaskListView", n = {"this", "downEvent", "displaySize"}, s = {"L$0", "L$1", "L$2"})
    public static final class C02031 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        public C02031(Continuation<? super C02031> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AnimationSession.this.startHomeBindGestureTaskListView(null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$startHomeQuickSwitchAnimation$2, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.session.AnimationSession$startHomeQuickSwitchAnimation$2", f = "AnimationSession.kt", i = {}, l = {443}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02042 extends SuspendLambda implements e {
        int label;

        public C02042(Continuation<? super C02042> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return AnimationSession.this.new C02042(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                SharedFlow<Float> homeFadeProgress = AnimationSession.this.taskViewInteraction.getHomeFadeProgress();
                final AnimationSession animationSession = AnimationSession.this;
                FlowCollector<? super Float> flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.session.AnimationSession.startHomeQuickSwitchAnimation.2.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit(((Number) obj2).floatValue(), (Continuation<? super n>) continuation);
                    }

                    public final Object emit(float f10, Continuation<? super n> continuation) {
                        animationSession.recentsAnimationAction.startHomeQuickSwitchAnimation(f10, false);
                        return n.f17980a;
                    }
                };
                this.label = 1;
                if (homeFadeProgress.collect(flowCollector, this) == coroutine_suspended) {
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
            return ((C02042) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$startRecentEnterAnimation$1, reason: invalid class name and case insensitive filesystem */
    public /* synthetic */ class C02051 extends j implements um.a {
        public C02051(Object obj) {
            super(0, obj, AnimationSession.class, "requestScreenshotRunningTask", "requestScreenshotRunningTask()V");
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m94invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m94invoke() {
            ((AnimationSession) this.receiver).requestScreenshotRunningTask();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$toggleRecentsView$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.session.AnimationSession", f = "AnimationSession.kt", i = {0, 0, 0}, l = {475}, m = "toggleRecentsView", n = {"this", "displaySize", "taskId"}, s = {"L$0", "L$1", "I$0"})
    public static final class C02061 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public C02061(Continuation<? super C02061> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AnimationSession.this.toggleRecentsView(0, null, this);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.session.AnimationSession$toggleRecentsView$3, reason: invalid class name and case insensitive filesystem */
    public /* synthetic */ class C02083 extends j implements um.a {
        public C02083(Object obj) {
            super(0, obj, AnimationSession.class, "requestFinishRecentAnimation", "requestFinishRecentAnimation()V");
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m96invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m96invoke() {
            ((AnimationSession) this.receiver).requestFinishRecentAnimation();
        }
    }

    static {
        m mVar = new m(AnimationSession.class, "taskListViewAppeared", "getTaskListViewAppeared()Z");
        a0.f16605a.getClass();
        $$delegatedProperties = new o[]{mVar, new m(AnimationSession.class, "controlByView", "getControlByView()Z")};
        Companion = new Companion(null);
    }

    @Inject
    public AnimationSession(@ApplicationContext Context context, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, RecentsAnimationAction recentsAnimationAction, RecentInteraction recentInteraction, TaskViewInteraction taskViewInteraction, TopTaskUseCase topTaskUseCase, RegionManager regionManager, NavigationRepository navigationRepository) {
        gi.k.m(context, "context");
        gi.k.m(coroutineDispatcher, "immediateDispatcher");
        gi.k.m(coroutineDispatcher2, "defaultDispatcher");
        gi.k.m(recentsAnimationAction, "recentsAnimationAction");
        gi.k.m(recentInteraction, "recentInteraction");
        gi.k.m(taskViewInteraction, "taskViewInteraction");
        gi.k.m(topTaskUseCase, "topTaskUseCase");
        gi.k.m(regionManager, "regionManager");
        gi.k.m(navigationRepository, "navigationRepository");
        this.context = context;
        this.immediateDispatcher = coroutineDispatcher;
        this.defaultDispatcher = coroutineDispatcher2;
        this.recentsAnimationAction = recentsAnimationAction;
        this.recentInteraction = recentInteraction;
        this.taskViewInteraction = taskViewInteraction;
        this.topTaskUseCase = topTaskUseCase;
        this.regionManager = regionManager;
        this.tag = "AnimationSession";
        final Boolean bool = Boolean.FALSE;
        this.taskListViewAppeared$delegate = new b(bool) { // from class: com.honeyspace.gesture.session.AnimationSession$special$$inlined$observable$1
            @Override // xm.b
            public void afterChange(o oVar, Boolean bool2, Boolean bool3) {
                gi.k.m(oVar, "property");
                boolean zBooleanValue = bool3.booleanValue();
                bool2.booleanValue();
                LogTagBuildersKt.info(this, "taskListView appeared : " + zBooleanValue);
                TopTasksDrawManager.Companion.animationSpeed(zBooleanValue);
                this.recentInteraction.gestureTaskListViewAppeared(zBooleanValue, this.topTaskUseCase.isHomeTask());
            }
        };
        this.controlByView$delegate = new b(bool) { // from class: com.honeyspace.gesture.session.AnimationSession$special$$inlined$observable$2
            @Override // xm.b
            public void afterChange(o oVar, Boolean bool2, Boolean bool3) {
                gi.k.m(oVar, "property");
                boolean zBooleanValue = bool3.booleanValue();
                bool2.booleanValue();
                LogTagBuildersKt.info(this, "controlByView with taskListView " + zBooleanValue);
            }
        };
        this.leashSizeCalculator = new LeashSizeCalculator(context, getSessionScope());
        this.topPositionByGesture = StateFlowKt.MutableStateFlow(new LeashTask(null, 0.0f, new Rect(), 0.0f, 0.0f, false, 32, null));
        this.runningTask = -1;
        this.taskList = nm.o.f18313e;
        this.toggleRecentsCallback = AnimationSession$toggleRecentsCallback$1.INSTANCE;
        taskViewInteraction.setRecentAnimFinishCallback(new AnonymousClass1(this));
        taskViewInteraction.setHomeStartCallback(new AnonymousClass2(this));
        taskViewInteraction.setHideLeashOverlayTargetCallback(new AnonymousClass3(this.recentsAnimationAction));
        taskViewInteraction.setRecentsPreloadThumbnailDataCallback(new AnonymousClass4());
        taskViewInteraction.setCancelTimeoutRecentEnteringAnimCallback(new AnonymousClass5());
        recentInteraction.setRecentAnimCallback(new AnonymousClass6(this), new AnonymousClass7(this));
        this.recentsAnimationAction.repeatOnTopDrawUpdate(new AnonymousClass8());
        BuildersKt__Builders_commonKt.launch$default(getSessionScope(), null, null, new AnonymousClass9(null), 3, null);
        this.recentsAnimationAction.launchOnStart(new AnonymousClass10());
        this.recentsAnimationAction.launchOnStarted(new AnonymousClass11());
        this.recentsAnimationAction.launchOnRecentStarted(new AnonymousClass12());
        this.recentsAnimationAction.repeatOnCancel(new AnonymousClass13());
        this.recentsAnimationAction.repeatOnFinish(new AnonymousClass14());
        this.recentsAnimationAction.runOnScreenshotTaskFinish(new AnonymousClass15());
        if (navigationRepository.getCurrentMode() == NaviMode.NO_BUTTON && !getSystemController().isLauncherVisible() && !getSystemController().isRecentsVisible() && !topTaskUseCase.isRootChooseActivity()) {
            BuildersKt__Builders_commonKt.launch$default(getSessionScope(), null, null, new AnonymousClass16(null), 3, null);
        }
        BuildersKt__Builders_commonKt.launch$default(getSessionScope(), null, null, new AnonymousClass17(null), 3, null);
        this.downPos = new PointF();
        this._recentsActivityStarted = StateFlowKt.MutableStateFlow(bool);
        this.homeQuickSwitchSession = new HomeQuickSwitchSession(this, false, false, false, 7, null);
    }

    private final void appearTaskListView(boolean z2, MotionEvent motionEvent) {
        if (this.taskViewInteraction.isBindOverlayWindow()) {
            LogTagBuildersKt.info(this, "GestureOverlayWindow already attached.");
            return;
        }
        LogTagBuildersKt.info(this, "GestureTaskListView not attached. RecentsAnimation will start");
        this.taskViewInteraction.bindGestureTaskListView(this.leashSizeCalculator.getFullDisplaySize(), this.taskList, getCurrentTopDrawnRect(this.leashSizeCalculator.getFullDisplaySize()), (64 & 8) != 0 ? null : motionEvent, (64 & 16) != 0 ? -1 : this.runningTask, (64 & 32) != 0 ? false : this.homeQuickSwitchSession.isRunning(), (64 & 64) != 0 ? false : false, (64 & 128) != 0 ? false : z2, this.leashSizeCalculator);
        this.recentsAnimationAction.appearTaskListView();
        setTaskListViewAppeared(true);
    }

    public static /* synthetic */ void appearTaskListView$default(AnimationSession animationSession, boolean z2, MotionEvent motionEvent, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            z2 = false;
        }
        animationSession.appearTaskListView(z2, motionEvent);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean getControlByView() {
        return ((Boolean) this.controlByView$delegate.getValue(this, $$delegatedProperties[1])).booleanValue();
    }

    private final RectF getCurrentTopDrawnRect(Point point) {
        return this.leashSizeCalculator.getTopDrawnRect().isEmpty() ? new RectF(0.0f, 0.0f, point.x, point.y) : this.leashSizeCalculator.getTopDrawnRect();
    }

    private final PointF getDisplacement(MotionEvent motionEvent) {
        PointF pointFDisplacement = AnimationSessionKt.displacement(this.downPos, motionEvent, this.regionManager.getRegionPosition());
        if (this.homeQuickSwitchSession.getNeedApplyExtraDisplacement()) {
            float f10 = pointFDisplacement.x;
            pointFDisplacement.x = f10 + getHomeQuickSwitchExtraScroll(f10);
            pointFDisplacement.y -= this.leashSizeCalculator.getFullDisplaySize().y * 0.15f;
        }
        int i6 = this.extraTouchSlop;
        if (i6 > 0) {
            pointFDisplacement.y = Math.min(0.0f, pointFDisplacement.y + i6);
        }
        return pointFDisplacement;
    }

    private final float getHomeQuickSwitchExtraScroll(float f10) {
        float f11 = this.leashSizeCalculator.getFullDisplaySize().x;
        return this.downPos.x + f10 > f11 ? -f10 : f10 - f11;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int getSysUiStatusNavFlags(int i6) {
        return ((i6 & 8) != 0 ? 4 : 8) | 0 | ((i6 & 16) != 0 ? 1 : 2);
    }

    private final HoneySystemController getSystemController() {
        return HoneySpaceUtility.DefaultImpls.getHoneySystemController$default(((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.context), SingletonEntryPoint.class)).getHoneySpaceUtility(), 0, 1, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean getTaskListViewAppeared() {
        return ((Boolean) this.taskListViewAppeared$delegate.getValue(this, $$delegatedProperties[0])).booleanValue();
    }

    private final void minimizeAllTasksForLauncher() {
        BuildersKt__Builders_commonKt.launch$default(getSessionScope(), this.defaultDispatcher, null, new C01971(null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onBackToHomeAfterHomeQuickSwitch() {
        LogTagBuildersKt.info(this, "onBackToHomeAfterHomeQuickSwitch");
        this.recentsAnimationAction.backToHomeActivity();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object prepareQuickSwitch(Point point, int i6, Continuation<? super n> continuation) {
        C01981 c01981;
        if (continuation instanceof C01981) {
            c01981 = (C01981) continuation;
            int i10 = c01981.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                c01981.label = i10 - Integer.MIN_VALUE;
            } else {
                c01981 = new C01981(continuation);
            }
        } else {
            c01981 = new C01981(continuation);
        }
        Object obj = c01981.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = c01981.label;
        if (i11 == 0) {
            uh.a.l0(obj);
            this.taskViewInteraction.removeDownMotionEvent();
            this.leashSizeCalculator.getFullDisplaySize().set(point.x, point.y);
            setControlByView(true);
            int i12 = this.runningTask;
            boolean z2 = i12 != -1 && i6 == i12;
            if (this.homeQuickSwitchSession.isRunning()) {
                c01981.L$0 = this;
                c01981.L$1 = point;
                c01981.label = 1;
                if (updateTaskList(c01981) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                Point point2 = point;
                this.appearTaskListView(true, null);
                RecentsAnimationAction.DefaultImpls.start$default(this.recentsAnimationAction, this.topTaskUseCase.taskId(), point2, false, 4, null);
            } else {
                if (!z2) {
                    c01981.L$0 = this;
                    c01981.L$1 = point;
                    c01981.label = 2;
                    if (updateTaskList(c01981) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    RecentsAnimationAction.DefaultImpls.start$default(this.recentsAnimationAction, this.topTaskUseCase.taskId(), point, false, 4, null);
                }
                this.appearTaskListView(true, null);
            }
        } else if (i11 == 1) {
            point = (Point) c01981.L$1;
            this = (AnimationSession) c01981.L$0;
            uh.a.l0(obj);
            Point point3 = point;
            this.appearTaskListView(true, null);
            RecentsAnimationAction.DefaultImpls.start$default(this.recentsAnimationAction, this.topTaskUseCase.taskId(), point3, false, 4, null);
        } else {
            if (i11 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            point = (Point) c01981.L$1;
            this = (AnimationSession) c01981.L$0;
            uh.a.l0(obj);
            RecentsAnimationAction.DefaultImpls.start$default(this.recentsAnimationAction, this.topTaskUseCase.taskId(), point, false, 4, null);
            this.appearTaskListView(true, null);
        }
        return n.f17980a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:30:0x008e A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:33:0x0099 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object quickSwitchLaunchTask(boolean z2, Point point, int i6, Continuation<? super n> continuation) {
        C01991 c01991;
        RecentInteraction recentInteraction;
        List<GroupTask> list;
        boolean z3;
        if (continuation instanceof C01991) {
            c01991 = (C01991) continuation;
            int i10 = c01991.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                c01991.label = i10 - Integer.MIN_VALUE;
            } else {
                c01991 = new C01991(continuation);
            }
        } else {
            c01991 = new C01991(continuation);
        }
        Object obj = c01991.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = c01991.label;
        n nVar = n.f17980a;
        if (i11 != 0) {
            if (i11 == 1) {
                this = (AnimationSession) c01991.L$0;
                uh.a.l0(obj);
                recentInteraction = this.recentInteraction;
                list = this.taskList;
                z3 = this.homeIsOnTop;
                c01991.L$0 = this;
                c01991.label = 2;
                if (recentInteraction.updateTaskList(list, z3, true, c01991) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                c01991.L$0 = this;
                c01991.label = 3;
                if (this.startHomeQuickSwitchAnimation(c01991) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else if (i11 == 2) {
                this = (AnimationSession) c01991.L$0;
                uh.a.l0(obj);
                c01991.L$0 = this;
                c01991.label = 3;
                if (this.startHomeQuickSwitchAnimation(c01991) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else if (i11 == 3) {
                this = (AnimationSession) c01991.L$0;
                uh.a.l0(obj);
            } else {
                if (i11 != 4) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                z2 = c01991.Z$0;
                this = (AnimationSession) c01991.L$0;
                uh.a.l0(obj);
                this.recentsAnimationAction.launchOnStarted(this.new C02003(z2));
            }
            this.taskViewInteraction.startQuickSwitchWithThreeFinger(true);
        } else {
            uh.a.l0(obj);
            if (this.topTaskUseCase.isHomeTask() && i6 == -1) {
                if (z2) {
                    HomeQuickSwitchSession homeQuickSwitchSession = this.homeQuickSwitchSession;
                    homeQuickSwitchSession.setRunning(true);
                    homeQuickSwitchSession.setDoLaunchTask(true);
                    c01991.L$0 = this;
                    c01991.label = 1;
                    if (prepareQuickSwitch(point, i6, c01991) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    recentInteraction = this.recentInteraction;
                    list = this.taskList;
                    z3 = this.homeIsOnTop;
                    c01991.L$0 = this;
                    c01991.label = 2;
                    if (recentInteraction.updateTaskList(list, z3, true, c01991) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    c01991.L$0 = this;
                    c01991.label = 3;
                    if (this.startHomeQuickSwitchAnimation(c01991) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    this.taskViewInteraction.startQuickSwitchWithThreeFinger(true);
                }
            } else if (!this.topTaskUseCase.isRecentsTaks()) {
                c01991.L$0 = this;
                c01991.Z$0 = z2;
                c01991.label = 4;
                if (prepareQuickSwitch(point, i6, c01991) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                this.recentsAnimationAction.launchOnStarted(this.new C02003(z2));
            }
        }
        return nVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void requestFinishRecentAnimation() {
        LogTagBuildersKt.info(this, "requestFinishRecentAnimation()");
        TimeoutJobHelper timeoutJobHelper = this.timeoutRecentEnteringAnimHelper;
        if (timeoutJobHelper != null) {
            timeoutJobHelper.cancelCurrentJob();
        }
        setTaskListViewAppeared(false);
        if (this.runningTask != -1) {
            if (this.willGoToRecents && this.dontFinishByCommand) {
                LogTagBuildersKt.debug(this, "don't finish by command");
            } else {
                this.recentsAnimationAction.finish();
            }
        }
        this.willGoToRecents = false;
        this.recentInteraction.sendRecentsAnimationEvent(false);
        this._recentsActivityStarted.setValue(Boolean.FALSE);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void requestScreenshotRunningTask() {
        Object next;
        boolean z2;
        Iterator<T> it = this.taskList.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            List<Task> tasks = ((GroupTask) next).getTasks();
            z2 = false;
            if (!(tasks instanceof Collection) || !tasks.isEmpty()) {
                Iterator<T> it2 = tasks.iterator();
                while (it2.hasNext()) {
                    if (((Task) it2.next()).key.f4893id == this.runningTask) {
                        z2 = true;
                        break;
                    }
                }
            }
        } while (!z2);
        GroupTask groupTask = (GroupTask) next;
        if (groupTask != null) {
            this.taskViewInteraction.screenshotTaskToRecents(nm.m.X0(groupTask.getTasks()));
        } else {
            requestFinishRecentAnimation();
        }
    }

    private final void sendMoveEventToGestureTaskListView(MotionEvent motionEvent) {
        mm.f fVarCalculateTopRect = this.leashSizeCalculator.calculateTopRect(getDisplacement(motionEvent));
        Rect rect = (Rect) fVarCalculateTopRect.f17966e;
        Rect rect2 = (Rect) fVarCalculateTopRect.f17967h;
        if (this.leashSizeCalculator.getFullDisplaySize().y == 0) {
            LogTagBuildersKt.debug(this, "display size isn't set");
            return;
        }
        MotionEvent motionEventObtain = AnimationSessionKt.obtain(motionEvent, this.regionManager.getRegionPosition());
        this.taskViewInteraction.onMove(motionEventObtain, rect, getControlByView());
        motionEventObtain.recycle();
        if (getControlByView()) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(getSessionScope(), this.immediateDispatcher, null, new C02011(rect, rect2, null), 2, null);
    }

    private final void sendRequestTaskViewPosition(boolean z2, int i6) {
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(this.immediateDispatcher), null, null, new C02021(z2, i6, null), 3, null);
    }

    private final void setControlByView(boolean z2) {
        this.controlByView$delegate.setValue(this, $$delegatedProperties[1], Boolean.valueOf(z2));
    }

    private final void setTaskListViewAppeared(boolean z2) {
        this.taskListViewAppeared$delegate.setValue(this, $$delegatedProperties[0], Boolean.valueOf(z2));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object startHomeBindGestureTaskListView(MotionEvent motionEvent, Point point, Continuation<? super n> continuation) {
        C02031 c02031;
        if (continuation instanceof C02031) {
            c02031 = (C02031) continuation;
            int i6 = c02031.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                c02031.label = i6 - Integer.MIN_VALUE;
            } else {
                c02031 = new C02031(continuation);
            }
        } else {
            c02031 = new C02031(continuation);
        }
        Object obj = c02031.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = c02031.label;
        if (i10 == 0) {
            uh.a.l0(obj);
            LogTagBuildersKt.info(this, "startHomeBindGestureTaskListView() called with: downEvent = " + motionEvent + ",  displaySize = " + point);
            this.leashSizeCalculator.getFullDisplaySize().set(point.x, point.y);
            c02031.L$0 = this;
            c02031.L$1 = motionEvent;
            c02031.L$2 = point;
            c02031.label = 1;
            if (updateTaskList(c02031) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            point = (Point) c02031.L$2;
            motionEvent = (MotionEvent) c02031.L$1;
            this = (AnimationSession) c02031.L$0;
            uh.a.l0(obj);
        }
        Point point2 = point;
        this.taskViewInteraction.bindGestureTaskListView(point2, this.taskList, this.getCurrentTopDrawnRect(point2), (64 & 8) != 0 ? null : motionEvent, (64 & 16) != 0 ? -1 : 0, (64 & 32) != 0 ? false : this.homeQuickSwitchSession.isRunning(), (64 & 64) != 0 ? false : false, (64 & 128) != 0 ? false : false, this.leashSizeCalculator);
        return n.f17980a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object startHomeQuickSwitchAnimation(Continuation<? super n> continuation) {
        boolean zIsDefaultHomeTask = this.topTaskUseCase.isDefaultHomeTask(this.context);
        n nVar = n.f17980a;
        if (!zIsDefaultHomeTask) {
            LogTagBuildersKt.info(this, "HomeQuickSwitch animation blocked. It's not a default Launcher.");
            return nVar;
        }
        Job homeQuickSwitchAnimationJob = this.homeQuickSwitchSession.getHomeQuickSwitchAnimationJob();
        if (homeQuickSwitchAnimationJob != null) {
            Job.DefaultImpls.cancel$default(homeQuickSwitchAnimationJob, (CancellationException) null, 1, (Object) null);
        }
        this.homeQuickSwitchSession.setHomeQuickSwitchAnimationJob(BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(this.immediateDispatcher), null, null, new C02042(null), 3, null));
        return nVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void startRecentEnterAnimation(TaskViewInfo taskViewInfo) {
        timeoutStartFinishRecentAnimation(new C02051(this), "Start Recent enter anim.");
        this.taskViewInteraction.startRecentEnterAnimation(taskViewInfo);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void timeoutStartFinishRecentAnimation(um.a aVar, String str) {
        if (this.timeoutRecentEnteringAnimHelper == null) {
            this.timeoutRecentEnteringAnimHelper = new TimeoutJobHelper(this.context, getSessionScope());
        }
        TimeoutJobHelper timeoutJobHelper = this.timeoutRecentEnteringAnimHelper;
        if (timeoutJobHelper != null) {
            timeoutJobHelper.runAfterTimeoutDuration(aVar, str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x001b  */
    public final Object toggleRecentsView(int i6, Point point, Continuation<? super n> continuation) {
        C02061 c02061;
        int i10;
        Point point2;
        AnimationSession animationSession = this;
        if (continuation instanceof C02061) {
            c02061 = (C02061) continuation;
            int i11 = c02061.label;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                c02061.label = i11 - Integer.MIN_VALUE;
            } else {
                c02061 = animationSession.new C02061(continuation);
            }
        } else {
            c02061 = animationSession.new C02061(continuation);
        }
        Object obj = c02061.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = c02061.label;
        if (i12 == 0) {
            uh.a.l0(obj);
            LogTagBuildersKt.info(animationSession, "toggleRecentView() called with: displaySize = " + point + ", taskId = " + i6);
            animationSession.setTaskListViewAppeared(true);
            animationSession.setControlByView(true);
            Flow<List<GroupTask>> taskListFlow = getTaskListUseCase().getTaskListFlow();
            FlowCollector<? super List<GroupTask>> flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.session.AnimationSession.toggleRecentsView.2
                @Override // kotlinx.coroutines.flow.FlowCollector
                public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation2) {
                    return emit((List<GroupTask>) obj2, (Continuation<? super n>) continuation2);
                }

                public final Object emit(List<GroupTask> list, Continuation<? super n> continuation2) {
                    AnimationSession.this.taskList = list;
                    AnimationSession animationSession2 = AnimationSession.this;
                    animationSession2.homeIsOnTop = animationSession2.topTaskUseCase.isHomeTask();
                    LogTagBuildersKt.info(AnimationSession.this, "toggleRecentsView taskList updated");
                    return n.f17980a;
                }
            };
            c02061.L$0 = animationSession;
            c02061.L$1 = point;
            c02061.I$0 = i6;
            c02061.label = 1;
            if (taskListFlow.collect(flowCollector, c02061) == coroutine_suspended) {
                return coroutine_suspended;
            }
            i10 = i6;
            point2 = point;
        } else {
            if (i12 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            int i13 = c02061.I$0;
            Point point3 = (Point) c02061.L$1;
            AnimationSession animationSession2 = (AnimationSession) c02061.L$0;
            uh.a.l0(obj);
            i10 = i13;
            point2 = point3;
            animationSession = animationSession2;
        }
        animationSession.recentsAnimationAction.start(i10, point2, true);
        animationSession.leashSizeCalculator.getFullDisplaySize().set(point2.x, point2.y);
        animationSession.recentsAnimationAction.startRecentsScreen();
        animationSession.recentInteraction.sendRecentsAnimationEvent(true);
        boolean z2 = animationSession.homeIsOnTop;
        n nVar = n.f17980a;
        if (z2) {
            LogTagBuildersKt.info(animationSession, "toggleRecents homeIsOnTop return");
            animationSession.timeoutStartFinishRecentAnimation(new C02083(animationSession), "Toggle");
            return nVar;
        }
        animationSession.sendRequestTaskViewPosition(true, (animationSession.taskList.size() <= 1 || animationSession.taskViewInteraction.bindGestureTaskListView(point2, animationSession.taskList, animationSession.getCurrentTopDrawnRect(point2), (64 & 8) != 0 ? null : null, (64 & 16) != 0 ? -1 : i10, (64 & 32) != 0 ? false : false, (64 & 64) != 0 ? false : true, (64 & 128) != 0 ? false : false, animationSession.leashSizeCalculator)) ? 0 : 1);
        animationSession.taskViewInteraction.appearTaskListWithoutAnimation();
        return nVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object updateTaskList(Continuation<? super n> continuation) {
        Object objCollect = getTaskListUseCase().getTaskListFlow().collect(new FlowCollector() { // from class: com.honeyspace.gesture.session.AnimationSession.updateTaskList.2
            @Override // kotlinx.coroutines.flow.FlowCollector
            public /* bridge */ /* synthetic */ Object emit(Object obj, Continuation continuation2) {
                return emit((List<GroupTask>) obj, (Continuation<? super n>) continuation2);
            }

            public final Object emit(List<GroupTask> list, Continuation<? super n> continuation2) {
                AnimationSession.this.taskList = list;
                AnimationSession animationSession = AnimationSession.this;
                animationSession.homeIsOnTop = animationSession.topTaskUseCase.isHomeTask();
                LogTagBuildersKt.info(AnimationSession.this, "startBindGestureTaskListView taskList updated");
                return n.f17980a;
            }
        }, continuation);
        return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : n.f17980a;
    }

    /* JADX WARN: Code duplicated, block: B:30:0x0108  */
    /* JADX WARN: Code duplicated, block: B:32:0x010b  */
    /* JADX WARN: Code duplicated, block: B:34:0x0118 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:35:0x0119  */
    /* JADX WARN: Code duplicated, block: B:50:0x01c4 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:51:0x01c5  */
    /* JADX WARN: Code duplicated, block: B:54:0x01df A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    public final Object doAction(ActionEvent actionEvent, Continuation<? super n> continuation) {
        C01941 c01941;
        ActionEvent.StartTaskMoveAnimation startTaskMoveAnimation;
        AnimationSession animationSession;
        ActionEvent actionEvent2;
        RecentInteraction recentInteraction;
        List<GroupTask> list;
        boolean z2;
        AnimationSession animationSession2;
        ActionEvent actionEvent3;
        AnimationSession animationSession3 = this;
        ActionEvent actionEvent4 = actionEvent;
        if (continuation instanceof C01941) {
            c01941 = (C01941) continuation;
            int i6 = c01941.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                c01941.label = i6 - Integer.MIN_VALUE;
            } else {
                c01941 = animationSession3.new C01941(continuation);
            }
        } else {
            c01941 = animationSession3.new C01941(continuation);
        }
        C01941 c01942 = c01941;
        Object obj = c01942.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = c01942.label;
        n nVar = n.f17980a;
        switch (i10) {
            case 0:
                uh.a.l0(obj);
                LogTagBuildersKt.info(animationSession3, "doAction(" + hashCode() + ") called with: event = " + actionEvent4);
                if (actionEvent4 instanceof ActionEvent.StartTaskMoveAnimation) {
                    animationSession3.extraTouchSlop = ((ActionEvent.StartTaskMoveAnimation) actionEvent4).getExtraTouchSlop();
                    RecentInteraction recentInteraction2 = animationSession3.recentInteraction;
                    c01942.L$0 = animationSession3;
                    c01942.L$1 = actionEvent4;
                    c01942.label = 1;
                    if (recentInteraction2.sendEnterWithGestureToRecents(c01942) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    startTaskMoveAnimation = (ActionEvent.StartTaskMoveAnimation) actionEvent4;
                    animationSession3.downPos.set(startTaskMoveAnimation.getDownPos().x, startTaskMoveAnimation.getDownPos().y);
                    animationSession3.hasPendingAnimation = false;
                    animationSession3.leashSizeCalculator.getFullDisplaySize().set(startTaskMoveAnimation.getDisplaySize().x, startTaskMoveAnimation.getDisplaySize().y);
                    if (!(animationSession3.runningTask == -1 && startTaskMoveAnimation.getActionDownRunningTaskId() == animationSession3.runningTask)) {
                        c01942.L$0 = animationSession3;
                        c01942.L$1 = actionEvent4;
                        c01942.label = 2;
                        if (animationSession3.updateTaskList(c01942) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        ActionEvent actionEvent5 = actionEvent4;
                        animationSession = animationSession3;
                        actionEvent2 = actionEvent5;
                        ActionEvent.StartTaskMoveAnimation startTaskMoveAnimation2 = (ActionEvent.StartTaskMoveAnimation) actionEvent2;
                        RecentsAnimationAction.DefaultImpls.start$default(animationSession.recentsAnimationAction, startTaskMoveAnimation2.getTaskId(), startTaskMoveAnimation2.getDisplaySize(), false, 4, null);
                        animationSession.setControlByView(false);
                        animationSession.hasPendingAnimation = false;
                        AnimationSession animationSession4 = animationSession;
                        actionEvent4 = actionEvent2;
                        animationSession3 = animationSession4;
                    }
                    animationSession3.taskViewInteraction.sendActionDownTouchEvent(AnimationSessionKt.obtain(((ActionEvent.StartTaskMoveAnimation) actionEvent4).getMotionEvent(), animationSession3.regionManager.getRegionPosition()));
                    return nVar;
                }
                if (actionEvent4 instanceof ActionEvent.StartHomeTaskMoveAnimation) {
                    ActionEvent.StartHomeTaskMoveAnimation startHomeTaskMoveAnimation = (ActionEvent.StartHomeTaskMoveAnimation) actionEvent4;
                    animationSession3.downPos.set(startHomeTaskMoveAnimation.getDownPos().x, startHomeTaskMoveAnimation.getDownPos().y);
                    if (animationSession3.homeQuickSwitchSession.isRunning()) {
                        LogTagBuildersKt.info(animationSession3, "HomeQuickSwitch, Already bound GestureTaskListView.");
                        return nVar;
                    }
                    HomeQuickSwitchSession homeQuickSwitchSession = animationSession3.homeQuickSwitchSession;
                    homeQuickSwitchSession.setRunning(true);
                    homeQuickSwitchSession.setDoLaunchTask(false);
                    homeQuickSwitchSession.setFollowingInputRunning(false);
                    MotionEvent motionEvent = startHomeTaskMoveAnimation.getMotionEvent();
                    Point displaySize = startHomeTaskMoveAnimation.getDisplaySize();
                    c01942.L$0 = animationSession3;
                    c01942.L$1 = actionEvent4;
                    c01942.label = 3;
                    if (animationSession3.startHomeBindGestureTaskListView(motionEvent, displaySize, c01942) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    RecentsAnimationAction.DefaultImpls.start$default(animationSession3.recentsAnimationAction, animationSession3.topTaskUseCase.taskId(), ((ActionEvent.StartHomeTaskMoveAnimation) actionEvent4).getDisplaySize(), false, 4, null);
                    recentInteraction = animationSession3.recentInteraction;
                    list = animationSession3.taskList;
                    z2 = animationSession3.homeIsOnTop;
                    c01942.L$0 = animationSession3;
                    c01942.L$1 = actionEvent4;
                    c01942.label = 4;
                    if (recentInteraction.updateTaskList(list, z2, true, c01942) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    ActionEvent actionEvent6 = actionEvent4;
                    animationSession2 = animationSession3;
                    actionEvent3 = actionEvent6;
                    animationSession2.setControlByView(true);
                    animationSession2.setTaskListViewAppeared(true);
                    animationSession2.hasPendingAnimation = false;
                    c01942.L$0 = animationSession2;
                    c01942.L$1 = actionEvent3;
                    c01942.label = 5;
                    if (animationSession2.startHomeQuickSwitchAnimation(c01942) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    animationSession2.taskViewInteraction.sendActionDownTouchEvent(((ActionEvent.StartHomeTaskMoveAnimation) actionEvent3).getMotionEvent());
                } else if (actionEvent4 instanceof ActionEvent.ActionDownOnHomeQuickSwitching) {
                    ActionEvent.ActionDownOnHomeQuickSwitching actionDownOnHomeQuickSwitching = (ActionEvent.ActionDownOnHomeQuickSwitching) actionEvent4;
                    animationSession3.downPos.set(actionDownOnHomeQuickSwitching.getDownPos().x, actionDownOnHomeQuickSwitching.getDownPos().y);
                    HomeQuickSwitchSession homeQuickSwitchSession2 = animationSession3.homeQuickSwitchSession;
                    homeQuickSwitchSession2.setDoLaunchTask(false);
                    homeQuickSwitchSession2.setFollowingInputRunning(true);
                    homeQuickSwitchSession2.setRunning(true);
                    animationSession3.taskViewInteraction.sendActionDownTouchEvent(actionDownOnHomeQuickSwitching.getMotionEvent());
                } else if (actionEvent4 instanceof ActionEvent.StartHomeQuickSwitchToRecents) {
                    animationSession3.hasPendingAnimation = true;
                    animationSession3.recentsAnimationAction.startRecentsScreen();
                } else if (actionEvent4 instanceof ActionEvent.TaskMoveAnimation) {
                    if (animationSession3.homeQuickSwitchSession.getGoingToDestination()) {
                        return nVar;
                    }
                    animationSession3.sendMoveEventToGestureTaskListView(((ActionEvent.TaskMoveAnimation) actionEvent4).getMotionEvent());
                } else if (actionEvent4 instanceof ActionEvent.StartHomeScreenAnimation) {
                    animationSession3.setTaskListViewAppeared(false);
                    animationSession3.hasPendingAnimation = true;
                    animationSession3.recentsAnimationAction.startHomeScreen();
                    animationSession3.taskViewInteraction.disappearTaskListWithAnimation();
                    animationSession3.taskViewInteraction.setRunningTaskInfo(-1);
                    minimizeAllTasksForLauncher();
                } else if (actionEvent4 instanceof ActionEvent.StartRecentsActivity) {
                    Trace.beginAsyncSection("GoToRecents", hashCode());
                    RecentInteraction recentInteraction3 = animationSession3.recentInteraction;
                    List<GroupTask> list2 = animationSession3.taskList;
                    boolean z3 = animationSession3.homeIsOnTop;
                    c01942.L$0 = animationSession3;
                    c01942.label = 6;
                    if (RecentInteraction.updateTaskList$default(recentInteraction3, list2, z3, false, c01942, 4, null) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    animationSession3.recentsAnimationAction.startRecentsActivity();
                } else if (actionEvent4 instanceof ActionEvent.StartRecentsScreenAnimation) {
                    animationSession3.setControlByView(true);
                    animationSession3.hasPendingAnimation = true;
                    animationSession3.willGoToRecents = true;
                    animationSession3.recentsAnimationAction.startRecentsScreen();
                    animationSession3.recentsAnimationAction.repeatOnFinish(animationSession3.new C01954());
                } else if (actionEvent4 instanceof ActionEvent.RequestTaskViewPosition) {
                    animationSession3.sendRequestTaskViewPosition(false, ((ActionEvent.RequestTaskViewPosition) actionEvent4).isHomeQuickSwitch() ? 0 : animationSession3.taskViewInteraction.getTargetTaskRecyclerViewAdapterPosition());
                } else if (actionEvent4 instanceof ActionEvent.FinishTaskMoveAnimation) {
                    if (!animationSession3.hasPendingAnimation) {
                        animationSession3.recentsAnimationAction.finish();
                    }
                } else if (actionEvent4 instanceof ActionEvent.StartQuickSwitchLaunchTask) {
                    if (animationSession3.homeQuickSwitchSession.getGoingToDestination()) {
                        return nVar;
                    }
                    animationSession3.setControlByView(true);
                    animationSession3.homeQuickSwitchSession.setDoLaunchTask(true);
                    if (!getTaskListViewAppeared()) {
                        LogTagBuildersKt.info(animationSession3, "taskListView is not visible. Should appear listView.");
                        animationSession3.appearTaskListView(true, ((ActionEvent.StartQuickSwitchLaunchTask) actionEvent4).getMotionEvent());
                    }
                    ActionEvent.StartQuickSwitchLaunchTask startQuickSwitchLaunchTask = (ActionEvent.StartQuickSwitchLaunchTask) actionEvent4;
                    MotionEvent motionEventObtain = AnimationSessionKt.obtain(startQuickSwitchLaunchTask.getMotionEvent(), animationSession3.regionManager.getRegionPosition());
                    if (startQuickSwitchLaunchTask.getMoveLeash()) {
                        animationSession3.recentsAnimationAction.launchOnStarted(animationSession3.new C01965(actionEvent4, motionEventObtain));
                    } else {
                        animationSession3.taskViewInteraction.startQuickSwitchLaunchTask(startQuickSwitchLaunchTask.getVelocity(), motionEventObtain);
                    }
                } else {
                    if (actionEvent4 instanceof ActionEvent.StartRecentsToggle) {
                        ActionEvent.StartRecentsToggle startRecentsToggle = (ActionEvent.StartRecentsToggle) actionEvent4;
                        int taskId = startRecentsToggle.getTaskId();
                        Point displaySize2 = startRecentsToggle.getDisplaySize();
                        c01942.label = 7;
                        return animationSession3.toggleRecentsView(taskId, displaySize2, c01942) == coroutine_suspended ? coroutine_suspended : nVar;
                    }
                    if (actionEvent4 instanceof ActionEvent.StartOnLockScreen) {
                        ActionEvent.StartOnLockScreen startOnLockScreen = (ActionEvent.StartOnLockScreen) actionEvent4;
                        animationSession3.recentsAnimationAction.start(startOnLockScreen.getTaskId(), startOnLockScreen.getDisplaySize(), false);
                    } else if (actionEvent4 instanceof ActionEvent.MoveOnLockScreen) {
                        animationSession3.recentsAnimationAction.move(((ActionEvent.MoveOnLockScreen) actionEvent4).getLeashTask());
                    } else if (actionEvent4 instanceof ActionEvent.FinishOnLockScreen) {
                        animationSession3.recentsAnimationAction.finishOnLockScreen(((ActionEvent.FinishOnLockScreen) actionEvent4).isFling());
                    } else if (actionEvent4 instanceof ActionEvent.CancelRecentsAnimation) {
                        animationSession3.recentsAnimationAction.cancel();
                    } else if (actionEvent4 instanceof ActionEvent.AppearTaskList) {
                        ActionEvent.AppearTaskList appearTaskList = (ActionEvent.AppearTaskList) actionEvent4;
                        animationSession3.appearTaskListView(appearTaskList.isAnimate(), appearTaskList.getMotionEvent());
                    } else if (actionEvent4 instanceof ActionEvent.DisappearHomeQuickSwitch) {
                        animationSession3.hasPendingAnimation = true;
                        animationSession3.taskViewInteraction.disappearTaskListWithAnimation();
                        onBackToHomeAfterHomeQuickSwitch();
                    } else {
                        if (actionEvent4 instanceof ActionEvent.StartQuickSwitchNextPrevTask) {
                            ActionEvent.StartQuickSwitchNextPrevTask startQuickSwitchNextPrevTask = (ActionEvent.StartQuickSwitchNextPrevTask) actionEvent4;
                            boolean direction = startQuickSwitchNextPrevTask.getDirection();
                            Point displaySize3 = startQuickSwitchNextPrevTask.getDisplaySize();
                            int runningTaskId = startQuickSwitchNextPrevTask.getRunningTaskId();
                            c01942.label = 8;
                            return animationSession3.quickSwitchLaunchTask(direction, displaySize3, runningTaskId, c01942) == coroutine_suspended ? coroutine_suspended : nVar;
                        }
                        if (actionEvent4 instanceof ActionEvent.ForceRecentsAnimationFinish) {
                            LogTagBuildersKt.info(animationSession3, "ForceRecentsAnimationFinish.");
                            animationSession3.recentsAnimationAction.finish();
                        } else if (actionEvent4 instanceof ActionEvent.WallPaperAnimationStart) {
                            animationSession3.recentsAnimationAction.wallpaperAnimatorStart();
                        }
                    }
                }
                return nVar;
            case 1:
                ActionEvent actionEvent7 = (ActionEvent) c01942.L$1;
                AnimationSession animationSession5 = (AnimationSession) c01942.L$0;
                uh.a.l0(obj);
                actionEvent4 = actionEvent7;
                animationSession3 = animationSession5;
                startTaskMoveAnimation = (ActionEvent.StartTaskMoveAnimation) actionEvent4;
                animationSession3.downPos.set(startTaskMoveAnimation.getDownPos().x, startTaskMoveAnimation.getDownPos().y);
                animationSession3.hasPendingAnimation = false;
                animationSession3.leashSizeCalculator.getFullDisplaySize().set(startTaskMoveAnimation.getDisplaySize().x, startTaskMoveAnimation.getDisplaySize().y);
                if (!(animationSession3.runningTask == -1 && startTaskMoveAnimation.getActionDownRunningTaskId() == animationSession3.runningTask)) {
                    c01942.L$0 = animationSession3;
                    c01942.L$1 = actionEvent4;
                    c01942.label = 2;
                    if (animationSession3.updateTaskList(c01942) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    ActionEvent actionEvent8 = actionEvent4;
                    animationSession = animationSession3;
                    actionEvent2 = actionEvent8;
                    ActionEvent.StartTaskMoveAnimation startTaskMoveAnimation3 = (ActionEvent.StartTaskMoveAnimation) actionEvent2;
                    RecentsAnimationAction.DefaultImpls.start$default(animationSession.recentsAnimationAction, startTaskMoveAnimation3.getTaskId(), startTaskMoveAnimation3.getDisplaySize(), false, 4, null);
                    animationSession.setControlByView(false);
                    animationSession.hasPendingAnimation = false;
                    AnimationSession animationSession6 = animationSession;
                    actionEvent4 = actionEvent2;
                    animationSession3 = animationSession6;
                }
                animationSession3.taskViewInteraction.sendActionDownTouchEvent(AnimationSessionKt.obtain(((ActionEvent.StartTaskMoveAnimation) actionEvent4).getMotionEvent(), animationSession3.regionManager.getRegionPosition()));
                return nVar;
            case 2:
                actionEvent2 = (ActionEvent) c01942.L$1;
                animationSession = (AnimationSession) c01942.L$0;
                uh.a.l0(obj);
                ActionEvent.StartTaskMoveAnimation startTaskMoveAnimation4 = (ActionEvent.StartTaskMoveAnimation) actionEvent2;
                RecentsAnimationAction.DefaultImpls.start$default(animationSession.recentsAnimationAction, startTaskMoveAnimation4.getTaskId(), startTaskMoveAnimation4.getDisplaySize(), false, 4, null);
                animationSession.setControlByView(false);
                animationSession.hasPendingAnimation = false;
                AnimationSession animationSession7 = animationSession;
                actionEvent4 = actionEvent2;
                animationSession3 = animationSession7;
                animationSession3.taskViewInteraction.sendActionDownTouchEvent(AnimationSessionKt.obtain(((ActionEvent.StartTaskMoveAnimation) actionEvent4).getMotionEvent(), animationSession3.regionManager.getRegionPosition()));
                return nVar;
            case 3:
                ActionEvent actionEvent9 = (ActionEvent) c01942.L$1;
                AnimationSession animationSession8 = (AnimationSession) c01942.L$0;
                uh.a.l0(obj);
                actionEvent4 = actionEvent9;
                animationSession3 = animationSession8;
                RecentsAnimationAction.DefaultImpls.start$default(animationSession3.recentsAnimationAction, animationSession3.topTaskUseCase.taskId(), ((ActionEvent.StartHomeTaskMoveAnimation) actionEvent4).getDisplaySize(), false, 4, null);
                recentInteraction = animationSession3.recentInteraction;
                list = animationSession3.taskList;
                z2 = animationSession3.homeIsOnTop;
                c01942.L$0 = animationSession3;
                c01942.L$1 = actionEvent4;
                c01942.label = 4;
                if (recentInteraction.updateTaskList(list, z2, true, c01942) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                ActionEvent actionEvent10 = actionEvent4;
                animationSession2 = animationSession3;
                actionEvent3 = actionEvent10;
                animationSession2.setControlByView(true);
                animationSession2.setTaskListViewAppeared(true);
                animationSession2.hasPendingAnimation = false;
                c01942.L$0 = animationSession2;
                c01942.L$1 = actionEvent3;
                c01942.label = 5;
                if (animationSession2.startHomeQuickSwitchAnimation(c01942) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                animationSession2.taskViewInteraction.sendActionDownTouchEvent(((ActionEvent.StartHomeTaskMoveAnimation) actionEvent3).getMotionEvent());
                return nVar;
            case 4:
                actionEvent3 = (ActionEvent) c01942.L$1;
                animationSession2 = (AnimationSession) c01942.L$0;
                uh.a.l0(obj);
                animationSession2.setControlByView(true);
                animationSession2.setTaskListViewAppeared(true);
                animationSession2.hasPendingAnimation = false;
                c01942.L$0 = animationSession2;
                c01942.L$1 = actionEvent3;
                c01942.label = 5;
                if (animationSession2.startHomeQuickSwitchAnimation(c01942) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                animationSession2.taskViewInteraction.sendActionDownTouchEvent(((ActionEvent.StartHomeTaskMoveAnimation) actionEvent3).getMotionEvent());
                return nVar;
            case 5:
                actionEvent3 = (ActionEvent) c01942.L$1;
                animationSession2 = (AnimationSession) c01942.L$0;
                uh.a.l0(obj);
                animationSession2.taskViewInteraction.sendActionDownTouchEvent(((ActionEvent.StartHomeTaskMoveAnimation) actionEvent3).getMotionEvent());
                return nVar;
            case 6:
                animationSession3 = (AnimationSession) c01942.L$0;
                uh.a.l0(obj);
                animationSession3.recentsAnimationAction.startRecentsActivity();
                return nVar;
            case 7:
                uh.a.l0(obj);
            case 8:
                uh.a.l0(obj);
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    @Override // com.honeyspace.gesture.session.Session
    public void dump(PrintWriter printWriter) {
        gi.k.m(printWriter, "pw");
        printWriter.println("AnimationSession[" + getId() + "]:");
        printWriter.println("  time: " + asDateString(getOpenedTime()) + " ~ " + asDateString(getClosedTime()));
        boolean taskListViewAppeared = getTaskListViewAppeared();
        StringBuilder sb2 = new StringBuilder("  taskListViewAppeared=");
        sb2.append(taskListViewAppeared);
        printWriter.println(sb2.toString());
        printWriter.println("  downPos=" + this.downPos);
        printWriter.println("  hasPendingAnimation=" + this.hasPendingAnimation);
        printWriter.println("  willGoToRecents=" + this.willGoToRecents);
    }

    public final Context getContext() {
        return this.context;
    }

    public final CoroutineDispatcher getDefaultDispatcher() {
        return this.defaultDispatcher;
    }

    public final boolean getDontFinishByCommand() {
        return this.dontFinishByCommand;
    }

    public final CoroutineDispatcher getImmediateDispatcher() {
        return this.immediateDispatcher;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final TaskListUseCase getTaskListUseCase() {
        TaskListUseCase taskListUseCase = this.taskListUseCase;
        if (taskListUseCase != null) {
            return taskListUseCase;
        }
        gi.k.Z("taskListUseCase");
        throw null;
    }

    @Override // com.honeyspace.gesture.session.Session
    public void onClose() {
        super.onClose();
        setAlreadyClosed(true);
    }

    public final void runToggleRecents(um.a aVar) {
        gi.k.m(aVar, "toggleRecentCallback");
        if (this.runningTask == -1) {
            aVar.mo181invoke();
        } else {
            this.toggleRecentsCallback = aVar;
            getSystemController().finishRunningTransition(HoneySystemController.RunningTransition.APP_CLOSE_BY_GESTURE);
        }
    }

    public final void setDontFinishByCommand(boolean z2) {
        this.dontFinishByCommand = z2;
    }

    public final void setTaskListUseCase(TaskListUseCase taskListUseCase) {
        gi.k.m(taskListUseCase, "<set-?>");
        this.taskListUseCase = taskListUseCase;
    }

    public final class HomeQuickSwitchSession {
        private boolean doLaunchTask;
        private Job homeQuickSwitchAnimationJob;
        private boolean isFollowingInputRunning;
        private boolean isRunning;

        public HomeQuickSwitchSession(boolean z2, boolean z3, boolean z9) {
            this.isRunning = z2;
            this.isFollowingInputRunning = z3;
            this.doLaunchTask = z9;
        }

        public final void finish() {
            if (this.homeQuickSwitchAnimationJob != null) {
                AnimationSession.this.recentsAnimationAction.startHomeQuickSwitchAnimation(0.0f, true);
                Job job = this.homeQuickSwitchAnimationJob;
                if (job != null) {
                    Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                }
            }
            this.isRunning = false;
            this.isFollowingInputRunning = false;
            this.doLaunchTask = false;
        }

        public final boolean getDoLaunchTask() {
            return this.doLaunchTask;
        }

        public final boolean getGoingToDestination() {
            return this.isRunning && this.doLaunchTask;
        }

        public final Job getHomeQuickSwitchAnimationJob() {
            return this.homeQuickSwitchAnimationJob;
        }

        public final boolean getNeedApplyExtraDisplacement() {
            return this.isRunning && !this.isFollowingInputRunning;
        }

        public final boolean isFollowingInputRunning() {
            return this.isFollowingInputRunning;
        }

        public final boolean isRunning() {
            return this.isRunning;
        }

        public final void setDoLaunchTask(boolean z2) {
            this.doLaunchTask = z2;
        }

        public final void setFollowingInputRunning(boolean z2) {
            this.isFollowingInputRunning = z2;
        }

        public final void setHomeQuickSwitchAnimationJob(Job job) {
            this.homeQuickSwitchAnimationJob = job;
        }

        public final void setRunning(boolean z2) {
            this.isRunning = z2;
        }

        public /* synthetic */ HomeQuickSwitchSession(AnimationSession animationSession, boolean z2, boolean z3, boolean z9, int i6, kotlin.jvm.internal.f fVar) {
            this((i6 & 1) != 0 ? false : z2, (i6 & 2) != 0 ? false : z3, (i6 & 4) != 0 ? false : z9);
        }
    }
}
