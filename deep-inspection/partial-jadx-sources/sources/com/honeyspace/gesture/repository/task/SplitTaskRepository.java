package com.honeyspace.gesture.repository.task;

import androidx.fragment.app.y;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.gesture.datasource.SplitTaskSource;
import com.honeyspace.gesture.entity.StagePositions;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.n;
import nm.o;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class SplitTaskRepository implements LogTag {
    private final MutableStateFlow<List<Integer>> _runningSplitTaskIds;
    private final StateFlow<List<Integer>> runningSplitTaskIds;
    private final CoroutineScope scope;
    private final SplitTaskSource splitTaskSource;
    private final String tag;

    /* JADX INFO: renamed from: com.honeyspace.gesture.repository.task.SplitTaskRepository$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.repository.task.SplitTaskRepository$1", f = "SplitTaskRepository.kt", i = {}, l = {31}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return SplitTaskRepository.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                StateFlow<StagePositions> stagePositions = SplitTaskRepository.this.splitTaskSource.getStagePositions();
                final SplitTaskRepository splitTaskRepository = SplitTaskRepository.this;
                FlowCollector<? super StagePositions> flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.repository.task.SplitTaskRepository.1.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit((StagePositions) obj2, (Continuation<? super n>) continuation);
                    }

                    /* JADX WARN: Multi-variable type inference failed */
                    public final Object emit(StagePositions stagePositions2, Continuation<? super n> continuation) {
                        Object value;
                        List list = splitTaskRepository.toList(stagePositions2);
                        ArrayList arrayList = new ArrayList();
                        for (T t10 : list) {
                            if (((StagePositions.StagePosition) t10).getTaskId() != -1) {
                                arrayList.add(t10);
                            }
                        }
                        ArrayList arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
                        Iterator<T> it = arrayList.iterator();
                        while (it.hasNext()) {
                            arrayList2.add(Boxing.boxInt(((StagePositions.StagePosition) it.next()).getTaskId()));
                        }
                        MutableStateFlow mutableStateFlow = splitTaskRepository._runningSplitTaskIds;
                        do {
                            value = mutableStateFlow.getValue();
                        } while (!mutableStateFlow.compareAndSet(value, arrayList2));
                        return n.f17980a;
                    }
                };
                this.label = 1;
                if (stagePositions.collect(flowCollector, this) == coroutine_suspended) {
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
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public SplitTaskRepository(CoroutineScope coroutineScope, SplitTaskSource splitTaskSource) {
        k.m(coroutineScope, "scope");
        k.m(splitTaskSource, "splitTaskSource");
        this.scope = coroutineScope;
        this.splitTaskSource = splitTaskSource;
        this.tag = "SplitTaskRepository";
        MutableStateFlow<List<Integer>> MutableStateFlow = StateFlowKt.MutableStateFlow(o.f18313e);
        this._runningSplitTaskIds = MutableStateFlow;
        this.runningSplitTaskIds = FlowKt.asStateFlow(MutableStateFlow);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, Dispatchers.getMain(), null, new AnonymousClass1(null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<StagePositions.StagePosition> toList(StagePositions stagePositions) {
        return stagePositions.getMain().getPosition() == 0 ? a.P(stagePositions.getMain(), stagePositions.getSide(), stagePositions.getCell()) : a.P(stagePositions.getSide(), stagePositions.getMain(), stagePositions.getCell());
    }

    public final StateFlow<List<Integer>> getRunningSplitTaskIds() {
        return this.runningSplitTaskIds;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }
}
