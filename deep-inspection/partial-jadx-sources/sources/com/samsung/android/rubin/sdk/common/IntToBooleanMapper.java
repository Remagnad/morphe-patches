package com.samsung.android.rubin.sdk.common;

/* JADX INFO: loaded from: classes2.dex */
public final class IntToBooleanMapper implements ContractMapperInterface<Integer, Boolean> {
    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public boolean isEnableToBundle() {
        return false;
    }

    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public /* bridge */ /* synthetic */ Boolean map(Integer num) {
        return map(num.intValue());
    }

    public Boolean map(int i6) {
        boolean z2;
        if (i6 != 0) {
            z2 = true;
            if (i6 != 1) {
                throw new IllegalArgumentException("Given number is not 1 or 0");
            }
        } else {
            z2 = false;
        }
        return Boolean.valueOf(z2);
    }
}
