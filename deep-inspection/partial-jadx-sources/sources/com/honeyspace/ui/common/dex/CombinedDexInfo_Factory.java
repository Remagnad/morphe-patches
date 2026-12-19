package com.honeyspace.ui.common.dex;

import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.utils.DisplayHelper;
import com.honeyspace.sdk.HoneySharedData;
import dagger.internal.Factory;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class CombinedDexInfo_Factory implements Factory<CombinedDexInfo> {
    private final Provider<DisplayHelper> displayHelperProvider;
    private final Provider<HoneySharedData> honeySharedDataProvider;
    private final Provider<CoroutineScope> scopeProvider;
    private final Provider<HoneySpaceInfo> spaceInfoProvider;

    public CombinedDexInfo_Factory(Provider<HoneySpaceInfo> provider, Provider<HoneySharedData> provider2, Provider<CoroutineScope> provider3, Provider<DisplayHelper> provider4) {
        this.spaceInfoProvider = provider;
        this.honeySharedDataProvider = provider2;
        this.scopeProvider = provider3;
        this.displayHelperProvider = provider4;
    }

    public static CombinedDexInfo_Factory create(Provider<HoneySpaceInfo> provider, Provider<HoneySharedData> provider2, Provider<CoroutineScope> provider3, Provider<DisplayHelper> provider4) {
        return new CombinedDexInfo_Factory(provider, provider2, provider3, provider4);
    }

    public static CombinedDexInfo newInstance(HoneySpaceInfo honeySpaceInfo, HoneySharedData honeySharedData, CoroutineScope coroutineScope, DisplayHelper displayHelper) {
        return new CombinedDexInfo(honeySpaceInfo, honeySharedData, coroutineScope, displayHelper);
    }

    @Override // javax.inject.Provider
    public CombinedDexInfo get() {
        return newInstance(this.spaceInfoProvider.get(), this.honeySharedDataProvider.get(), this.scopeProvider.get(), this.displayHelperProvider.get());
    }
}
