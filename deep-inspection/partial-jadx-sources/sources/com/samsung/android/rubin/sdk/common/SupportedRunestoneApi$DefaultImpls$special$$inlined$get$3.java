package com.samsung.android.rubin.sdk.common;

import com.samsung.android.rubin.sdk.common.servicelocator.NotRegisteredException;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import kotlin.jvm.internal.k;
import um.a;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class SupportedRunestoneApi$DefaultImpls$special$$inlined$get$3 extends k implements a {
    public static final SupportedRunestoneApi$DefaultImpls$special$$inlined$get$3 INSTANCE = new SupportedRunestoneApi$DefaultImpls$special$$inlined$get$3();

    public SupportedRunestoneApi$DefaultImpls$special$$inlined$get$3() {
        super(0);
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final c mo181invoke() throws NotRegisteredException {
        try {
            Object obj = RunestoneSdkSL.moduleMap.get(c.class);
            if (obj == null) {
                throw new NullPointerException("null cannot be cast to non-null type (android.content.Context) -> com.samsung.android.rubin.sdk.module.state.RunestoneStateApi");
            }
            uh.a.f(1, obj);
            return (c) obj;
        } catch (Exception e3) {
            String message = e3.getMessage();
            if (message == null) {
                message = "";
            }
            throw new NotRegisteredException(message);
        }
    }
}
