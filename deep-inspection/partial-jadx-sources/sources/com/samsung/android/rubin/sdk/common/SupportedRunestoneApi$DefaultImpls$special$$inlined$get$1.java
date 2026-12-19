package com.samsung.android.rubin.sdk.common;

import com.samsung.android.rubin.sdk.common.condition.ChinaConditionRepository;
import com.samsung.android.rubin.sdk.common.servicelocator.NotRegisteredException;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class SupportedRunestoneApi$DefaultImpls$special$$inlined$get$1 extends k implements a {
    public static final SupportedRunestoneApi$DefaultImpls$special$$inlined$get$1 INSTANCE = new SupportedRunestoneApi$DefaultImpls$special$$inlined$get$1();

    public SupportedRunestoneApi$DefaultImpls$special$$inlined$get$1() {
        super(0);
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final ChinaConditionRepository mo181invoke() throws NotRegisteredException {
        try {
            Object obj = RunestoneSdkSL.moduleMap.get(ChinaConditionRepository.class);
            if (obj != null) {
                return (ChinaConditionRepository) obj;
            }
            throw new NullPointerException("null cannot be cast to non-null type com.samsung.android.rubin.sdk.common.condition.ChinaConditionRepository");
        } catch (Exception e3) {
            String message = e3.getMessage();
            if (message == null) {
                message = "";
            }
            throw new NotRegisteredException(message);
        }
    }
}
