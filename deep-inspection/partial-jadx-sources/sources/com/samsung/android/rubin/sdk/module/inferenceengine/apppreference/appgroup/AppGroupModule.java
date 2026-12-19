package com.samsung.android.rubin.sdk.module.inferenceengine.apppreference.appgroup;

import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.module.inferenceengine.apppreference.model.AppGroup;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public interface AppGroupModule extends UsingUri {
    ApiResult<List<AppGroup>, CommonCode> getAppGroup();

    ApiResult<List<AppGroup>, CommonCode> getAppGroupByPackageName(String str);
}
