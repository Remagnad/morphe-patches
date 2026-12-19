package com.honeyspace.ui.common.preference;

import com.honeyspace.sdk.source.CommonSettingsDataSource;
import dagger.Binds;
import dagger.Module;
import javax.inject.Singleton;

/* JADX INFO: loaded from: classes2.dex */
@Module
public abstract class CommonSettingsDataSourceModule {
    @Singleton
    @Binds
    public abstract CommonSettingsDataSource bindCommonSettingsDataSource(CommonSettingsDataSourceImpl commonSettingsDataSourceImpl);
}
