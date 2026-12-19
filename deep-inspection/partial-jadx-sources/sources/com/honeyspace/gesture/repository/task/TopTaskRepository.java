package com.honeyspace.gesture.repository.task;

import android.app.ActivityManager;
import androidx.fragment.app.y;
import com.android.systemui.shared.launcher.TaskInfoCompat;
import com.honeyspace.gesture.datasource.TopTaskSource;
import gi.k;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.ExecutorCoroutineDispatcher;
import kotlinx.coroutines.ExecutorsKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.n;
import nm.o;
import uh.a;
import um.e;
import um.f;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class TopTaskRepository {
    private final MutableStateFlow<List<ActivityManager.RunningTaskInfo>> _topTasks;
    private final ExecutorCoroutineDispatcher dispatcher;
    private boolean hasFreeForm;
    private final CoroutineScope scope;
    private final TopTaskSource topTaskSource;
    private final StateFlow<List<ActivityManager.RunningTaskInfo>> topTasks;

    /* JADX INFO: renamed from: com.honeyspace.gesture.repository.task.TopTaskRepository$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.repository.task.TopTaskRepository$1", f = "TopTaskRepository.kt", i = {}, l = {39}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        /* JADX INFO: renamed from: com.honeyspace.gesture.repository.task.TopTaskRepository$1$1, reason: invalid class name and collision with other inner class name */
        @DebugMetadata(c = "com.honeyspace.gesture.repository.task.TopTaskRepository$1$1", f = "TopTaskRepository.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class C00361 extends SuspendLambda implements f {
            /* synthetic */ int I$0;
            /* synthetic */ Object L$0;
            int label;

            public C00361(Continuation<? super C00361> continuation) {
                super(3, continuation);
            }

            @Override // um.f
            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                return invoke((List<? extends ActivityManager.RunningTaskInfo>) obj, ((Number) obj2).intValue(), (Continuation<? super List<? extends ActivityManager.RunningTaskInfo>>) obj3);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
                List list = (List) this.L$0;
                int i6 = this.I$0;
                ArrayList arrayList = new ArrayList();
                for (Object obj2 : list) {
                    ActivityManager.RunningTaskInfo runningTaskInfo = (ActivityManager.RunningTaskInfo) obj2;
                    if ((runningTaskInfo.taskId == i6 || runningTaskInfo.semIsFreeform() || TaskInfoCompat.isBubbleWindow(runningTaskInfo)) ? false : true) {
                        arrayList.add(obj2);
                    }
                }
                return arrayList;
            }

            public final Object invoke(List<? extends ActivityManager.RunningTaskInfo> list, int i6, Continuation<? super List<? extends ActivityManager.RunningTaskInfo>> continuation) {
                C00361 c00361 = new C00361(continuation);
                c00361.L$0 = list;
                c00361.I$0 = i6;
                return c00361.invokeSuspend(n.f17980a);
            }
        }

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TopTaskRepository.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                Flow flowFlowCombine = FlowKt.flowCombine(TopTaskRepository.this.topTaskSource.getRunningTaskInfos(), TopTaskRepository.this.topTaskSource.getPinnedTaskId(), new C00361(null));
                final TopTaskRepository topTaskRepository = TopTaskRepository.this;
                FlowCollector flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.repository.task.TopTaskRepository.1.2
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit((List<? extends ActivityManager.RunningTaskInfo>) obj2, (Continuation<? super n>) continuation);
                    }

                    public final Object emit(List<? extends ActivityManager.RunningTaskInfo> list, Continuation<? super n> continuation) {
                        Object objEmit;
                        return (k.d(topTaskRepository._topTasks.getValue(), list) || (objEmit = topTaskRepository._topTasks.emit(list, continuation)) != IntrinsicsKt.getCOROUTINE_SUSPENDED()) ? n.f17980a : objEmit;
                    }
                };
                this.label = 1;
                if (flowFlowCombine.collect(flowCollector, this) == coroutine_suspended) {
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
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.repository.task.TopTaskRepository$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.repository.task.TopTaskRepository$2", f = "TopTaskRepository.kt", i = {}, l = {47}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        int label;

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TopTaskRepository.this.new AnonymousClass2(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                StateFlow<List<ActivityManager.RunningTaskInfo>> runningTaskInfos = TopTaskRepository.this.topTaskSource.getRunningTaskInfos();
                final TopTaskRepository topTaskRepository = TopTaskRepository.this;
                FlowCollector<? super List<ActivityManager.RunningTaskInfo>> flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.repository.task.TopTaskRepository.2.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit((List<? extends ActivityManager.RunningTaskInfo>) obj2, (Continuation<? super n>) continuation);
                    }

                    public final Object emit(List<? extends ActivityManager.RunningTaskInfo> list, Continuation<? super n> continuation) {
                        TopTaskRepository topTaskRepository2 = topTaskRepository;
                        boolean z2 = false;
                        if (!(list instanceof Collection) || !list.isEmpty()) {
                            Iterator<T> it = list.iterator();
                            while (it.hasNext()) {
                                if (((ActivityManager.RunningTaskInfo) it.next()).semIsFreeform()) {
                                    z2 = true;
                                    break;
                                }
                            }
                        }
                        topTaskRepository2.setHasFreeForm(z2);
                        return n.f17980a;
                    }
                };
                this.label = 1;
                if (runningTaskInfos.collect(flowCollector, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            throw new y();
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public TopTaskRepository(CoroutineScope coroutineScope, TopTaskSource topTaskSource) {
        k.m(coroutineScope, "scope");
        k.m(topTaskSource, "topTaskSource");
        this.scope = coroutineScope;
        this.topTaskSource = topTaskSource;
        ExecutorService executorServiceNewSingleThreadExecutor = Executors.newSingleThreadExecutor();
        k.l(executorServiceNewSingleThreadExecutor, "newSingleThreadExecutor()");
        ExecutorCoroutineDispatcher executorCoroutineDispatcherFrom = ExecutorsKt.from(executorServiceNewSingleThreadExecutor);
        this.dispatcher = executorCoroutineDispatcherFrom;
        MutableStateFlow<List<ActivityManager.RunningTaskInfo>> MutableStateFlow = StateFlowKt.MutableStateFlow(o.f18313e);
        this._topTasks = MutableStateFlow;
        this.topTasks = FlowKt.asStateFlow(MutableStateFlow);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, executorCoroutineDispatcherFrom, null, new AnonymousClass1(null), 2, null);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, executorCoroutineDispatcherFrom, null, new AnonymousClass2(null), 2, null);
    }

    public final boolean getHasFreeForm() {
        return this.hasFreeForm;
    }

    public final Flow<List<ActivityManager.RunningTaskInfo>> getTopTaskOnlyVisible() {
        return this.topTaskSource.getRunningTaskInfos();
    }

    public final StateFlow<List<ActivityManager.RunningTaskInfo>> getTopTasks() {
        return this.topTasks;
    }

    public final void setHasFreeForm(boolean z2) {
        this.hasFreeForm = z2;
    }
}
