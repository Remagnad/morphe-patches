package com.honeyspace.common.utils;

import android.content.Context;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import dagger.internal.Factory;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class TaskChangerSource_Factory implements Factory<TaskChangerSource> {
    private final Provider<Context> contextProvider;
    private final Provider<GlobalSettingsDataSource> globalSettingsDataSourceProvider;
    private final Provider<CoroutineScope> scopeProvider;
    private final Provider<UserUnlockSource> userUnlockSourceProvider;

    public TaskChangerSource_Factory(Provider<CoroutineScope> provider, Provider<Context> provider2, Provider<GlobalSettingsDataSource> provider3, Provider<UserUnlockSource> provider4) {
        this.scopeProvider = provider;
        this.contextProvider = provider2;
        this.globalSettingsDataSourceProvider = provider3;
        this.userUnlockSourceProvider = provider4;
    }

    public static TaskChangerSource_Factory create(Provider<CoroutineScope> provider, Provider<Context> provider2, Provider<GlobalSettingsDataSource> provider3, Provider<UserUnlockSource> provider4) {
        return new TaskChangerSource_Factory(provider, provider2, provider3, provider4);
    }

    public static TaskChangerSource newInstance(CoroutineScope coroutineScope, Context context, GlobalSettingsDataSource globalSettingsDataSource, UserUnlockSource userUnlockSource) {
        return new TaskChangerSource(coroutineScope, context, globalSettingsDataSource, userUnlockSource);
    }

    @Override // javax.inject.Provider
    public TaskChangerSource get() {
        return newInstance(this.scopeProvider.get(), this.contextProvider.get(), this.globalSettingsDataSourceProvider.get(), this.userUnlockSourceProvider.get());
    }
}
