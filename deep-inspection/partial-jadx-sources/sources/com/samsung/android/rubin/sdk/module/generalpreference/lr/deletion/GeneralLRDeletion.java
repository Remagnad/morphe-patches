package com.samsung.android.rubin.sdk.module.generalpreference.lr.deletion;

import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.module.generalpreference.GeneralPreferenceResultCode;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public interface GeneralLRDeletion extends UsingUri {
    ApiResult<n, GeneralPreferenceResultCode> delete();
}
