package com.samsung.android.rubin.sdk.module.inferenceengine.apppreference.countryapp;

import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.module.inferenceengine.apppreference.model.CountryApp;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public interface CountryAppModule extends UsingUri {
    ApiResult<List<CountryApp>, CommonCode> getCountryApp();
}
