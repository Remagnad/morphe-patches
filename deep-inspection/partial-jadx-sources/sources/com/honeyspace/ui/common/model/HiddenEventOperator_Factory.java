package com.honeyspace.ui.common.model;

import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes2.dex */
public final class HiddenEventOperator_Factory<T> implements Factory<HiddenEventOperator<T>> {
    private final Provider<AppItemCreator> appItemCreatorProvider;
    private final Provider<CoverSyncHelper> coverSyncHelperProvider;
    private final Provider<HoneyDataSource> honeyDataSourceProvider;
    private final Provider<HoneySpacePackageSource> honeySpacePackageSourceProvider;

    public HiddenEventOperator_Factory(Provider<HoneyDataSource> provider, Provider<HoneySpacePackageSource> provider2, Provider<AppItemCreator> provider3, Provider<CoverSyncHelper> provider4) {
        this.honeyDataSourceProvider = provider;
        this.honeySpacePackageSourceProvider = provider2;
        this.appItemCreatorProvider = provider3;
        this.coverSyncHelperProvider = provider4;
    }

    public static <T> HiddenEventOperator_Factory<T> create(Provider<HoneyDataSource> provider, Provider<HoneySpacePackageSource> provider2, Provider<AppItemCreator> provider3, Provider<CoverSyncHelper> provider4) {
        return new HiddenEventOperator_Factory<>(provider, provider2, provider3, provider4);
    }

    public static <T> HiddenEventOperator<T> newInstance(HoneyDataSource honeyDataSource, HoneySpacePackageSource honeySpacePackageSource, AppItemCreator appItemCreator, CoverSyncHelper coverSyncHelper) {
        return new HiddenEventOperator<>(honeyDataSource, honeySpacePackageSource, appItemCreator, coverSyncHelper);
    }

    @Override // javax.inject.Provider
    public HiddenEventOperator<T> get() {
        return newInstance(this.honeyDataSourceProvider.get(), this.honeySpacePackageSourceProvider.get(), this.appItemCreatorProvider.get(), this.coverSyncHelperProvider.get());
    }
}
