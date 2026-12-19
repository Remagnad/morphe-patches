package com.honeyspace.common.utils;

import android.content.Context;
import com.honeyspace.sdk.source.DeviceStatusSource;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes.dex */
public final class SupportedGridStyle_Factory implements Factory<SupportedGridStyle> {
    private final Provider<Context> contextProvider;
    private final Provider<CoverSyncHelper> coverSyncHelperProvider;
    private final Provider<DeviceStatusSource> deviceStatusSourceProvider;

    public SupportedGridStyle_Factory(Provider<Context> provider, Provider<CoverSyncHelper> provider2, Provider<DeviceStatusSource> provider3) {
        this.contextProvider = provider;
        this.coverSyncHelperProvider = provider2;
        this.deviceStatusSourceProvider = provider3;
    }

    public static SupportedGridStyle_Factory create(Provider<Context> provider, Provider<CoverSyncHelper> provider2, Provider<DeviceStatusSource> provider3) {
        return new SupportedGridStyle_Factory(provider, provider2, provider3);
    }

    public static SupportedGridStyle newInstance(Context context, CoverSyncHelper coverSyncHelper, DeviceStatusSource deviceStatusSource) {
        return new SupportedGridStyle(context, coverSyncHelper, deviceStatusSource);
    }

    @Override // javax.inject.Provider
    public SupportedGridStyle get() {
        return newInstance(this.contextProvider.get(), this.coverSyncHelperProvider.get(), this.deviceStatusSourceProvider.get());
    }
}
