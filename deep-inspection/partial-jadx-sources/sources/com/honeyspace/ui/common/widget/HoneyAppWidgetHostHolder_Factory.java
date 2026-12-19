package com.honeyspace.ui.common.widget;

import android.content.Context;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.transition.WidgetInteraction;
import dagger.internal.Factory;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class HoneyAppWidgetHostHolder_Factory implements Factory<HoneyAppWidgetHostHolder> {
    private final Provider<Context> contextProvider;
    private final Provider<CoverSyncHelper> coverSyncHelperProvider;
    private final Provider<DeviceStatusSource> deviceStatusSourceProvider;
    private final Provider<HoneySystemSource> honeySystemSourceProvider;
    private final Provider<PreferenceDataSource> preferenceDataSourceProvider;
    private final Provider<CoroutineScope> scopeProvider;
    private final Provider<WidgetInteraction> widgetInteractionProvider;

    public HoneyAppWidgetHostHolder_Factory(Provider<Context> provider, Provider<CoroutineScope> provider2, Provider<WidgetInteraction> provider3, Provider<PreferenceDataSource> provider4, Provider<CoverSyncHelper> provider5, Provider<DeviceStatusSource> provider6, Provider<HoneySystemSource> provider7) {
        this.contextProvider = provider;
        this.scopeProvider = provider2;
        this.widgetInteractionProvider = provider3;
        this.preferenceDataSourceProvider = provider4;
        this.coverSyncHelperProvider = provider5;
        this.deviceStatusSourceProvider = provider6;
        this.honeySystemSourceProvider = provider7;
    }

    public static HoneyAppWidgetHostHolder_Factory create(Provider<Context> provider, Provider<CoroutineScope> provider2, Provider<WidgetInteraction> provider3, Provider<PreferenceDataSource> provider4, Provider<CoverSyncHelper> provider5, Provider<DeviceStatusSource> provider6, Provider<HoneySystemSource> provider7) {
        return new HoneyAppWidgetHostHolder_Factory(provider, provider2, provider3, provider4, provider5, provider6, provider7);
    }

    public static HoneyAppWidgetHostHolder newInstance(Context context, CoroutineScope coroutineScope, WidgetInteraction widgetInteraction, PreferenceDataSource preferenceDataSource, CoverSyncHelper coverSyncHelper, DeviceStatusSource deviceStatusSource, HoneySystemSource honeySystemSource) {
        return new HoneyAppWidgetHostHolder(context, coroutineScope, widgetInteraction, preferenceDataSource, coverSyncHelper, deviceStatusSource, honeySystemSource);
    }

    @Override // javax.inject.Provider
    public HoneyAppWidgetHostHolder get() {
        return newInstance(this.contextProvider.get(), this.scopeProvider.get(), this.widgetInteractionProvider.get(), this.preferenceDataSourceProvider.get(), this.coverSyncHelperProvider.get(), this.deviceStatusSourceProvider.get(), this.honeySystemSourceProvider.get());
    }
}
