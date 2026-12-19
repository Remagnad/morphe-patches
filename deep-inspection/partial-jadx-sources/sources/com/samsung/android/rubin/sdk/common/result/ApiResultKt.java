package com.samsung.android.rubin.sdk.common.result;

import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class ApiResultKt {
    public static final <ResponseData, ResultCode> ApiResult.ERROR<ResponseData, ResultCode> notSupportedError(RunestoneApiResultCode<ResultCode> runestoneApiResultCode) {
        k.m(runestoneApiResultCode, "targetCode");
        return new ApiResult.ERROR<>(runestoneApiResultCode.getResultNotSupportedRunestoneVersion());
    }
}
