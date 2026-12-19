package com.honeyspace.core.repository;

import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.OverviewEventSource;
import com.honeyspace.sdk.source.entity.OverviewEvent;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class e1 implements OverviewEventSource, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f5917e = "OverviewEventTracker";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final MutableSharedFlow f5918h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final SharedFlow f5919i;

    @Inject
    public e1() {
        MutableSharedFlow mutableSharedFlowMutableSharedFlow$default = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this.f5918h = mutableSharedFlowMutableSharedFlow$default;
        this.f5919i = FlowKt.asSharedFlow(mutableSharedFlowMutableSharedFlow$default);
    }

    @Override // com.honeyspace.sdk.source.OverviewEventSource
    public final Flow getOverviewEvent() {
        return this.f5919i;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f5917e;
    }

    @Override // com.honeyspace.sdk.source.OverviewEventSource
    public final Object invokeEvent(OverviewEvent overviewEvent, Continuation continuation) {
        LogTagBuildersKt.debug(this, "invokeEvent() called with: event = " + overviewEvent);
        Object objEmit = this.f5918h.emit(overviewEvent, continuation);
        return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : mm.n.f17980a;
    }
}
