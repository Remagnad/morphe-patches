package com.samsung.android.rubin.sdk.module.inferenceengine.commuting.model;

import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class CommutingTimeStateMapper implements ContractMapperInterface<String, CommutingTimeState> {
    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public boolean isEnableToBundle() {
        return ContractMapperInterface.DefaultImpls.isEnableToBundle(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public CommutingTimeState map(String str) {
        k.m(str, "from");
        return CommutingTimeState.Companion.fromString(str);
    }
}
