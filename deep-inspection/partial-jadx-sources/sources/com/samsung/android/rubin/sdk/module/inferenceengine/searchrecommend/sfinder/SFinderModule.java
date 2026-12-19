package com.samsung.android.rubin.sdk.module.inferenceengine.searchrecommend.sfinder;

import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.module.inferenceengine.searchrecommend.model.SFinderCategory;

/* JADX INFO: loaded from: classes2.dex */
public interface SFinderModule extends UsingUri {
    ApiResult<SFinderCategory, CommonCode> getSFinderCategories(String str);
}
