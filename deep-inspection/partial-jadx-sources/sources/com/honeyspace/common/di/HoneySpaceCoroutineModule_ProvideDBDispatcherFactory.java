package com.honeyspace.common.di;

import dagger.internal.Factory;
import dagger.internal.Preconditions;
import kotlinx.coroutines.ExecutorCoroutineDispatcher;

/* JADX INFO: loaded from: classes.dex */
public final class HoneySpaceCoroutineModule_ProvideDBDispatcherFactory implements Factory<ExecutorCoroutineDispatcher> {
    private final HoneySpaceCoroutineModule module;

    public HoneySpaceCoroutineModule_ProvideDBDispatcherFactory(HoneySpaceCoroutineModule honeySpaceCoroutineModule) {
        this.module = honeySpaceCoroutineModule;
    }

    public static HoneySpaceCoroutineModule_ProvideDBDispatcherFactory create(HoneySpaceCoroutineModule honeySpaceCoroutineModule) {
        return new HoneySpaceCoroutineModule_ProvideDBDispatcherFactory(honeySpaceCoroutineModule);
    }

    public static ExecutorCoroutineDispatcher provideDBDispatcher(HoneySpaceCoroutineModule honeySpaceCoroutineModule) {
        return (ExecutorCoroutineDispatcher) Preconditions.checkNotNullFromProvides(honeySpaceCoroutineModule.provideDBDispatcher());
    }

    @Override // javax.inject.Provider
    public ExecutorCoroutineDispatcher get() {
        return provideDBDispatcher(this.module);
    }
}
