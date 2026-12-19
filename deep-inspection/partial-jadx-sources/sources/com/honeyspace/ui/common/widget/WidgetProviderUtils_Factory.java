package com.honeyspace.ui.common.widget;

import android.content.Context;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes2.dex */
public final class WidgetProviderUtils_Factory implements Factory<WidgetProviderUtils> {
    private final Provider<Context> contextProvider;
    private final Provider<GlobalSettingsDataSource> globalSettingsDataSourceProvider;
    private final Provider<HoneySystemSource> honeySystemSourceProvider;

    public WidgetProviderUtils_Factory(Provider<HoneySystemSource> provider, Provider<Context> provider2, Provider<GlobalSettingsDataSource> provider3) {
        this.honeySystemSourceProvider = provider;
        this.contextProvider = provider2;
        this.globalSettingsDataSourceProvider = provider3;
    }

    public static WidgetProviderUtils_Factory create(Provider<HoneySystemSource> provider, Provider<Context> provider2, Provider<GlobalSettingsDataSource> provider3) {
        return new WidgetProviderUtils_Factory(provider, provider2, provider3);
    }

    public static WidgetProviderUtils newInstance(HoneySystemSource honeySystemSource, Context context, GlobalSettingsDataSource globalSettingsDataSource) {
        return new WidgetProviderUtils(honeySystemSource, context, globalSettingsDataSource);
    }

    @Override // javax.inject.Provider
    public WidgetProviderUtils get() {
        return newInstance(this.honeySystemSourceProvider.get(), this.contextProvider.get(), this.globalSettingsDataSourceProvider.get());
    }
}
