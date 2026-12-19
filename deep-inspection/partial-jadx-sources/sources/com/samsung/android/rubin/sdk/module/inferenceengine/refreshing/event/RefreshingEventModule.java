package com.samsung.android.rubin.sdk.module.inferenceengine.refreshing.event;

import android.content.BroadcastReceiver;
import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.module.inferenceengine.refreshing.model.RefreshingCategory;
import com.samsung.android.rubin.sdk.module.inferenceengine.refreshing.model.RefreshingEvent;
import com.samsung.android.rubin.sdk.module.inferenceengine.refreshing.model.SpecificRefreshingEvent;
import java.util.List;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public interface RefreshingEventModule extends UsingUri {
    ApiResult<List<RefreshingEvent>, CommonCode> getRefreshingEvents();

    ApiResult<List<RefreshingEvent>, CommonCode> getRefreshingEvents(long j10);

    ApiResult<List<SpecificRefreshingEvent>, CommonCode> getSpecificRefreshingEvents();

    ApiResult<List<SpecificRefreshingEvent>, CommonCode> getSpecificRefreshingEvents(long j10);

    ApiResult<List<SpecificRefreshingEvent>, CommonCode> getSpecificRefreshingEventsByCategory(RefreshingCategory refreshingCategory);

    ApiResult<BroadcastReceiver, CommonCode> registerListener(a aVar);
}
