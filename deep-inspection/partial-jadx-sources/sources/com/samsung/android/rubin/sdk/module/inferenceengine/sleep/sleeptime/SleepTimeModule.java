package com.samsung.android.rubin.sdk.module.inferenceengine.sleep.sleeptime;

import android.content.BroadcastReceiver;
import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.module.inferenceengine.sleep.model.SleepTime;
import java.util.List;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public interface SleepTimeModule extends UsingUri {
    ApiResult<List<SleepTime>, CommonCode> getSleepTimes();

    ApiResult<BroadcastReceiver, CommonCode> registerListener(a aVar);
}
