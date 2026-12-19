package com.samsung.android.rubin.sdk.module.generalcollection.realtime;

import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.module.generalcollection.CollectionResultCode;
import com.samsung.android.rubin.sdk.module.generalcollection.model.SingleCollectionLog;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public interface RealtimeCollection extends UsingUri {
    ApiResult<n, CollectionResultCode> addLog(SingleCollectionLog singleCollectionLog);

    void submitLog();
}
