package com.samsung.android.rubin.sdk.module.inferenceengine.smombie.event;

import android.content.BroadcastReceiver;
import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.module.inferenceengine.smombie.model.SmombieEvent;
import java.util.List;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public interface SmombieEventModule extends UsingUri {
    ApiResult<List<SmombieEvent>, CommonCode> readAllSmombieEvents();

    ApiResult<SmombieEvent, CommonCode> readLastSmombieEvent();

    ApiResult<SmombieEvent, CommonCode> readLastSmombieEventForTpoContextEvent();

    ApiResult<SmombieEvent, CommonCode> readLastWalkingEventForTpoContextEvent();

    ApiResult<SmombieEvent, CommonCode> readSmombieEvent(long j10);

    ApiResult<List<SmombieEvent>, CommonCode> readSmombieEventListByTime(String str);

    ApiResult<BroadcastReceiver, CommonCode> registerListener(a aVar);
}
