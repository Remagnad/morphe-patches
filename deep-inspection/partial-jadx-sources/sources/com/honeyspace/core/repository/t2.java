package com.honeyspace.core.repository;

import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.TaskbarEventSource;
import com.honeyspace.sdk.source.entity.TaskbarEvent;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class t2 implements TaskbarEventSource, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f6147e = "TaskbarEventTracker";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final MutableSharedFlow f6148h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final SharedFlow f6149i;

    @Inject
    public t2() {
        MutableSharedFlow mutableSharedFlowMutableSharedFlow$default = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this.f6148h = mutableSharedFlowMutableSharedFlow$default;
        this.f6149i = FlowKt.asSharedFlow(mutableSharedFlowMutableSharedFlow$default);
    }

    public final Object a(TaskbarEvent taskbarEvent, Continuation continuation) {
        LogTagBuildersKt.info(this, "invokeEvent() called with: event = " + taskbarEvent);
        Object objEmit = this.f6148h.emit(taskbarEvent, continuation);
        return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : mm.n.f17980a;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f6147e;
    }

    @Override // com.honeyspace.sdk.source.TaskbarEventSource
    public final Flow getTaskbarEvent() {
        return this.f6149i;
    }
}
