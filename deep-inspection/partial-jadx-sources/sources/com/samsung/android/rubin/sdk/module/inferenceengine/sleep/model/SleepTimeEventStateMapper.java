package com.samsung.android.rubin.sdk.module.inferenceengine.sleep.model;

import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class SleepTimeEventStateMapper implements ContractMapperInterface<String, SleepTimeEventState> {
    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public boolean isEnableToBundle() {
        return ContractMapperInterface.DefaultImpls.isEnableToBundle(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public SleepTimeEventState map(String str) {
        k.m(str, "from");
        return SleepTimeEventState.Companion.fromString(str);
    }
}
