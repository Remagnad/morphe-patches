package com.samsung.android.rubin.sdk.module.fence.addition;

import android.os.Bundle;
import com.samsung.android.rubin.fence.ContextFenceContract;
import com.samsung.android.rubin.sdk.common.RequireRunestone;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.fence.FenceResultCode;
import com.samsung.android.rubin.sdk.module.fence.model.ContextFenceRequest;
import com.samsung.android.rubin.sdk.module.fence.model.ContextFenceRequestKt;
import gi.k;
import mm.d;
import mm.n;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
@RequireRunestone(version = "3.0")
public final class V30ContextFenceAddition implements ContextFenceAddition {
    private final d context$delegate;
    private final d logger$delegate;

    public V30ContextFenceAddition() {
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        this.context$delegate = k.F(V30ContextFenceAddition$special$$inlined$inject$1.INSTANCE);
        this.logger$delegate = k.F(V30ContextFenceAddition$special$$inlined$inject$2.INSTANCE);
    }

    private final a getContext() {
        return (a) this.context$delegate.getValue();
    }

    private final a getLogger() {
        return (a) this.logger$delegate.getValue();
    }

    @Override // com.samsung.android.rubin.sdk.module.fence.addition.ContextFenceAddition
    public ApiResult<n, FenceResultCode> addContextFence(ContextFenceRequest contextFenceRequest) {
        k.m(contextFenceRequest, "request");
        InjectorKt.d(getLogger(), "addContextFence[" + contextFenceRequest.getKey() + ", " + contextFenceRequest.getContextConditions() + ']');
        com.samsung.android.rubin.fence.ContextFenceRequest originalModel = ContextFenceRequestKt.toOriginalModel(contextFenceRequest);
        Bundle bundle = new Bundle();
        bundle.putParcelable("request", originalModel);
        Bundle bundleCall = InjectorKt.getContentResolver(getContext()).call(ContextFenceContract.Authority.INSTANCE.getUri(), "add_context_fence", (String) null, bundle);
        return FenceResultCode.Companion.toApiResult(bundleCall != null ? bundleCall.getInt("result", 2) : -1);
    }
}
