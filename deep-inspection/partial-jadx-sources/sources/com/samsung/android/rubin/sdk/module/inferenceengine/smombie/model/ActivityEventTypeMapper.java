package com.samsung.android.rubin.sdk.module.inferenceengine.smombie.model;

import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class ActivityEventTypeMapper implements ContractMapperInterface<String, ActivityType> {
    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public boolean isEnableToBundle() {
        return ContractMapperInterface.DefaultImpls.isEnableToBundle(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public ActivityType map(String str) {
        k.m(str, "from");
        ActivityType activityType = ActivityType.UNKNOWN;
        try {
            return ActivityType.valueOf(str);
        } catch (IllegalArgumentException | NullPointerException unused) {
            return activityType;
        }
    }
}
