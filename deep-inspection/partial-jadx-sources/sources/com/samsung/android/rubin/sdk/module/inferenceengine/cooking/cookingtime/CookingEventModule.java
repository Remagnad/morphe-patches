package com.samsung.android.rubin.sdk.module.inferenceengine.cooking.cookingtime;

import android.content.BroadcastReceiver;
import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.module.inferenceengine.cooking.model.CookingEvent;
import java.util.List;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public interface CookingEventModule extends UsingUri {
    ApiResult<List<CookingEvent>, CommonCode> getCookingEvents();

    ApiResult<List<CookingEvent>, CommonCode> getCookingEvents(long j10, long j11);

    ApiResult<BroadcastReceiver, CommonCode> registerListener(a aVar);
}
