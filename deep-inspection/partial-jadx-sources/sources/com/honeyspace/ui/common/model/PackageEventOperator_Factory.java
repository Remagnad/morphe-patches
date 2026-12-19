package com.honeyspace.ui.common.model;

import android.content.Context;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.source.AppTimerDataSource;
import com.honeyspace.sdk.source.BadgeDataSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import dagger.internal.Factory;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class PackageEventOperator_Factory<T> implements Factory<PackageEventOperator<T>> {
    private final Provider<AppTimerDataSource> appTimerDataSourceProvider;
    private final Provider<BadgeDataSource> badgeDataSourceProvider;
    private final Provider<Context> contextProvider;
    private final Provider<CoroutineDispatcher> defaultDispatcherProvider;
    private final Provider<GlobalSettingsDataSource> globalSettingsDataSourceProvider;
    private final Provider<HoneyDataSource> honeyDataSourceProvider;
    private final Provider<HoneySpacePackageSource> honeySpacePackageSourceProvider;
    private final Provider<CoroutineDispatcher> mainDispatcherProvider;
    private final Provider<CoroutineScope> scopeProvider;
    private final Provider<ShortcutDataSource> shortcutDataSourceProvider;
    private final Provider<HoneySpaceInfo> spaceInfoProvider;
    private final Provider<HoneySystemSource> systemSourceProvider;

    public PackageEventOperator_Factory(Provider<Context> provider, Provider<HoneySystemSource> provider2, Provider<HoneySpacePackageSource> provider3, Provider<BadgeDataSource> provider4, Provider<AppTimerDataSource> provider5, Provider<CoroutineDispatcher> provider6, Provider<CoroutineScope> provider7, Provider<ShortcutDataSource> provider8, Provider<CoroutineDispatcher> provider9, Provider<GlobalSettingsDataSource> provider10, Provider<HoneyDataSource> provider11, Provider<HoneySpaceInfo> provider12) {
        this.contextProvider = provider;
        this.systemSourceProvider = provider2;
        this.honeySpacePackageSourceProvider = provider3;
        this.badgeDataSourceProvider = provider4;
        this.appTimerDataSourceProvider = provider5;
        this.mainDispatcherProvider = provider6;
        this.scopeProvider = provider7;
        this.shortcutDataSourceProvider = provider8;
        this.defaultDispatcherProvider = provider9;
        this.globalSettingsDataSourceProvider = provider10;
        this.honeyDataSourceProvider = provider11;
        this.spaceInfoProvider = provider12;
    }

    public static <T> PackageEventOperator_Factory<T> create(Provider<Context> provider, Provider<HoneySystemSource> provider2, Provider<HoneySpacePackageSource> provider3, Provider<BadgeDataSource> provider4, Provider<AppTimerDataSource> provider5, Provider<CoroutineDispatcher> provider6, Provider<CoroutineScope> provider7, Provider<ShortcutDataSource> provider8, Provider<CoroutineDispatcher> provider9, Provider<GlobalSettingsDataSource> provider10, Provider<HoneyDataSource> provider11, Provider<HoneySpaceInfo> provider12) {
        return new PackageEventOperator_Factory<>(provider, provider2, provider3, provider4, provider5, provider6, provider7, provider8, provider9, provider10, provider11, provider12);
    }

    public static <T> PackageEventOperator<T> newInstance(Context context, HoneySystemSource honeySystemSource, HoneySpacePackageSource honeySpacePackageSource, BadgeDataSource badgeDataSource, AppTimerDataSource appTimerDataSource, CoroutineDispatcher coroutineDispatcher, CoroutineScope coroutineScope, ShortcutDataSource shortcutDataSource, CoroutineDispatcher coroutineDispatcher2, GlobalSettingsDataSource globalSettingsDataSource, HoneyDataSource honeyDataSource, HoneySpaceInfo honeySpaceInfo) {
        return new PackageEventOperator<>(context, honeySystemSource, honeySpacePackageSource, badgeDataSource, appTimerDataSource, coroutineDispatcher, coroutineScope, shortcutDataSource, coroutineDispatcher2, globalSettingsDataSource, honeyDataSource, honeySpaceInfo);
    }

    @Override // javax.inject.Provider
    public PackageEventOperator<T> get() {
        return newInstance(this.contextProvider.get(), this.systemSourceProvider.get(), this.honeySpacePackageSourceProvider.get(), this.badgeDataSourceProvider.get(), this.appTimerDataSourceProvider.get(), this.mainDispatcherProvider.get(), this.scopeProvider.get(), this.shortcutDataSourceProvider.get(), this.defaultDispatcherProvider.get(), this.globalSettingsDataSourceProvider.get(), this.honeyDataSourceProvider.get(), this.spaceInfoProvider.get());
    }
}
