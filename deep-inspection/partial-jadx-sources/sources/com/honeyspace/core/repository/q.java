package com.honeyspace.core.repository;

import com.honeyspace.sdk.source.ExternalMethodEventSource;
import javax.inject.Inject;
import kotlinx.coroutines.channels.BufferOverflow;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class q implements ExternalMethodEventSource {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final MutableSharedFlow f6065a = SharedFlowKt.MutableSharedFlow(0, 64, BufferOverflow.DROP_OLDEST);

    @Inject
    public q() {
    }

    @Override // com.honeyspace.sdk.source.ExternalMethodEventSource
    public final MutableSharedFlow getEvent() {
        return this.f6065a;
    }
}
