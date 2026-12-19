package com.honeyspace.gesture.datasource;

import android.app.ActivityManager;
import androidx.fragment.app.y;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.android.systemui.shared.system.TaskStackChangeListeners;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.ExecutorCoroutineDispatcher;
import kotlinx.coroutines.ExecutorsKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.d;
import mm.n;
import nm.j;
import nm.o;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class TopTaskSource implements LogTag {
    public static final Companion Companion = new Companion(null);
    public static final int MAX_CACHED_TASK_SIZE = 10;
    private final MutableStateFlow<Integer> _pinnedTaskId;
    private final MutableStateFlow<List<ActivityManager.RunningTaskInfo>> _runningTaskInfos;
    private final MutableStateFlow<List<ActivityManager.RunningTaskInfo>> _runningTaskInfosVisible;
    private final d am$delegate;
    private final ExecutorCoroutineDispatcher dispatcher;
    private final LauncherStateSource launcherStateSource;
    private final StateFlow<Integer> pinnedTaskId;
    private final RecentsStateSource recentsState;
    private final StateFlow<List<ActivityManager.RunningTaskInfo>> runningTaskInfos;
    private final StateFlow<List<ActivityManager.RunningTaskInfo>> runningTaskInfosVisible;
    private final CoroutineScope scope;
    private final String tag;

    /* JADX INFO: renamed from: com.honeyspace.gesture.datasource.TopTaskSource$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.datasource.TopTaskSource$1", f = "TopTaskSource.kt", i = {0}, l = {126}, m = "invokeSuspend", n = {"listener"}, s = {"L$0"})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        private /* synthetic */ Object L$0;
        int label;

        /* JADX INFO: renamed from: com.honeyspace.gesture.datasource.TopTaskSource$1$2, reason: invalid class name */
        @DebugMetadata(c = "com.honeyspace.gesture.datasource.TopTaskSource$1$2", f = "TopTaskSource.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class AnonymousClass2 extends SuspendLambda implements e {
            int label;
            final /* synthetic */ TopTaskSource this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass2(TopTaskSource topTaskSource, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = topTaskSource;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.this$0, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                TopTaskSource topTaskSource = this.this$0;
                topTaskSource.updateRunningTasks(topTaskSource.loadTopTasks(false));
                return n.f17980a;
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass1 anonymousClass1 = TopTaskSource.this.new AnonymousClass1(continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            Object value;
            TopTaskSource$1$listener$1 topTaskSource$1$listener$1;
            Throwable th2;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
                MutableStateFlow mutableStateFlow = TopTaskSource.this._runningTaskInfosVisible;
                TopTaskSource topTaskSource = TopTaskSource.this;
                do {
                    value = mutableStateFlow.getValue();
                } while (!mutableStateFlow.compareAndSet(value, topTaskSource.loadTopTasks(true)));
                TopTaskSource$1$listener$1 topTaskSource$1$listener$2 = new TopTaskSource$1$listener$1(TopTaskSource.this);
                LogTagBuildersKt.info(TopTaskSource.this, "registerTaskStackListener");
                try {
                    TaskStackChangeListeners.getInstance().registerTaskStackListener(topTaskSource$1$listener$2);
                    BuildersKt__Builders_commonKt.launch$default(coroutineScope, Dispatchers.getMain(), null, new AnonymousClass2(TopTaskSource.this, null), 2, null);
                    this.L$0 = topTaskSource$1$listener$2;
                    this.label = 1;
                    if (DelayKt.awaitCancellation(this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    topTaskSource$1$listener$1 = topTaskSource$1$listener$2;
                } catch (Throwable th3) {
                    topTaskSource$1$listener$1 = topTaskSource$1$listener$2;
                    th2 = th3;
                    LogTagBuildersKt.info(TopTaskSource.this, "unregisterTaskStackListener");
                    TaskStackChangeListeners.getInstance().unregisterTaskStackListener(topTaskSource$1$listener$1);
                    throw th2;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                topTaskSource$1$listener$1 = (TopTaskSource$1$listener$1) this.L$0;
                try {
                    uh.a.l0(obj);
                } catch (Throwable th4) {
                    th2 = th4;
                    LogTagBuildersKt.info(TopTaskSource.this, "unregisterTaskStackListener");
                    TaskStackChangeListeners.getInstance().unregisterTaskStackListener(topTaskSource$1$listener$1);
                    throw th2;
                }
            }
            throw new y();
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.datasource.TopTaskSource$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.datasource.TopTaskSource$2", f = "TopTaskSource.kt", i = {}, l = {134}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        int label;

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TopTaskSource.this.new AnonymousClass2(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                final StateFlow<Boolean> showing = TopTaskSource.this.recentsState.getShowing();
                Flow<Boolean> flow = new Flow<Boolean>() { // from class: com.honeyspace.gesture.datasource.TopTaskSource$2$invokeSuspend$$inlined$filterNot$1

                    /* JADX INFO: renamed from: com.honeyspace.gesture.datasource.TopTaskSource$2$invokeSuspend$$inlined$filterNot$1$2, reason: invalid class name */
                    public static final class AnonymousClass2<T> implements FlowCollector {
                        final /* synthetic */ FlowCollector $this_unsafeFlow;

                        /* JADX INFO: renamed from: com.honeyspace.gesture.datasource.TopTaskSource$2$invokeSuspend$$inlined$filterNot$1$2$1, reason: invalid class name */
                        @DebugMetadata(c = "com.honeyspace.gesture.datasource.TopTaskSource$2$invokeSuspend$$inlined$filterNot$1$2", f = "TopTaskSource.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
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
                                if (!((Boolean) obj).booleanValue()) {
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
                        Object objCollect = showing.collect(new AnonymousClass2(flowCollector), continuation);
                        return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : n.f17980a;
                    }
                };
                final TopTaskSource topTaskSource = TopTaskSource.this;
                FlowCollector<? super Boolean> flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.datasource.TopTaskSource.2.2
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit(((Boolean) obj2).booleanValue(), (Continuation<? super n>) continuation);
                    }

                    public final Object emit(boolean z2, Continuation<? super n> continuation) {
                        LogTagBuildersKt.info(topTaskSource, "update by recents showing");
                        TopTaskSource topTaskSource2 = topTaskSource;
                        topTaskSource2.updateRunningTasks(TopTaskSourceKt.moveToFirst((List<? extends ActivityManager.RunningTaskInfo>) topTaskSource2._runningTaskInfos.getValue(), (List<? extends ActivityManager.RunningTaskInfo>) topTaskSource.loadTopTasks(false)));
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
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.datasource.TopTaskSource$3, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.datasource.TopTaskSource$3", f = "TopTaskSource.kt", i = {}, l = {141}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass3 extends SuspendLambda implements e {
        int label;

        public AnonymousClass3(Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TopTaskSource.this.new AnonymousClass3(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                final StateFlow<Boolean> showing = TopTaskSource.this.launcherStateSource.getShowing();
                Flow<Boolean> flow = new Flow<Boolean>() { // from class: com.honeyspace.gesture.datasource.TopTaskSource$3$invokeSuspend$$inlined$filter$1

                    /* JADX INFO: renamed from: com.honeyspace.gesture.datasource.TopTaskSource$3$invokeSuspend$$inlined$filter$1$2, reason: invalid class name */
                    public static final class AnonymousClass2<T> implements FlowCollector {
                        final /* synthetic */ FlowCollector $this_unsafeFlow;

                        /* JADX INFO: renamed from: com.honeyspace.gesture.datasource.TopTaskSource$3$invokeSuspend$$inlined$filter$1$2$1, reason: invalid class name */
                        @DebugMetadata(c = "com.honeyspace.gesture.datasource.TopTaskSource$3$invokeSuspend$$inlined$filter$1$2", f = "TopTaskSource.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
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
                        Object objCollect = showing.collect(new AnonymousClass2(flowCollector), continuation);
                        return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : n.f17980a;
                    }
                };
                final TopTaskSource topTaskSource = TopTaskSource.this;
                FlowCollector<? super Boolean> flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.datasource.TopTaskSource.3.2
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit(((Boolean) obj2).booleanValue(), (Continuation<? super n>) continuation);
                    }

                    public final Object emit(boolean z2, Continuation<? super n> continuation) {
                        LogTagBuildersKt.info(topTaskSource, "update by launcher showing");
                        TopTaskSource topTaskSource2 = topTaskSource;
                        topTaskSource2.updateRunningTasks(TopTaskSourceKt.moveToFirst((List<? extends ActivityManager.RunningTaskInfo>) topTaskSource2._runningTaskInfos.getValue(), (List<? extends ActivityManager.RunningTaskInfo>) topTaskSource.loadTopTasks(false)));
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
            return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    @Inject
    public TopTaskSource(CoroutineScope coroutineScope, RecentsStateSource recentsStateSource, LauncherStateSource launcherStateSource) {
        k.m(coroutineScope, "scope");
        k.m(recentsStateSource, "recentsState");
        k.m(launcherStateSource, "launcherStateSource");
        this.scope = coroutineScope;
        this.recentsState = recentsStateSource;
        this.launcherStateSource = launcherStateSource;
        this.tag = "TopTaskSource";
        this.am$delegate = k.G(TopTaskSource$am$2.INSTANCE);
        ExecutorService executorServiceNewSingleThreadExecutor = Executors.newSingleThreadExecutor();
        k.l(executorServiceNewSingleThreadExecutor, "newSingleThreadExecutor()");
        ExecutorCoroutineDispatcher executorCoroutineDispatcherFrom = ExecutorsKt.from(executorServiceNewSingleThreadExecutor);
        this.dispatcher = executorCoroutineDispatcherFrom;
        o oVar = o.f18313e;
        MutableStateFlow<List<ActivityManager.RunningTaskInfo>> MutableStateFlow = StateFlowKt.MutableStateFlow(oVar);
        this._runningTaskInfosVisible = MutableStateFlow;
        this.runningTaskInfosVisible = FlowKt.asStateFlow(MutableStateFlow);
        MutableStateFlow<List<ActivityManager.RunningTaskInfo>> MutableStateFlow2 = StateFlowKt.MutableStateFlow(oVar);
        this._runningTaskInfos = MutableStateFlow2;
        this.runningTaskInfos = FlowKt.asStateFlow(MutableStateFlow2);
        MutableStateFlow<Integer> MutableStateFlow3 = StateFlowKt.MutableStateFlow(-1);
        this._pinnedTaskId = MutableStateFlow3;
        this.pinnedTaskId = FlowKt.asStateFlow(MutableStateFlow3);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, executorCoroutineDispatcherFrom, null, new AnonymousClass1(null), 2, null);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, executorCoroutineDispatcherFrom, null, new AnonymousClass2(null), 2, null);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, executorCoroutineDispatcherFrom, null, new AnonymousClass3(null), 2, null);
    }

    private final ActivityManagerWrapper getAm() {
        Object value = this.am$delegate.getValue();
        k.l(value, "<get-am>(...)");
        return (ActivityManagerWrapper) value;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<ActivityManager.RunningTaskInfo> loadTopTasks(boolean z2) {
        ActivityManager.RunningTaskInfo[] runningTasks = getAm().getRunningTasks(z2);
        return runningTasks != null ? j.m1(runningTasks) : o.f18313e;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateRunningTasks(List<? extends ActivityManager.RunningTaskInfo> list) {
        MutableStateFlow<List<ActivityManager.RunningTaskInfo>> mutableStateFlow = this._runningTaskInfos;
        while (!mutableStateFlow.compareAndSet(mutableStateFlow.getValue(), TopTaskSourceKt.takeMax(list, 10))) {
        }
    }

    public final StateFlow<Integer> getPinnedTaskId() {
        return this.pinnedTaskId;
    }

    public final StateFlow<List<ActivityManager.RunningTaskInfo>> getRunningTaskInfos() {
        return this.runningTaskInfos;
    }

    public final StateFlow<List<ActivityManager.RunningTaskInfo>> getRunningTaskInfosVisible() {
        return this.runningTaskInfosVisible;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }
}
