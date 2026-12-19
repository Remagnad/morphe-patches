package com.samsung.android.rubin.sdk.common;

import com.samsung.android.rubin.sdk.common.servicelocator.NotRegisteredException;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class SupportedRunestoneApi$DefaultImpls$isFullySupported$lambda$7$$inlined$get$1 extends k implements a {
    public static final SupportedRunestoneApi$DefaultImpls$isFullySupported$lambda$7$$inlined$get$1 INSTANCE = new SupportedRunestoneApi$DefaultImpls$isFullySupported$lambda$7$$inlined$get$1();

    public SupportedRunestoneApi$DefaultImpls$isFullySupported$lambda$7$$inlined$get$1() {
        super(0);
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final RunestoneLogger mo181invoke() throws NotRegisteredException {
        try {
            Object obj = RunestoneSdkSL.moduleMap.get(RunestoneLogger.class);
            if (obj != null) {
                return (RunestoneLogger) obj;
            }
            throw new NullPointerException("null cannot be cast to non-null type com.samsung.android.rubin.sdk.common.RunestoneLogger");
        } catch (Exception e3) {
            String message = e3.getMessage();
            if (message == null) {
                message = "";
            }
            throw new NotRegisteredException(message);
        }
    }
}
