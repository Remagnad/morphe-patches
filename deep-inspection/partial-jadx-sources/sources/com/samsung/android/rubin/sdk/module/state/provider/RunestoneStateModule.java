package com.samsung.android.rubin.sdk.module.state.provider;

import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.module.state.model.RunestoneAdditionalState;
import com.samsung.android.rubin.sdk.module.state.model.RunestoneOperationMode;
import com.samsung.android.rubin.sdk.module.state.model.RunestoneState;

/* JADX INFO: loaded from: classes2.dex */
public interface RunestoneStateModule extends UsingUri {
    ApiResult<RunestoneAdditionalState, CommonCode> getAdditionalRunestoneState();

    ApiResult<RunestoneOperationMode, CommonCode> getRunestoneOperationMode();

    ApiResult<RunestoneState, CommonCode> getRunestoneState();

    ApiResult<Boolean, CommonCode> isRunestoneAvailable();
}
