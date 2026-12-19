package xd;

import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.HoneySystemSource;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.ExecutorCoroutineDispatcher;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class k implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f25528e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final MutableSharedFlow f25529h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final SharedFlow f25530i;

    @Inject
    public k(HoneySystemSource honeySystemSource, ExecutorCoroutineDispatcher executorCoroutineDispatcher, CoroutineScope coroutineScope) {
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(executorCoroutineDispatcher, "appSingleDispatcher");
        gi.k.m(coroutineScope, "applicationScope");
        this.f25528e = "TaskbarEventHandler";
        MutableSharedFlow mutableSharedFlowMutableSharedFlow$default = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this.f25529h = mutableSharedFlowMutableSharedFlow$default;
        this.f25530i = FlowKt.asSharedFlow(mutableSharedFlowMutableSharedFlow$default);
        FlowKt.launchIn(FlowKt.flowOn(FlowKt.onEach(honeySystemSource.getTaskbarEvent(), new j(this, null)), executorCoroutineDispatcher), coroutineScope);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f25528e;
    }
}
