package com.samsung.android.rubin.sdk.module.inferenceengine.preferred.model;

import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class ValueCategoryTypeMapper implements ContractMapperInterface<String, ValueCategoryType> {
    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public boolean isEnableToBundle() {
        return ContractMapperInterface.DefaultImpls.isEnableToBundle(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public ValueCategoryType map(String str) {
        k.m(str, "from");
        ValueCategoryType valueCategoryType = ValueCategoryType.UNKNOWN;
        try {
            return ValueCategoryType.valueOf(str);
        } catch (IllegalArgumentException | NullPointerException unused) {
            return valueCategoryType;
        }
    }
}
