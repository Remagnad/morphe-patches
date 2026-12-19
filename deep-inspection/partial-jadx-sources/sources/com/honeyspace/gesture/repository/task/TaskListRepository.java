package com.honeyspace.gesture.repository.task;

import android.content.Context;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.RecentTaskDataSource;
import com.honeyspace.ui.common.util.GroupTask;
import dagger.hilt.android.qualifiers.ApplicationContext;
import en.d;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class TaskListRepository implements LogTag {
    private final Context context;
    private final CoroutineDispatcher immediateDispatcher;
    private final RecentTaskDataSource recentTaskDataSource;
    private final String tag;

    /* JADX INFO: renamed from: com.honeyspace.gesture.repository.task.TaskListRepository$fetchTaskList$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.repository.task.TaskListRepository", f = "TaskListRepository.kt", i = {0, 0, 0}, l = {45}, m = "fetchTaskList", n = {"this", "convertedTaskLst", "mark$iv$iv"}, s = {"L$0", "L$1", "J$0"})
    public static final class AnonymousClass1 extends ContinuationImpl {
        long J$0;
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return TaskListRepository.this.fetchTaskList(this);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.repository.task.TaskListRepository$getTaskListData$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.repository.task.TaskListRepository$getTaskListData$1", f = "TaskListRepository.kt", i = {}, l = {27, 27}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01931 extends SuspendLambda implements e {
        private /* synthetic */ Object L$0;
        int label;

        public C01931(Continuation<? super C01931> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            C01931 c01931 = TaskListRepository.this.new C01931(continuation);
            c01931.L$0 = obj;
            return c01931;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            FlowCollector flowCollector;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 != 0) {
                if (i6 == 1) {
                    flowCollector = (FlowCollector) this.L$0;
                    a.l0(obj);
                } else {
                    if (i6 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    a.l0(obj);
                }
                return n.f17980a;
            }
            a.l0(obj);
            flowCollector = (FlowCollector) this.L$0;
            TaskListRepository taskListRepository = TaskListRepository.this;
            this.L$0 = flowCollector;
            this.label = 1;
            obj = taskListRepository.fetchTaskList(this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            this.L$0 = null;
            this.label = 2;
            if (flowCollector.emit(obj, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(FlowCollector<? super List<GroupTask>> flowCollector, Continuation<? super n> continuation) {
            return ((C01931) create(flowCollector, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.repository.task.TaskListRepository$getTaskListData$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.repository.task.TaskListRepository$getTaskListData$2", f = "TaskListRepository.kt", i = {}, l = {34, 33}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        final /* synthetic */ int $filterTaskSize;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(int i6, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$filterTaskSize = i6;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = TaskListRepository.this.new AnonymousClass2(this.$filterTaskSize, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            FlowCollector flowCollector;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 != 0) {
                if (i6 == 1) {
                    flowCollector = (FlowCollector) this.L$0;
                    a.l0(obj);
                } else {
                    if (i6 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    a.l0(obj);
                }
                return n.f17980a;
            }
            a.l0(obj);
            flowCollector = (FlowCollector) this.L$0;
            TaskListRepository taskListRepository = TaskListRepository.this;
            this.L$0 = flowCollector;
            this.label = 1;
            obj = taskListRepository.fetchTaskList(this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            int i10 = this.$filterTaskSize;
            ArrayList arrayList = new ArrayList();
            for (Object obj2 : (Iterable) obj) {
                if (((GroupTask) obj2).getTasks().size() <= i10) {
                    arrayList.add(obj2);
                }
            }
            this.L$0 = null;
            this.label = 2;
            if (flowCollector.emit(arrayList, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(FlowCollector<? super List<GroupTask>> flowCollector, Continuation<? super n> continuation) {
            return ((AnonymousClass2) create(flowCollector, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public TaskListRepository(@ApplicationContext Context context, CoroutineDispatcher coroutineDispatcher, RecentTaskDataSource recentTaskDataSource) {
        k.m(context, "context");
        k.m(coroutineDispatcher, "immediateDispatcher");
        k.m(recentTaskDataSource, "recentTaskDataSource");
        this.context = context;
        this.immediateDispatcher = coroutineDispatcher;
        this.recentTaskDataSource = recentTaskDataSource;
        this.tag = "TaskListRepository";
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object fetchTaskList(Continuation<? super List<GroupTask>> continuation) {
        AnonymousClass1 anonymousClass1;
        z zVar;
        Object recentTaskData$default;
        long j10;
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
        if (i10 == 0) {
            a.l0(obj);
            zVar = new z();
            long jA = d.a();
            RecentTaskDataSource recentTaskDataSource = this.recentTaskDataSource;
            anonymousClass1.L$0 = this;
            anonymousClass1.L$1 = zVar;
            anonymousClass1.J$0 = jA;
            anonymousClass1.label = 1;
            recentTaskData$default = RecentTaskDataSource.DefaultImpls.getRecentTaskData$default(recentTaskDataSource, false, anonymousClass1, 1, null);
            if (recentTaskData$default == coroutine_suspended) {
                return coroutine_suspended;
            }
            j10 = jA;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            j10 = anonymousClass1.J$0;
            z zVar2 = (z) anonymousClass1.L$1;
            TaskListRepository taskListRepository = (TaskListRepository) anonymousClass1.L$0;
            a.l0(obj);
            zVar = zVar2;
            this = taskListRepository;
            recentTaskData$default = obj;
        }
        zVar.f16619e = GroupTask.Companion.convertTaskList((List) recentTaskData$default, this.context);
        LogTagBuildersKt.info(this, "fetchTaskList duration : ".concat(en.a.f(en.e.a(j10))));
        return zVar.f16619e;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final Flow<List<GroupTask>> getTaskListData() {
        return FlowKt.flowOn(FlowKt.flow(new C01931(null)), this.immediateDispatcher);
    }

    public final Flow<List<GroupTask>> getTaskListData(int i6) {
        return FlowKt.flowOn(FlowKt.flow(new AnonymousClass2(i6, null)), this.immediateDispatcher);
    }
}
