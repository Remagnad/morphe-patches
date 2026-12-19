package com.samsung.android.rubin.sdk.module.inferenceengine.common;

import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class PlaceRegisteredTypeMapper implements ContractMapperInterface<String, PlaceRegisteredType> {
    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public boolean isEnableToBundle() {
        return ContractMapperInterface.DefaultImpls.isEnableToBundle(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public PlaceRegisteredType map(String str) {
        k.m(str, "from");
        PlaceRegisteredType placeRegisteredType = PlaceRegisteredType.UNKNOWN;
        try {
            return PlaceRegisteredType.valueOf(str);
        } catch (IllegalArgumentException | NullPointerException unused) {
            return placeRegisteredType;
        }
    }
}
