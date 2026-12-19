package kotlinx.coroutines.flow;

import uh.a;
import um.c;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
final /* synthetic */ class FlowKt__DistinctKt {
    private static final c defaultKeySelector = FlowKt__DistinctKt$defaultKeySelector$1.INSTANCE;
    private static final e defaultAreEquivalent = FlowKt__DistinctKt$defaultAreEquivalent$1.INSTANCE;

    /* JADX WARN: Multi-variable type inference failed */
    public static final <T> Flow<T> distinctUntilChanged(Flow<? extends T> flow) {
        return flow instanceof StateFlow ? flow : distinctUntilChangedBy$FlowKt__DistinctKt(flow, defaultKeySelector, defaultAreEquivalent);
    }

    public static final <T, K> Flow<T> distinctUntilChangedBy(Flow<? extends T> flow, c cVar) {
        return distinctUntilChangedBy$FlowKt__DistinctKt(flow, cVar, defaultAreEquivalent);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private static final <T> Flow<T> distinctUntilChangedBy$FlowKt__DistinctKt(Flow<? extends T> flow, c cVar, e eVar) {
        if (flow instanceof DistinctFlowImpl) {
            DistinctFlowImpl distinctFlowImpl = (DistinctFlowImpl) flow;
            if (distinctFlowImpl.keySelector == cVar && distinctFlowImpl.areEquivalent == eVar) {
                return flow;
            }
        }
        return new DistinctFlowImpl(flow, cVar, eVar);
    }

    private static /* synthetic */ void getDefaultAreEquivalent$annotations$FlowKt__DistinctKt() {
    }

    private static /* synthetic */ void getDefaultKeySelector$annotations$FlowKt__DistinctKt() {
    }

    public static final <T> Flow<T> distinctUntilChanged(Flow<? extends T> flow, e eVar) {
        c cVar = defaultKeySelector;
        a.f(2, eVar);
        return distinctUntilChangedBy$FlowKt__DistinctKt(flow, cVar, eVar);
    }
}
