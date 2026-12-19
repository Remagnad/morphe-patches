package com.samsung.android.rubin.sdk.module.inferenceengine.place.model;

import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class CountryTypeMapper implements ContractMapperInterface<String, CountryType> {
    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public boolean isEnableToBundle() {
        return ContractMapperInterface.DefaultImpls.isEnableToBundle(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public CountryType map(String str) {
        k.m(str, "from");
        CountryType countryType = CountryType.UNKNOWN;
        try {
            return CountryType.valueOf(str);
        } catch (IllegalArgumentException | NullPointerException unused) {
            return countryType;
        }
    }
}
