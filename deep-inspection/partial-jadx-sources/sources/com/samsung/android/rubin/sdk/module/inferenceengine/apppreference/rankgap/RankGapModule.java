package com.samsung.android.rubin.sdk.module.inferenceengine.apppreference.rankgap;

import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.module.inferenceengine.apppreference.model.RankGap;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public interface RankGapModule extends UsingUri {
    ApiResult<List<RankGap>, CommonCode> getRankGap();
}
