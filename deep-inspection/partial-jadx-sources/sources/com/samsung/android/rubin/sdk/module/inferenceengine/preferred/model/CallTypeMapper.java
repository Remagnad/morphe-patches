package com.samsung.android.rubin.sdk.module.inferenceengine.preferred.model;

import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class CallTypeMapper implements ContractMapperInterface<String, CallType> {
    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public boolean isEnableToBundle() {
        return ContractMapperInterface.DefaultImpls.isEnableToBundle(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public CallType map(String str) {
        k.m(str, "from");
        CallType callType = CallType.UNKNOWN;
        try {
            return CallType.valueOf(str);
        } catch (IllegalArgumentException | NullPointerException unused) {
            return callType;
        }
    }
}
