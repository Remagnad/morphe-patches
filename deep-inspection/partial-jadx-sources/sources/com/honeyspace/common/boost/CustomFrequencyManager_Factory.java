package com.honeyspace.common.boost;

import android.content.Context;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes.dex */
public final class CustomFrequencyManager_Factory implements Factory<CustomFrequencyManager> {
    private final Provider<Context> contextProvider;

    public CustomFrequencyManager_Factory(Provider<Context> provider) {
        this.contextProvider = provider;
    }

    public static CustomFrequencyManager_Factory create(Provider<Context> provider) {
        return new CustomFrequencyManager_Factory(provider);
    }

    public static CustomFrequencyManager newInstance(Context context) {
        return new CustomFrequencyManager(context);
    }

    @Override // javax.inject.Provider
    public CustomFrequencyManager get() {
        return newInstance(this.contextProvider.get());
    }
}
