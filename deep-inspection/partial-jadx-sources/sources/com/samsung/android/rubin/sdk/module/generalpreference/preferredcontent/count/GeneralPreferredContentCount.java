package com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.count;

import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.module.generalpreference.GeneralPreferenceResultCode;

/* JADX INFO: loaded from: classes2.dex */
public interface GeneralPreferredContentCount extends UsingUri {
    ApiResult<Integer, GeneralPreferenceResultCode> count();
}
