package com.samsung.android.rubin.sdk.common.result;

/* JADX INFO: loaded from: classes2.dex */
public interface ApiResultListener<ResponseData, ResultCode> {
    void onError(ApiResult.ERROR<ResponseData, ResultCode> error);

    void onSuccess(ApiResult.SUCCESS<ResponseData, ResultCode> success);
}
