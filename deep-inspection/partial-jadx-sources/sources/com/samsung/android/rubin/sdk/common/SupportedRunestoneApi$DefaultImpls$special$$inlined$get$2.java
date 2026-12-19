package com.samsung.android.rubin.sdk.common;

import com.samsung.android.rubin.sdk.common.condition.RunestoneLiteConditionRepository;
import com.samsung.android.rubin.sdk.common.servicelocator.NotRegisteredException;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class SupportedRunestoneApi$DefaultImpls$special$$inlined$get$2 extends k implements a {
    public static final SupportedRunestoneApi$DefaultImpls$special$$inlined$get$2 INSTANCE = new SupportedRunestoneApi$DefaultImpls$special$$inlined$get$2();

    public SupportedRunestoneApi$DefaultImpls$special$$inlined$get$2() {
        super(0);
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final RunestoneLiteConditionRepository mo181invoke() throws NotRegisteredException {
        try {
            Object obj = RunestoneSdkSL.moduleMap.get(RunestoneLiteConditionRepository.class);
            if (obj != null) {
                return (RunestoneLiteConditionRepository) obj;
            }
            throw new NullPointerException("null cannot be cast to non-null type com.samsung.android.rubin.sdk.common.condition.RunestoneLiteConditionRepository");
        } catch (Exception e3) {
            String message = e3.getMessage();
            if (message == null) {
                message = "";
            }
            throw new NotRegisteredException(message);
        }
    }
}
