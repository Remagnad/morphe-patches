package com.samsung.android.rubin.sdk.module.inferenceengine.place.model;

import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class DailyLivingAreaStateMapper implements ContractMapperInterface<String, DailyLivingAreaState> {
    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public boolean isEnableToBundle() {
        return ContractMapperInterface.DefaultImpls.isEnableToBundle(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public DailyLivingAreaState map(String str) {
        k.m(str, "from");
        DailyLivingAreaState dailyLivingAreaState = DailyLivingAreaState.UNKNOWN;
        try {
            return DailyLivingAreaState.valueOf(str);
        } catch (IllegalArgumentException | NullPointerException unused) {
            return dailyLivingAreaState;
        }
    }
}
