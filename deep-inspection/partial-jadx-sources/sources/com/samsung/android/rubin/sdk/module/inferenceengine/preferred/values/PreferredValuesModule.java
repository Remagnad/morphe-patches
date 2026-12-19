package com.samsung.android.rubin.sdk.module.inferenceengine.preferred.values;

import android.content.BroadcastReceiver;
import com.samsung.android.rubin.sdk.common.TpoContext;
import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.module.inferenceengine.preferred.model.PreferredValue;
import java.util.List;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public interface PreferredValuesModule extends UsingUri {
    ApiResult<List<PreferredValue>, CommonCode> getPreferredValues();

    ApiResult<List<PreferredValue>, CommonCode> getPreferredValues(long j10);

    ApiResult<List<PreferredValue>, CommonCode> getPreferredValuesForAllConditions();

    ApiResult<List<PreferredValue>, CommonCode> getPreferredValuesForTimeRange(long j10);

    ApiResult<List<PreferredValue>, CommonCode> getPreferredValuesForTpoContext(TpoContext tpoContext);

    ApiResult<BroadcastReceiver, CommonCode> registerListener(a aVar);
}
