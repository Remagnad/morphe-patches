package com.samsung.android.rubin.sdk.module.inferenceengine.preferred.setting;

import android.content.BroadcastReceiver;
import com.samsung.android.rubin.sdk.common.TpoContext;
import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.module.inferenceengine.preferred.model.PreferredSetting;
import java.util.List;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public interface PreferredSettingModule extends UsingUri {
    ApiResult<List<PreferredSetting>, CommonCode> getPreferredSetting();

    ApiResult<List<PreferredSetting>, CommonCode> getPreferredSetting(long j10);

    ApiResult<List<PreferredSetting>, CommonCode> getPreferredSettingForAllConditions();

    ApiResult<List<PreferredSetting>, CommonCode> getPreferredSettingForTimeRange(long j10);

    ApiResult<List<PreferredSetting>, CommonCode> getPreferredSettingForTpoContext(TpoContext tpoContext);

    ApiResult<BroadcastReceiver, CommonCode> registerListener(a aVar);
}
