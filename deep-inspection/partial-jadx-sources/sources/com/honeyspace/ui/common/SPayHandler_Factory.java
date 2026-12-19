package com.honeyspace.ui.common;

import android.content.Context;
import com.honeyspace.sdk.HoneyScreenManager;
import dagger.internal.Factory;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class SPayHandler_Factory implements Factory<SPayHandler> {
    private final Provider<Context> contextProvider;
    private final Provider<CoroutineDispatcher> defaultDispatcherProvider;
    private final Provider<HoneyScreenManager> honeyScreenManagerProvider;
    private final Provider<CoroutineScope> scopeProvider;

    public SPayHandler_Factory(Provider<Context> provider, Provider<CoroutineScope> provider2, Provider<CoroutineDispatcher> provider3, Provider<HoneyScreenManager> provider4) {
        this.contextProvider = provider;
        this.scopeProvider = provider2;
        this.defaultDispatcherProvider = provider3;
        this.honeyScreenManagerProvider = provider4;
    }

    public static SPayHandler_Factory create(Provider<Context> provider, Provider<CoroutineScope> provider2, Provider<CoroutineDispatcher> provider3, Provider<HoneyScreenManager> provider4) {
        return new SPayHandler_Factory(provider, provider2, provider3, provider4);
    }

    public static SPayHandler newInstance(Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, HoneyScreenManager honeyScreenManager) {
        return new SPayHandler(context, coroutineScope, coroutineDispatcher, honeyScreenManager);
    }

    @Override // javax.inject.Provider
    public SPayHandler get() {
        return newInstance(this.contextProvider.get(), this.scopeProvider.get(), this.defaultDispatcherProvider.get(), this.honeyScreenManagerProvider.get());
    }
}
