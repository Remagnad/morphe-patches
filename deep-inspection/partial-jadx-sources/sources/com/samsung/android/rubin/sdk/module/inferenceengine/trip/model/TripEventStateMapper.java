package com.samsung.android.rubin.sdk.module.inferenceengine.trip.model;

import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class TripEventStateMapper implements ContractMapperInterface<String, TripState> {
    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public boolean isEnableToBundle() {
        return ContractMapperInterface.DefaultImpls.isEnableToBundle(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public TripState map(String str) {
        k.m(str, "from");
        TripState tripState = TripState.UNKNOWN;
        try {
            return TripState.valueOf(str);
        } catch (IllegalArgumentException | NullPointerException unused) {
            return tripState;
        }
    }
}
