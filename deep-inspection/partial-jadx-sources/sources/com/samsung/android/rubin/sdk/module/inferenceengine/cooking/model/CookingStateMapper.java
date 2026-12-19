package com.samsung.android.rubin.sdk.module.inferenceengine.cooking.model;

import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class CookingStateMapper implements ContractMapperInterface<String, CookingState> {
    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public boolean isEnableToBundle() {
        return ContractMapperInterface.DefaultImpls.isEnableToBundle(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public CookingState map(String str) {
        k.m(str, "from");
        return CookingState.Companion.fromString(str);
    }
}
