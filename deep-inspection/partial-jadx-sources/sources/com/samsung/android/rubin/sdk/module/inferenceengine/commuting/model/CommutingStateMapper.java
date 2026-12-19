package com.samsung.android.rubin.sdk.module.inferenceengine.commuting.model;

import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class CommutingStateMapper implements ContractMapperInterface<String, CommutingState> {
    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public boolean isEnableToBundle() {
        return ContractMapperInterface.DefaultImpls.isEnableToBundle(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public CommutingState map(String str) {
        k.m(str, "from");
        return CommutingState.Companion.fromString(str);
    }
}
