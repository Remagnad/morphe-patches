package com.samsung.android.rubin.sdk.module.inferenceengine.searchrecommend.settings;

import com.samsung.android.rubin.sdk.common.UsingUri;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.module.inferenceengine.searchrecommend.model.SettingsMenu;

/* JADX INFO: loaded from: classes2.dex */
public interface SettingsModule extends UsingUri {
    ApiResult<SettingsMenu, CommonCode> getGlobalMenus();

    ApiResult<SettingsMenu, CommonCode> getPersonalMenus();
}
