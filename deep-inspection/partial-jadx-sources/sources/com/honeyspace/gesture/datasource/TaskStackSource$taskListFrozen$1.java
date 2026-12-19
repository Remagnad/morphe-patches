package com.honeyspace.gesture.datasource;

import com.android.systemui.shared.system.TaskStackChangeListener;
import com.android.systemui.shared.system.TaskStackChangeListeners;
import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.gesture.datasource.TaskStackSource$taskListFrozen$1", f = "TaskStackSource.kt", i = {}, l = {30}, m = "invokeSuspend", n = {}, s = {})
public final class TaskStackSource$taskListFrozen$1 extends SuspendLambda implements e {
    private /* synthetic */ Object L$0;
    int label;
    final /* synthetic */ TaskStackSource this$0;

    /* JADX INFO: renamed from: com.honeyspace.gesture.datasource.TaskStackSource$taskListFrozen$1$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements um.a {
        final /* synthetic */ TaskStackSource$taskListFrozen$1$listener$1 $listener;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(TaskStackSource$taskListFrozen$1$listener$1 taskStackSource$taskListFrozen$1$listener$1) {
            super(0);
            this.$listener = taskStackSource$taskListFrozen$1$listener$1;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m69invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m69invoke() {
            TaskStackChangeListeners.getInstance().unregisterTaskStackListener(this.$listener);
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TaskStackSource$taskListFrozen$1(TaskStackSource taskStackSource, Continuation<? super TaskStackSource$taskListFrozen$1> continuation) {
        super(2, continuation);
        this.this$0 = taskStackSource;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        TaskStackSource$taskListFrozen$1 taskStackSource$taskListFrozen$1 = new TaskStackSource$taskListFrozen$1(this.this$0, continuation);
        taskStackSource$taskListFrozen$1.L$0 = obj;
        return taskStackSource$taskListFrozen$1;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v1, types: [com.android.systemui.shared.system.TaskStackChangeListener, com.honeyspace.gesture.datasource.TaskStackSource$taskListFrozen$1$listener$1] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            ProducerScope producerScope = (ProducerScope) this.L$0;
            final TaskStackSource taskStackSource = this.this$0;
            ?? r10 = new TaskStackChangeListener() { // from class: com.honeyspace.gesture.datasource.TaskStackSource$taskListFrozen$1$listener$1
                @Override // com.android.systemui.shared.system.TaskStackChangeListener
                public void onRecentTaskListFrozenChanged(boolean z2) {
                    LogTagBuildersKt.info(taskStackSource, "onRecentTaskListFrozenChanged " + z2);
                    taskStackSource._taskListFrozen.tryEmit(Boolean.valueOf(z2));
                }
            };
            TaskStackChangeListeners.getInstance().registerTaskStackListener(r10);
            AnonymousClass1 anonymousClass1 = new AnonymousClass1(r10);
            this.label = 1;
            if (ProduceKt.awaitClose(producerScope, anonymousClass1, this) == coroutine_suspended) {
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
    public final Object invoke(ProducerScope<? super Boolean> producerScope, Continuation<? super n> continuation) {
        return ((TaskStackSource$taskListFrozen$1) create(producerScope, continuation)).invokeSuspend(n.f17980a);
    }
}
