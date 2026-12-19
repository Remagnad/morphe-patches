package com.samsung.android.rubin.sdk.module.inferenceengine.trip.event;

import android.content.BroadcastReceiver;
import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.module.inferenceengine.trip.model.TripEvent;
import com.samsung.android.rubin.sdk.module.inferenceengine.trip.model.TripLocation;
import java.util.List;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public interface TripEventModule extends UsingUri {
    ApiResult<TripEvent, CommonCode> getLastTripEvent();

    ApiResult<List<TripEvent>, CommonCode> getTripEvents();

    ApiResult<List<TripEvent>, CommonCode> getTripEvents(long j10);

    ApiResult<List<TripLocation>, CommonCode> getTripLocations(long j10);

    ApiResult<BroadcastReceiver, CommonCode> registerListener(a aVar);
}
