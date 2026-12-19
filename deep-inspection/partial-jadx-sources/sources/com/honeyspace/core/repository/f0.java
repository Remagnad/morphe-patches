package com.honeyspace.core.repository;

import com.honeyspace.sdk.source.entity.SettingsKey;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class f0 implements Flow {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Flow f5928e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ g0 f5929h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ SettingsKey f5930i;

    public f0(StateFlow stateFlow, g0 g0Var, SettingsKey settingsKey) {
        this.f5928e = stateFlow;
        this.f5929h = g0Var;
        this.f5930i = settingsKey;
    }

    @Override // kotlinx.coroutines.flow.Flow
    public final Object collect(FlowCollector flowCollector, Continuation continuation) {
        Object objCollect = this.f5928e.collect(new e0(flowCollector, this.f5929h, 0, this.f5930i), continuation);
        return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : mm.n.f17980a;
    }
}
