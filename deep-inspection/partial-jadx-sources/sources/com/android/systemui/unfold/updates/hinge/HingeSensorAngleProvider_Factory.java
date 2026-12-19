package com.android.systemui.unfold.updates.hinge;

import android.hardware.SensorManager;
import dagger.internal.Factory;
import java.util.concurrent.Executor;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes.dex */
public final class HingeSensorAngleProvider_Factory implements Factory<HingeSensorAngleProvider> {
    private final Provider<SensorManager> sensorManagerProvider;
    private final Provider<Executor> singleThreadBgExecutorProvider;

    public HingeSensorAngleProvider_Factory(Provider<SensorManager> provider, Provider<Executor> provider2) {
        this.sensorManagerProvider = provider;
        this.singleThreadBgExecutorProvider = provider2;
    }

    public static HingeSensorAngleProvider_Factory create(Provider<SensorManager> provider, Provider<Executor> provider2) {
        return new HingeSensorAngleProvider_Factory(provider, provider2);
    }

    public static HingeSensorAngleProvider newInstance(SensorManager sensorManager, Executor executor) {
        return new HingeSensorAngleProvider(sensorManager, executor);
    }

    @Override // javax.inject.Provider
    public HingeSensorAngleProvider get() {
        return newInstance(this.sensorManagerProvider.get(), this.singleThreadBgExecutorProvider.get());
    }
}
