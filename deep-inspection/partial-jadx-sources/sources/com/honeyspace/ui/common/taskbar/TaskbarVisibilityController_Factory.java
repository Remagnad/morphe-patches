package com.honeyspace.ui.common.taskbar;

import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import dagger.internal.Factory;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.ExecutorCoroutineDispatcher;

/* JADX INFO: loaded from: classes2.dex */
public final class TaskbarVisibilityController_Factory implements Factory<TaskbarVisibilityController> {
    private final Provider<CombinedDexInfo> combinedDexInfoProvider;
    private final Provider<DeviceStatusSource> deviceStatusSourceProvider;
    private final Provider<GlobalSettingsDataSource> globalSettingsDataSourceProvider;
    private final Provider<HoneySharedData> honeySharedDataProvider;
    private final Provider<CoroutineScope> honeySpaceScopeProvider;
    private final Provider<ExecutorCoroutineDispatcher> honeySpaceSingleDispatcherProvider;
    private final Provider<HoneySystemController> honeySystemControllerProvider;

    public TaskbarVisibilityController_Factory(Provider<CoroutineScope> provider, Provider<ExecutorCoroutineDispatcher> provider2, Provider<GlobalSettingsDataSource> provider3, Provider<DeviceStatusSource> provider4, Provider<HoneySystemController> provider5, Provider<HoneySharedData> provider6, Provider<CombinedDexInfo> provider7) {
        this.honeySpaceScopeProvider = provider;
        this.honeySpaceSingleDispatcherProvider = provider2;
        this.globalSettingsDataSourceProvider = provider3;
        this.deviceStatusSourceProvider = provider4;
        this.honeySystemControllerProvider = provider5;
        this.honeySharedDataProvider = provider6;
        this.combinedDexInfoProvider = provider7;
    }

    public static TaskbarVisibilityController_Factory create(Provider<CoroutineScope> provider, Provider<ExecutorCoroutineDispatcher> provider2, Provider<GlobalSettingsDataSource> provider3, Provider<DeviceStatusSource> provider4, Provider<HoneySystemController> provider5, Provider<HoneySharedData> provider6, Provider<CombinedDexInfo> provider7) {
        return new TaskbarVisibilityController_Factory(provider, provider2, provider3, provider4, provider5, provider6, provider7);
    }

    public static TaskbarVisibilityController newInstance(CoroutineScope coroutineScope, ExecutorCoroutineDispatcher executorCoroutineDispatcher, GlobalSettingsDataSource globalSettingsDataSource, DeviceStatusSource deviceStatusSource, HoneySystemController honeySystemController, HoneySharedData honeySharedData, CombinedDexInfo combinedDexInfo) {
        return new TaskbarVisibilityController(coroutineScope, executorCoroutineDispatcher, globalSettingsDataSource, deviceStatusSource, honeySystemController, honeySharedData, combinedDexInfo);
    }

    @Override // javax.inject.Provider
    public TaskbarVisibilityController get() {
        return newInstance(this.honeySpaceScopeProvider.get(), this.honeySpaceSingleDispatcherProvider.get(), this.globalSettingsDataSourceProvider.get(), this.deviceStatusSourceProvider.get(), this.honeySystemControllerProvider.get(), this.honeySharedDataProvider.get(), this.combinedDexInfoProvider.get());
    }
}
