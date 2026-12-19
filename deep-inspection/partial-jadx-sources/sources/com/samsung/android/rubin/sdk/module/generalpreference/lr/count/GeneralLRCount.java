package com.samsung.android.rubin.sdk.module.generalpreference.lr.count;

import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.module.generalpreference.GeneralPreferenceResultCode;

/* JADX INFO: loaded from: classes2.dex */
public interface GeneralLRCount extends UsingUri {
    ApiResult<Integer, GeneralPreferenceResultCode> count();
}
