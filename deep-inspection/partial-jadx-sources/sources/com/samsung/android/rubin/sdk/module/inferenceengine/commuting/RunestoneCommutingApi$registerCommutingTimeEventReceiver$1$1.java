package com.samsung.android.rubin.sdk.module.inferenceengine.commuting;

import com.samsung.android.rubin.sdk.common.OnRunestoneEventReceiver;
import kotlin.jvm.internal.k;
import mm.n;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneCommutingApi$registerCommutingTimeEventReceiver$1$1 extends k implements a {
    final /* synthetic */ OnRunestoneEventReceiver $onReceivedListener;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RunestoneCommutingApi$registerCommutingTimeEventReceiver$1$1(OnRunestoneEventReceiver onRunestoneEventReceiver) {
        super(0);
        this.$onReceivedListener = onRunestoneEventReceiver;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public /* bridge */ /* synthetic */ Object mo181invoke() {
        invoke();
        return n.f17980a;
    }

    public final void invoke() {
        this.$onReceivedListener.onReceived();
    }
}
