package com.samsung.android.rubin.sdk.module.inferenceengine.refreshing.model;

import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class RefreshingCategoryMapper implements ContractMapperInterface<String, RefreshingCategory> {
    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public boolean isEnableToBundle() {
        return ContractMapperInterface.DefaultImpls.isEnableToBundle(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public RefreshingCategory map(String str) {
        k.m(str, "from");
        RefreshingCategory refreshingCategory = RefreshingCategory.UNKNOWN;
        try {
            return RefreshingCategory.valueOf(str);
        } catch (IllegalArgumentException | NullPointerException unused) {
            return refreshingCategory;
        }
    }
}
