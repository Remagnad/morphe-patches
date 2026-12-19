package com.honeyspace.gesture.repository.taskbar;

import bn.o;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.OverviewEventSource;
import com.honeyspace.sdk.source.entity.OverviewEvent;
import gi.k;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.m;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.ExecutorCoroutineDispatcher;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;
import uh.a;
import um.e;
import xm.b;
import xm.d;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class TaskbarRepository implements LogTag {
    static final /* synthetic */ o[] $$delegatedProperties;
    private final d _taskbarSize$delegate;
    private final OverviewEventSource overviewEventSource;
    private final String tag;

    /* JADX INFO: renamed from: com.honeyspace.gesture.repository.taskbar.TaskbarRepository$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.repository.taskbar.TaskbarRepository$1", f = "TaskbarRepository.kt", i = {}, l = {26}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskbarRepository.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                Flow<OverviewEvent> overviewEvent = TaskbarRepository.this.overviewEventSource.getOverviewEvent();
                final TaskbarRepository taskbarRepository = TaskbarRepository.this;
                FlowCollector<? super OverviewEvent> flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.repository.taskbar.TaskbarRepository.1.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit((OverviewEvent) obj2, (Continuation<? super n>) continuation);
                    }

                    public final Object emit(OverviewEvent overviewEvent2, Continuation<? super n> continuation) {
                        if (overviewEvent2 instanceof OverviewEvent.TaskbarSizeChanged) {
                            taskbarRepository.set_taskbarSize(((OverviewEvent.TaskbarSizeChanged) overviewEvent2).getSize());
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
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    static {
        m mVar = new m(TaskbarRepository.class, "_taskbarSize", "get_taskbarSize()I");
        a0.f16605a.getClass();
        $$delegatedProperties = new o[]{mVar};
    }

    @Inject
    public TaskbarRepository(CoroutineScope coroutineScope, ExecutorCoroutineDispatcher executorCoroutineDispatcher, OverviewEventSource overviewEventSource) {
        k.m(coroutineScope, "scope");
        k.m(executorCoroutineDispatcher, "applicationSingleDispatcher");
        k.m(overviewEventSource, "overviewEventSource");
        this.overviewEventSource = overviewEventSource;
        this.tag = "TaskbarRepository";
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, executorCoroutineDispatcher, null, new AnonymousClass1(null), 2, null);
        final int i6 = 0;
        this._taskbarSize$delegate = new b(i6) { // from class: com.honeyspace.gesture.repository.taskbar.TaskbarRepository$special$$inlined$observable$1
            @Override // xm.b
            public void afterChange(o oVar, Integer num, Integer num2) {
                k.m(oVar, "property");
                int iIntValue = num2.intValue();
                num.intValue();
                LogTagBuildersKt.info(this, "_taskbarSize = " + iIntValue);
            }
        };
    }

    private final int get_taskbarSize() {
        return ((Number) this._taskbarSize$delegate.getValue(this, $$delegatedProperties[0])).intValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void set_taskbarSize(int i6) {
        this._taskbarSize$delegate.setValue(this, $$delegatedProperties[0], Integer.valueOf(i6));
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final int getTaskbarSize() {
        return get_taskbarSize();
    }
}
