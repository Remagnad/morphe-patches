package com.honeyspace.ui.common.intelligentPlatform;

import android.content.Context;
import dagger.internal.Factory;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class IntelligentPlatformManager_Factory implements Factory<IntelligentPlatformManager> {
    private final Provider<Context> contextProvider;
    private final Provider<CoroutineDispatcher> defaultDispatcherProvider;
    private final Provider<CoroutineScope> scopeProvider;

    public IntelligentPlatformManager_Factory(Provider<Context> provider, Provider<CoroutineScope> provider2, Provider<CoroutineDispatcher> provider3) {
        this.contextProvider = provider;
        this.scopeProvider = provider2;
        this.defaultDispatcherProvider = provider3;
    }

    public static IntelligentPlatformManager_Factory create(Provider<Context> provider, Provider<CoroutineScope> provider2, Provider<CoroutineDispatcher> provider3) {
        return new IntelligentPlatformManager_Factory(provider, provider2, provider3);
    }

    public static IntelligentPlatformManager newInstance(Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher) {
        return new IntelligentPlatformManager(context, coroutineScope, coroutineDispatcher);
    }

    @Override // javax.inject.Provider
    public IntelligentPlatformManager get() {
        return newInstance(this.contextProvider.get(), this.scopeProvider.get(), this.defaultDispatcherProvider.get());
    }
}
