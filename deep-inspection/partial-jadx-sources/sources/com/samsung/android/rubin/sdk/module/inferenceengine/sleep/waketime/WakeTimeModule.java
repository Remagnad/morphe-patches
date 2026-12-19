package com.samsung.android.rubin.sdk.module.inferenceengine.sleep.waketime;

import android.content.BroadcastReceiver;
import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.module.inferenceengine.sleep.model.WakeTime;
import java.util.List;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public interface WakeTimeModule extends UsingUri {
    ApiResult<List<WakeTime>, CommonCode> getWakeTimes();

    ApiResult<BroadcastReceiver, CommonCode> registerListener(a aVar);
}
