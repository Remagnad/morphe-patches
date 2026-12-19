package com.honeyspace.gesture.repository.task;

import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.datasource.TaskStackSource;
import gi.k;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class TaskStackRepository implements LogTag {
    private boolean _taskListFrozen;
    private final CoroutineScope scope;
    private final String tag;
    private final TaskStackSource taskStackSource;

    /* JADX INFO: renamed from: com.honeyspace.gesture.repository.task.TaskStackRepository$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.repository.task.TaskStackRepository$1", f = "TaskStackRepository.kt", i = {}, l = {19}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskStackRepository.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                Flow<Boolean> taskListFrozen = TaskStackRepository.this.taskStackSource.getTaskListFrozen();
                final TaskStackRepository taskStackRepository = TaskStackRepository.this;
                FlowCollector<? super Boolean> flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.repository.task.TaskStackRepository.1.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit(((Boolean) obj2).booleanValue(), (Continuation<? super n>) continuation);
                    }

                    public final Object emit(boolean z2, Continuation<? super n> continuation) {
                        LogTagBuildersKt.info(taskStackRepository, "taskListFrozen: " + z2);
                        taskStackRepository._taskListFrozen = z2;
                        return n.f17980a;
                    }
                };
                this.label = 1;
                if (taskListFrozen.collect(flowCollector, this) == coroutine_suspended) {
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

    @Inject
    public TaskStackRepository(CoroutineScope coroutineScope, TaskStackSource taskStackSource) {
        k.m(coroutineScope, "scope");
        k.m(taskStackSource, "taskStackSource");
        this.scope = coroutineScope;
        this.taskStackSource = taskStackSource;
        this.tag = "TaskStackRepository";
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass1(null), 3, null);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final boolean getTaskListFrozen() {
        return this._taskListFrozen;
    }
}
