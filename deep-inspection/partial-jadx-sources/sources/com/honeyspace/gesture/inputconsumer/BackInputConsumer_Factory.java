package com.honeyspace.gesture.inputconsumer;

import com.honeyspace.gesture.region.RegionManager;
import com.honeyspace.gesture.utils.Vibrator;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes.dex */
public final class BackInputConsumer_Factory implements Factory<BackInputConsumer> {
    private final Provider<RegionManager> regionManagerProvider;
    private final Provider<Vibrator> vibratorProvider;

    public BackInputConsumer_Factory(Provider<RegionManager> provider, Provider<Vibrator> provider2) {
        this.regionManagerProvider = provider;
        this.vibratorProvider = provider2;
    }

    public static BackInputConsumer_Factory create(Provider<RegionManager> provider, Provider<Vibrator> provider2) {
        return new BackInputConsumer_Factory(provider, provider2);
    }

    public static BackInputConsumer newInstance(RegionManager regionManager, Vibrator vibrator) {
        return new BackInputConsumer(regionManager, vibrator);
    }

    @Override // javax.inject.Provider
    public BackInputConsumer get() {
        return newInstance(this.regionManagerProvider.get(), this.vibratorProvider.get());
    }
}
