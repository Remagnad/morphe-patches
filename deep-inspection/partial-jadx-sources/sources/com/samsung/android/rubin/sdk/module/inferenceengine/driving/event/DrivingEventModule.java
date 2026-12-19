package com.samsung.android.rubin.sdk.module.inferenceengine.driving.event;

import android.content.BroadcastReceiver;
import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.module.inferenceengine.driving.model.DrivingEvent;
import java.util.List;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public interface DrivingEventModule extends UsingUri {
    ApiResult<List<DrivingEvent>, CommonCode> getDrivingEvents();

    ApiResult<List<DrivingEvent>, CommonCode> getDrivingEvents(long j10);

    ApiResult<DrivingEvent, CommonCode> getLastDrivingEvent();

    ApiResult<BroadcastReceiver, CommonCode> registerListener(a aVar);
}
