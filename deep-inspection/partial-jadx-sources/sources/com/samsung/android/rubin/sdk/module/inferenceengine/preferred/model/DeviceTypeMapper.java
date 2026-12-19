package com.samsung.android.rubin.sdk.module.inferenceengine.preferred.model;

import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class DeviceTypeMapper implements ContractMapperInterface<String, DeviceType> {
    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public boolean isEnableToBundle() {
        return ContractMapperInterface.DefaultImpls.isEnableToBundle(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public DeviceType map(String str) {
        k.m(str, "from");
        DeviceType deviceType = DeviceType.UNKNOWN;
        try {
            return DeviceType.valueOf(str);
        } catch (IllegalArgumentException | NullPointerException unused) {
            return deviceType;
        }
    }
}
