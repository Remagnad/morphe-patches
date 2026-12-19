package com.honeyspace.gesture.usecase;

import androidx.fragment.app.y;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.repository.task.SplitTaskRepository;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.StateFlow;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class SplitTaskUseCase implements LogTag {
    private final List<Integer> _runningSplitTaskIds;
    private final List<Integer> runningSplitTaskIds;
    private final CoroutineScope scope;
    private final SplitTaskRepository splitTaskRepository;
    private final String tag;

    /* JADX INFO: renamed from: com.honeyspace.gesture.usecase.SplitTaskUseCase$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.usecase.SplitTaskUseCase$1", f = "SplitTaskUseCase.kt", i = {}, l = {19}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return SplitTaskUseCase.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                StateFlow<List<Integer>> runningSplitTaskIds = SplitTaskUseCase.this.splitTaskRepository.getRunningSplitTaskIds();
                final SplitTaskUseCase splitTaskUseCase = SplitTaskUseCase.this;
                FlowCollector<? super List<Integer>> flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.usecase.SplitTaskUseCase.1.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit((List<Integer>) obj2, (Continuation<? super n>) continuation);
                    }

                    public final Object emit(List<Integer> list, Continuation<? super n> continuation) {
                        LogTagBuildersKt.info(splitTaskUseCase, "split task: " + list);
                        List list2 = splitTaskUseCase._runningSplitTaskIds;
                        list2.clear();
                        list2.addAll(list);
                        return n.f17980a;
                    }
                };
                this.label = 1;
                if (runningSplitTaskIds.collect(flowCollector, this) == coroutine_suspended) {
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
    public SplitTaskUseCase(CoroutineScope coroutineScope, SplitTaskRepository splitTaskRepository) {
        k.m(coroutineScope, "scope");
        k.m(splitTaskRepository, "splitTaskRepository");
        this.scope = coroutineScope;
        this.splitTaskRepository = splitTaskRepository;
        this.tag = "SplitTaskUseCase";
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass1(null), 3, null);
        ArrayList arrayList = new ArrayList();
        this._runningSplitTaskIds = arrayList;
        this.runningSplitTaskIds = arrayList;
    }

    public final List<Integer> getRunningSplitTaskIds() {
        return this.runningSplitTaskIds;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }
}
