package com.samsung.android.rubin.sdk.module.inferenceengine.preferred.webs;

import android.content.BroadcastReceiver;
import com.samsung.android.rubin.sdk.common.TpoContext;
import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.module.inferenceengine.preferred.model.PreferredWeb;
import java.util.List;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public interface PreferredWebsModule extends UsingUri {
    ApiResult<List<PreferredWeb>, CommonCode> getPreferredDomains();

    ApiResult<List<PreferredWeb>, CommonCode> getPreferredDomainsForAllConditions();

    ApiResult<List<PreferredWeb>, CommonCode> getPreferredDomainsForTimeRange(long j10);

    ApiResult<List<PreferredWeb>, CommonCode> getPreferredDomainsForTpoContext(TpoContext tpoContext);

    ApiResult<List<PreferredWeb>, CommonCode> getPreferredWebs();

    ApiResult<List<PreferredWeb>, CommonCode> getPreferredWebs(long j10);

    ApiResult<List<PreferredWeb>, CommonCode> getPreferredWebsForAllConditions();

    ApiResult<List<PreferredWeb>, CommonCode> getPreferredWebsForMostVisit();

    ApiResult<List<PreferredWeb>, CommonCode> getPreferredWebsForTimeRange(long j10);

    ApiResult<List<PreferredWeb>, CommonCode> getPreferredWebsForTpoContext(TpoContext tpoContext);

    ApiResult<BroadcastReceiver, CommonCode> registerListener(a aVar);
}
