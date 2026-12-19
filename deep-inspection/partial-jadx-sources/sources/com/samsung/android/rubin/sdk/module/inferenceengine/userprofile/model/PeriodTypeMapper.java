package com.samsung.android.rubin.sdk.module.inferenceengine.userprofile.model;

import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class PeriodTypeMapper implements ContractMapperInterface<String, PeriodType> {
    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public boolean isEnableToBundle() {
        return ContractMapperInterface.DefaultImpls.isEnableToBundle(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public PeriodType map(String str) {
        k.m(str, "from");
        return PeriodType.Companion.fromString(str);
    }
}
