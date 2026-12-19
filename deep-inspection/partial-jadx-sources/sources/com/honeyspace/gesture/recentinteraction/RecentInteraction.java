package com.honeyspace.gesture.recentinteraction;

import android.content.Context;
import com.android.systemui.shared.recents.model.ThumbnailData;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.common.utils.UserUnlockSource;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySpaceManager;
import com.honeyspace.sdk.source.entity.FinishHomeToRecentAnimation;
import com.honeyspace.sdk.source.entity.GestureEvent;
import com.honeyspace.sdk.source.entity.GestureTaskListViewAppeared;
import com.honeyspace.sdk.source.entity.InitBeforeEnter;
import com.honeyspace.sdk.source.entity.InitEnterWithGesture;
import com.honeyspace.sdk.source.entity.RecentsAnimation;
import com.honeyspace.sdk.source.entity.RecentsAnimationCanceled;
import com.honeyspace.sdk.source.entity.RecentsAnimationFinished;
import com.honeyspace.sdk.source.entity.RequestTaskViewPositions;
import com.honeyspace.sdk.source.entity.ScreenshotTask;
import com.honeyspace.sdk.source.entity.TaskViewEvent;
import com.honeyspace.sdk.source.entity.TaskViewInfo;
import com.honeyspace.sdk.source.entity.ToggleHomeToRecents;
import com.honeyspace.transition.delegate.TopTasksDrawManager;
import com.honeyspace.ui.common.util.GroupTask;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.List;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import mm.n;
import um.a;
import um.c;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class RecentInteraction implements LogTag {
    private final Context context;
    private final CoroutineDispatcher dispatcher;
    private a recentsAnimationFinishCallback;
    private c recentsEnterAnimationCallback;
    private final CoroutineScope scope;
    private final String tag;
    private final UserUnlockSource userUnlockSource;

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentinteraction.RecentInteraction$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.recentinteraction.RecentInteraction$1", f = "RecentInteraction.kt", i = {}, l = {213}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        /* JADX INFO: renamed from: com.honeyspace.gesture.recentinteraction.RecentInteraction$1$1, reason: invalid class name and collision with other inner class name */
        @DebugMetadata(c = "com.honeyspace.gesture.recentinteraction.RecentInteraction$1$1", f = "RecentInteraction.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class C00281 extends SuspendLambda implements e {
            /* synthetic */ Object L$0;
            int label;
            final /* synthetic */ RecentInteraction this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C00281(RecentInteraction recentInteraction, Continuation<? super C00281> continuation) {
                super(2, continuation);
                this.this$0 = recentInteraction;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                C00281 c00281 = new C00281(this.this$0, continuation);
                c00281.L$0 = obj;
                return c00281;
            }

            @Override // um.e
            public final Object invoke(TaskViewEvent taskViewEvent, Continuation<? super n> continuation) {
                return ((C00281) create(taskViewEvent, continuation)).invokeSuspend(n.f17980a);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                TaskViewEvent taskViewEvent = (TaskViewEvent) this.L$0;
                if (taskViewEvent instanceof FinishHomeToRecentAnimation) {
                    this.this$0.requestFinishRecentsAnimation();
                } else if (taskViewEvent instanceof TaskViewInfo) {
                    LogTagBuildersKt.info(this.this$0, "Receive taskViewRects, Leash and TaskList will go to " + taskViewEvent);
                    c cVar = this.this$0.recentsEnterAnimationCallback;
                    if (cVar != null) {
                        cVar.invoke(taskViewEvent);
                    }
                }
                return n.f17980a;
            }
        }

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RecentInteraction.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Flow flowOnEach;
            Flow flowFlowOn;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                StateFlow<Boolean> userUnlocked = RecentInteraction.this.userUnlockSource.getUserUnlocked();
                RecentInteraction$1$invokeSuspend$$inlined$awaitUserUnlocked$1 recentInteraction$1$invokeSuspend$$inlined$awaitUserUnlocked$1 = new RecentInteraction$1$invokeSuspend$$inlined$awaitUserUnlocked$1(null);
                this.label = 1;
                if (FlowKt.first(userUnlocked, recentInteraction$1$invokeSuspend$$inlined$awaitUserUnlocked$1, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            MutableSharedFlow taskPositionEvent = RecentInteraction.this.getTaskPositionEvent();
            if (taskPositionEvent != null && (flowOnEach = FlowKt.onEach(taskPositionEvent, new C00281(RecentInteraction.this, null))) != null && (flowFlowOn = FlowKt.flowOn(flowOnEach, RecentInteraction.this.dispatcher)) != null) {
                FlowKt.launchIn(flowFlowOn, RecentInteraction.this.scope);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentinteraction.RecentInteraction$gestureTaskListViewAppeared$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.recentinteraction.RecentInteraction$gestureTaskListViewAppeared$1", f = "RecentInteraction.kt", i = {}, l = {188}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01721 extends SuspendLambda implements e {
        final /* synthetic */ boolean $homeIsOnTop;
        final /* synthetic */ boolean $isAppear;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01721(boolean z2, boolean z3, Continuation<? super C01721> continuation) {
            super(2, continuation);
            this.$isAppear = z2;
            this.$homeIsOnTop = z3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RecentInteraction.this.new C01721(this.$isAppear, this.$homeIsOnTop, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow mutableSharedFlowGestureMoveEvent = RecentInteraction.this.gestureMoveEvent();
                if (mutableSharedFlowGestureMoveEvent != null) {
                    GestureTaskListViewAppeared gestureTaskListViewAppeared = new GestureTaskListViewAppeared(this.$isAppear, this.$homeIsOnTop);
                    this.label = 1;
                    if (mutableSharedFlowGestureMoveEvent.emit(gestureTaskListViewAppeared, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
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
            return ((C01721) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentinteraction.RecentInteraction$onCancelRecentAnimation$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.recentinteraction.RecentInteraction$onCancelRecentAnimation$1", f = "RecentInteraction.kt", i = {}, l = {110}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01731 extends SuspendLambda implements e {
        int label;

        public C01731(Continuation<? super C01731> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RecentInteraction.this.new C01731(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow mutableSharedFlowGestureMoveEvent = RecentInteraction.this.gestureMoveEvent();
                if (mutableSharedFlowGestureMoveEvent != null) {
                    RecentsAnimationCanceled recentsAnimationCanceled = RecentsAnimationCanceled.INSTANCE;
                    this.label = 1;
                    if (mutableSharedFlowGestureMoveEvent.emit(recentsAnimationCanceled, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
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
            return ((C01731) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentinteraction.RecentInteraction$onFinishRecentAnimation$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.recentinteraction.RecentInteraction$onFinishRecentAnimation$1", f = "RecentInteraction.kt", i = {}, l = {117}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01741 extends SuspendLambda implements e {
        int label;

        public C01741(Continuation<? super C01741> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RecentInteraction.this.new C01741(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow mutableSharedFlowGestureMoveEvent = RecentInteraction.this.gestureMoveEvent();
                if (mutableSharedFlowGestureMoveEvent != null) {
                    RecentsAnimationFinished recentsAnimationFinished = RecentsAnimationFinished.INSTANCE;
                    this.label = 1;
                    if (mutableSharedFlowGestureMoveEvent.emit(recentsAnimationFinished, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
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
            return ((C01741) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentinteraction.RecentInteraction$prepareToggleHomeToRecents$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.recentinteraction.RecentInteraction$prepareToggleHomeToRecents$1", f = "RecentInteraction.kt", i = {}, l = {131}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01751 extends SuspendLambda implements e {
        int label;

        public C01751(Continuation<? super C01751> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RecentInteraction.this.new C01751(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow mutableSharedFlowGestureMoveEvent = RecentInteraction.this.gestureMoveEvent();
                if (mutableSharedFlowGestureMoveEvent != null) {
                    ToggleHomeToRecents toggleHomeToRecents = ToggleHomeToRecents.INSTANCE;
                    this.label = 1;
                    if (mutableSharedFlowGestureMoveEvent.emit(toggleHomeToRecents, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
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
            return ((C01751) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentinteraction.RecentInteraction$requestFinishRecentsAnimation$1, reason: invalid class name and case insensitive filesystem */
    public static final class C01761 extends k implements a {
        public C01761() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m76invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m76invoke() {
            RecentInteraction.this.setRunningTaskInfo(-1);
            a aVar = RecentInteraction.this.recentsAnimationFinishCallback;
            if (aVar != null) {
                aVar.mo181invoke();
            }
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentinteraction.RecentInteraction$screenShotTask$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.recentinteraction.RecentInteraction$screenShotTask$1", f = "RecentInteraction.kt", i = {}, l = {156}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01771 extends SuspendLambda implements e {
        final /* synthetic */ List<Integer> $resultTaskIdList;
        final /* synthetic */ List<ThumbnailData> $resultThumbnailDataList;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01771(List<ThumbnailData> list, List<Integer> list2, Continuation<? super C01771> continuation) {
            super(2, continuation);
            this.$resultThumbnailDataList = list;
            this.$resultTaskIdList = list2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RecentInteraction.this.new C01771(this.$resultThumbnailDataList, this.$resultTaskIdList, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow mutableSharedFlowGestureMoveEvent = RecentInteraction.this.gestureMoveEvent();
                if (mutableSharedFlowGestureMoveEvent != null) {
                    ScreenshotTask screenshotTask = new ScreenshotTask(this.$resultThumbnailDataList, this.$resultTaskIdList, false, 4, null);
                    this.label = 1;
                    if (mutableSharedFlowGestureMoveEvent.emit(screenshotTask, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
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
            return ((C01771) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentinteraction.RecentInteraction$sendPreloadThumbnailData$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.recentinteraction.RecentInteraction$sendPreloadThumbnailData$1", f = "RecentInteraction.kt", i = {}, l = {81}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01781 extends SuspendLambda implements e {
        final /* synthetic */ ScreenshotTask $preloadThumbnailData;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01781(ScreenshotTask screenshotTask, Continuation<? super C01781> continuation) {
            super(2, continuation);
            this.$preloadThumbnailData = screenshotTask;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RecentInteraction.this.new C01781(this.$preloadThumbnailData, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow mutableSharedFlowGestureMoveEvent = RecentInteraction.this.gestureMoveEvent();
                if (mutableSharedFlowGestureMoveEvent != null) {
                    ScreenshotTask screenshotTask = this.$preloadThumbnailData;
                    this.label = 1;
                    if (mutableSharedFlowGestureMoveEvent.emit(screenshotTask, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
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
            return ((C01781) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentinteraction.RecentInteraction$sendRecentsAnimationEvent$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.recentinteraction.RecentInteraction$sendRecentsAnimationEvent$1", f = "RecentInteraction.kt", i = {}, l = {103}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01791 extends SuspendLambda implements e {
        final /* synthetic */ boolean $isStarted;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01791(boolean z2, Continuation<? super C01791> continuation) {
            super(2, continuation);
            this.$isStarted = z2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RecentInteraction.this.new C01791(this.$isStarted, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow mutableSharedFlowGestureMoveEvent = RecentInteraction.this.gestureMoveEvent();
                if (mutableSharedFlowGestureMoveEvent != null) {
                    RecentsAnimation recentsAnimation = new RecentsAnimation(this.$isStarted);
                    this.label = 1;
                    if (mutableSharedFlowGestureMoveEvent.emit(recentsAnimation, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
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
            return ((C01791) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentinteraction.RecentInteraction$sendRequestTaskViewPositionEvent$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.recentinteraction.RecentInteraction$sendRequestTaskViewPositionEvent$1", f = "RecentInteraction.kt", i = {}, l = {96}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01801 extends SuspendLambda implements e {
        final /* synthetic */ boolean $isToggle;
        final /* synthetic */ int $targetTaskAdapterPosition;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01801(boolean z2, int i6, Continuation<? super C01801> continuation) {
            super(2, continuation);
            this.$isToggle = z2;
            this.$targetTaskAdapterPosition = i6;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RecentInteraction.this.new C01801(this.$isToggle, this.$targetTaskAdapterPosition, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow mutableSharedFlowGestureMoveEvent = RecentInteraction.this.gestureMoveEvent();
                if (mutableSharedFlowGestureMoveEvent != null) {
                    RequestTaskViewPositions requestTaskViewPositions = new RequestTaskViewPositions(this.$isToggle, this.$targetTaskAdapterPosition);
                    this.label = 1;
                    if (mutableSharedFlowGestureMoveEvent.emit(requestTaskViewPositions, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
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
            return ((C01801) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentinteraction.RecentInteraction$setRunningTaskInfo$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.recentinteraction.RecentInteraction$setRunningTaskInfo$1", f = "RecentInteraction.kt", i = {}, l = {196}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01811 extends SuspendLambda implements e {
        final /* synthetic */ int $runningTaskId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01811(int i6, Continuation<? super C01811> continuation) {
            super(2, continuation);
            this.$runningTaskId = i6;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RecentInteraction.this.new C01811(this.$runningTaskId, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableStateFlow runningTaskIdState = RecentInteraction.this.getRunningTaskIdState();
                if (runningTaskIdState != null) {
                    Integer numBoxInt = Boxing.boxInt(this.$runningTaskId);
                    this.label = 1;
                    if (runningTaskIdState.emit(numBoxInt, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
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
            return ((C01811) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentinteraction.RecentInteraction$updateTaskList$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.recentinteraction.RecentInteraction$updateTaskList$2", f = "RecentInteraction.kt", i = {}, l = {170}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        final /* synthetic */ boolean $enterFromHomeQuickSwitch;
        final /* synthetic */ boolean $homeIsOnTop;
        final /* synthetic */ List<GroupTask> $taskList;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(boolean z2, boolean z3, List<GroupTask> list, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$homeIsOnTop = z2;
            this.$enterFromHomeQuickSwitch = z3;
            this.$taskList = list;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RecentInteraction.this.new AnonymousClass2(this.$homeIsOnTop, this.$enterFromHomeQuickSwitch, this.$taskList, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                LogTagBuildersKt.info(RecentInteraction.this, "InitBeforeEnter: homeIsOnTop=" + this.$homeIsOnTop + ", homeQuickswitch=" + this.$enterFromHomeQuickSwitch);
                MutableSharedFlow mutableSharedFlowGestureMoveEvent = RecentInteraction.this.gestureMoveEvent();
                if (mutableSharedFlowGestureMoveEvent == null) {
                    return null;
                }
                InitBeforeEnter initBeforeEnter = new InitBeforeEnter(false, this.$taskList, this.$homeIsOnTop, this.$enterFromHomeQuickSwitch, false, false, 32, null);
                this.label = 1;
                if (mutableSharedFlowGestureMoveEvent.emit(initBeforeEnter, this) == coroutine_suspended) {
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
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public RecentInteraction(@ApplicationContext Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, UserUnlockSource userUnlockSource) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(coroutineDispatcher, "dispatcher");
        gi.k.m(userUnlockSource, "userUnlockSource");
        this.context = context;
        this.scope = coroutineScope;
        this.dispatcher = coroutineDispatcher;
        this.userUnlockSource = userUnlockSource;
        this.tag = "RecentInteraction";
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass1(null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final MutableSharedFlow<GestureEvent> gestureMoveEvent() {
        return HoneySharedDataKt.getEvent(getHoneySpaceManager().getHoneySharedData(), "GestureMoveEvent");
    }

    private final HoneySpaceManager getHoneySpaceManager() {
        return HoneySpaceUtility.DefaultImpls.getHoneySpaceManager$default(((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.context), SingletonEntryPoint.class)).getHoneySpaceUtility(), 0, 1, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final MutableStateFlow<Integer> getRunningTaskIdState() {
        return HoneySharedDataKt.getState(getHoneySpaceManager().getHoneySharedData(), "RunningTaskId");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final MutableSharedFlow<TaskViewEvent> getTaskPositionEvent() {
        return HoneySharedDataKt.getEvent(getHoneySpaceManager().getHoneySharedData(), "TaskPositionEvent");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void requestFinishRecentsAnimation() {
        TopTasksDrawManager.Companion.runOnceOnEnd(new C01761());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void setRunningTaskInfo(int i6) {
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.dispatcher, null, new C01811(i6, null), 2, null);
    }

    public static /* synthetic */ Object updateTaskList$default(RecentInteraction recentInteraction, List list, boolean z2, boolean z3, Continuation continuation, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            z3 = false;
        }
        return recentInteraction.updateTaskList(list, z2, z3, continuation);
    }

    public final void gestureTaskListViewAppeared(boolean z2, boolean z3) {
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(this.dispatcher), null, null, new C01721(z2, z3, null), 3, null);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void onCancelRecentAnimation() {
        LogTagBuildersKt.info(this, "cancelRecentAnimation. Recents should handle cancel event.");
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.dispatcher, null, new C01731(null), 2, null);
    }

    public final void onFinishRecentAnimation() {
        LogTagBuildersKt.info(this, "onFinishRecentAnimation.");
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.dispatcher, null, new C01741(null), 2, null);
    }

    public final void prepareToggleHomeToRecents() {
        LogTagBuildersKt.info(this, "prepareToggleHomeToRecents");
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.dispatcher, null, new C01751(null), 2, null);
    }

    public final void screenShotTask(List<? extends ThumbnailData> list, List<Integer> list2) {
        gi.k.m(list, "thumbnailDataList");
        gi.k.m(list2, "taskIds");
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        int size = list2.size();
        for (int i6 = 0; i6 < size; i6++) {
            ThumbnailData thumbnailData = list.get(i6);
            if (thumbnailData == null) {
                LogTagBuildersKt.warn(this, "thumbnailData is null. taskId : " + list2.get(i6));
            } else {
                arrayList.add(thumbnailData);
                arrayList2.add(list2.get(i6));
            }
        }
        if (!arrayList2.isEmpty()) {
            BuildersKt__Builders_commonKt.launch$default(this.scope, this.dispatcher, null, new C01771(arrayList, arrayList2, null), 2, null);
            return;
        }
        LogTagBuildersKt.warn(this, "resultTaskIdList is empty. Can't apply screenshot. : " + list.size() + ", " + arrayList.size());
        requestFinishRecentsAnimation();
    }

    public final Object sendEnterWithGestureToRecents(Continuation<? super n> continuation) {
        Object objEmit;
        MutableSharedFlow<GestureEvent> mutableSharedFlowGestureMoveEvent = gestureMoveEvent();
        return (mutableSharedFlowGestureMoveEvent == null || (objEmit = mutableSharedFlowGestureMoveEvent.emit(InitEnterWithGesture.INSTANCE, continuation)) != IntrinsicsKt.getCOROUTINE_SUSPENDED()) ? n.f17980a : objEmit;
    }

    public final void sendPreloadThumbnailData(ScreenshotTask screenshotTask) {
        gi.k.m(screenshotTask, "preloadThumbnailData");
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(this.dispatcher), null, null, new C01781(screenshotTask, null), 3, null);
    }

    public final void sendRecentsAnimationEvent(boolean z2) {
        LogTagBuildersKt.info(this, "sendRecentsAnimationEvent. isStarted: " + z2);
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.dispatcher, null, new C01791(z2, null), 2, null);
    }

    public final void sendRequestTaskViewPositionEvent(boolean z2, int i6) {
        LogTagBuildersKt.info(this, "sendRequestTaskViewPositionEvent. " + z2 + ", " + i6);
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.dispatcher, null, new C01801(z2, i6, null), 2, null);
    }

    public final void setRecentAnimCallback(c cVar, a aVar) {
        gi.k.m(cVar, "recentsStartEnterAnimCallback");
        gi.k.m(aVar, "recentsAnimFinishCallback");
        this.recentsEnterAnimationCallback = cVar;
        this.recentsAnimationFinishCallback = aVar;
    }

    public final Object updateTaskList(List<GroupTask> list, boolean z2, boolean z3, Continuation<? super n> continuation) {
        return BuildersKt.withContext(this.dispatcher, new AnonymousClass2(z2, z3, list, null), continuation);
    }
}
