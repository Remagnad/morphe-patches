package com.samsung.android.rubin.sdk.module.fence.removal;

import android.os.Bundle;
import com.samsung.android.rubin.fence.ContextFenceContract;
import com.samsung.android.rubin.sdk.common.RequireRunestone;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.fence.FenceResultCode;
import gi.k;
import mm.d;
import mm.n;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
@RequireRunestone(version = "3.0")
public final class V30ContextFenceRemoval implements ContextFenceRemoval {
    private final d context$delegate;
    private final d logger$delegate;

    public V30ContextFenceRemoval() {
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        this.context$delegate = k.F(V30ContextFenceRemoval$special$$inlined$inject$1.INSTANCE);
        this.logger$delegate = k.F(V30ContextFenceRemoval$special$$inlined$inject$2.INSTANCE);
    }

    private final a getContext() {
        return (a) this.context$delegate.getValue();
    }

    private final a getLogger() {
        return (a) this.logger$delegate.getValue();
    }

    @Override // com.samsung.android.rubin.sdk.module.fence.removal.ContextFenceRemoval
    public ApiResult<n, FenceResultCode> removeContextFence(String str) {
        k.m(str, "key");
        InjectorKt.d(getLogger(), "removeContextFence[" + str + ']');
        Bundle bundleCall = InjectorKt.getContentResolver(getContext()).call(ContextFenceContract.Authority.INSTANCE.getUri(), "remove_context_fence", str, (Bundle) null);
        return FenceResultCode.Companion.toApiResult(bundleCall != null ? bundleCall.getInt("result", 2) : -1);
    }
}
