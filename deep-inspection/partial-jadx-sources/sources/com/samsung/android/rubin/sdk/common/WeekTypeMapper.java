package com.samsung.android.rubin.sdk.common;

import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class WeekTypeMapper implements ContractMapperInterface<String, WeekType> {
    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public boolean isEnableToBundle() {
        return ContractMapperInterface.DefaultImpls.isEnableToBundle(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public WeekType map(String str) {
        k.m(str, "from");
        return WeekType.Companion.fromString(str);
    }
}
