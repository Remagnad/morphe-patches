package com.samsung.android.rubin.sdk.module.fence.information;

import android.os.Bundle;
import com.samsung.android.rubin.fence.ContextFenceContract;
import com.samsung.android.rubin.sdk.common.RequireRunestone;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.fence.FenceResultCode;
import com.samsung.android.rubin.sdk.module.fence.model.ContextFenceStatus;
import gi.k;
import java.util.Collections;
import java.util.List;
import mm.d;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
@RequireRunestone(version = "3.0")
public final class V30ContextFenceInformation implements ContextFenceInformation {
    private final d context$delegate;
    private final d logger$delegate;

    public V30ContextFenceInformation() {
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        this.context$delegate = k.F(V30ContextFenceInformation$special$$inlined$inject$1.INSTANCE);
        this.logger$delegate = k.F(V30ContextFenceInformation$special$$inlined$inject$2.INSTANCE);
    }

    private final a getContext() {
        return (a) this.context$delegate.getValue();
    }

    private final a getLogger() {
        return (a) this.logger$delegate.getValue();
    }

    @Override // com.samsung.android.rubin.sdk.module.fence.information.ContextFenceInformation
    public ApiResult<ContextFenceStatus, FenceResultCode> getContextFenceStatus(String str) {
        k.m(str, "key");
        InjectorKt.d(getLogger(), "getContextFenceStatus[" + str + ']');
        Bundle bundleCall = InjectorKt.getContentResolver(getContext()).call(ContextFenceContract.Authority.INSTANCE.getUri(), "get_context_fence_status", str, (Bundle) null);
        if (bundleCall != null) {
            bundleCall.setClassLoader(com.samsung.android.rubin.fence.model.ContextFenceStatus.class.getClassLoader());
        }
        int i6 = bundleCall != null ? bundleCall.getInt("result", 2) : -1;
        if (i6 != 1) {
            return new ApiResult.ERROR(FenceResultCode.Companion.fromContractCode(i6));
        }
        if (bundleCall != null) {
            bundleCall.setClassLoader(ContextFenceStatus.class.getClassLoader());
        }
        ContextFenceStatus.Companion companion = ContextFenceStatus.Companion;
        com.samsung.android.rubin.fence.model.ContextFenceStatus contextFenceStatus = bundleCall != null ? (com.samsung.android.rubin.fence.model.ContextFenceStatus) bundleCall.getParcelable("context_fence_status") : null;
        if (contextFenceStatus == null) {
            contextFenceStatus = new com.samsung.android.rubin.fence.model.ContextFenceStatus("", -1, -1L);
        }
        return new ApiResult.SUCCESS(companion.fromOriginalModel(contextFenceStatus), FenceResultCode.Companion);
    }

    @Override // com.samsung.android.rubin.sdk.module.fence.information.ContextFenceInformation
    public ApiResult<List<String>, FenceResultCode> getRegisteredContextFences() {
        InjectorKt.d(getLogger(), "getRegisteredContextFences");
        Bundle bundleCall = InjectorKt.getContentResolver(getContext()).call(ContextFenceContract.Authority.INSTANCE.getUri(), "get_registered_context_fences", (String) null, (Bundle) null);
        int i6 = bundleCall != null ? bundleCall.getInt("result", 2) : -1;
        if (i6 != 1) {
            return new ApiResult.ERROR(FenceResultCode.Companion.fromContractCode(i6));
        }
        k.j(bundleCall);
        Object stringArrayList = bundleCall.getStringArrayList("registered_context_fences");
        if (stringArrayList == null) {
            stringArrayList = Collections.emptyList();
        }
        k.l(stringArrayList, "list");
        return new ApiResult.SUCCESS(stringArrayList, FenceResultCode.Companion);
    }
}
