package com.samsung.android.rubin.sdk.module.fence.information;

import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.module.fence.FenceResultCode;
import com.samsung.android.rubin.sdk.module.fence.model.ContextFenceStatus;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public interface ContextFenceInformation {
    ApiResult<ContextFenceStatus, FenceResultCode> getContextFenceStatus(String str);

    ApiResult<List<String>, FenceResultCode> getRegisteredContextFences();
}
