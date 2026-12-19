package com.honeyspace.ui.common.taskbar;

import android.content.Context;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.NavigationModeSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import dagger.internal.Factory;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class HotseatAndTaskbarSALoggingHelper_Factory implements Factory<HotseatAndTaskbarSALoggingHelper> {
    private final Provider<Context> applicationContextProvider;
    private final Provider<GlobalSettingsDataSource> globalSettingsDataSourceProvider;
    private final Provider<HoneySharedData> honeySharedDataProvider;
    private final Provider<CoroutineScope> honeySpaceScopeProvider;
    private final Provider<CoroutineDispatcher> ioDispatcherProvider;
    private final Provider<NavigationModeSource> navigationModeSourceProvider;
    private final Provider<SALogging> saLoggingProvider;

    public HotseatAndTaskbarSALoggingHelper_Factory(Provider<Context> provider, Provider<CoroutineScope> provider2, Provider<CoroutineDispatcher> provider3, Provider<SALogging> provider4, Provider<GlobalSettingsDataSource> provider5, Provider<HoneySharedData> provider6, Provider<NavigationModeSource> provider7) {
        this.applicationContextProvider = provider;
        this.honeySpaceScopeProvider = provider2;
        this.ioDispatcherProvider = provider3;
        this.saLoggingProvider = provider4;
        this.globalSettingsDataSourceProvider = provider5;
        this.honeySharedDataProvider = provider6;
        this.navigationModeSourceProvider = provider7;
    }

    public static HotseatAndTaskbarSALoggingHelper_Factory create(Provider<Context> provider, Provider<CoroutineScope> provider2, Provider<CoroutineDispatcher> provider3, Provider<SALogging> provider4, Provider<GlobalSettingsDataSource> provider5, Provider<HoneySharedData> provider6, Provider<NavigationModeSource> provider7) {
        return new HotseatAndTaskbarSALoggingHelper_Factory(provider, provider2, provider3, provider4, provider5, provider6, provider7);
    }

    public static HotseatAndTaskbarSALoggingHelper newInstance(Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, SALogging sALogging, GlobalSettingsDataSource globalSettingsDataSource, HoneySharedData honeySharedData, NavigationModeSource navigationModeSource) {
        return new HotseatAndTaskbarSALoggingHelper(context, coroutineScope, coroutineDispatcher, sALogging, globalSettingsDataSource, honeySharedData, navigationModeSource);
    }

    @Override // javax.inject.Provider
    public HotseatAndTaskbarSALoggingHelper get() {
        return newInstance(this.applicationContextProvider.get(), this.honeySpaceScopeProvider.get(), this.ioDispatcherProvider.get(), this.saLoggingProvider.get(), this.globalSettingsDataSourceProvider.get(), this.honeySharedDataProvider.get(), this.navigationModeSourceProvider.get());
    }
}
