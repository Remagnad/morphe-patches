package com.samsung.android.rubin.sdk.module.inferenceengine.preferred.places;

import android.content.BroadcastReceiver;
import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.module.inferenceengine.preferred.model.PreferredPlace;
import java.util.List;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public interface PreferredPlacesModule extends UsingUri {
    ApiResult<List<PreferredPlace>, CommonCode> getPreferredPlaces();

    ApiResult<List<PreferredPlace>, CommonCode> getPreferredPlacesForAllConditions();

    ApiResult<List<PreferredPlace>, CommonCode> getPreferredPlacesForTimeRange(long j10);

    ApiResult<List<PreferredPlace>, CommonCode> getPreferredPlacesForTimeRangeWithWeekType(long j10);

    ApiResult<BroadcastReceiver, CommonCode> registerListener(a aVar);
}
