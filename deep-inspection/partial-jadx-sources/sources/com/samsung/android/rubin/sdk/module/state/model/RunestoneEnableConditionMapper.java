package com.samsung.android.rubin.sdk.module.state.model;

import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneEnableConditionMapper implements ContractMapperInterface<String, RunestoneEnableCondition> {
    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public boolean isEnableToBundle() {
        return ContractMapperInterface.DefaultImpls.isEnableToBundle(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public RunestoneEnableCondition map(String str) {
        k.m(str, "from");
        return RunestoneEnableCondition.Companion.fromString(str);
    }
}
