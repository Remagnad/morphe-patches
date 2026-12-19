package com.honeyspace.common.di;

import dagger.internal.Factory;
import dagger.internal.Preconditions;
import kotlinx.coroutines.ExecutorCoroutineDispatcher;

/* JADX INFO: loaded from: classes.dex */
public final class ApplicationScopeModule_ProvideApplicationSingleDispatcherFactory implements Factory<ExecutorCoroutineDispatcher> {
    private final ApplicationScopeModule module;

    public ApplicationScopeModule_ProvideApplicationSingleDispatcherFactory(ApplicationScopeModule applicationScopeModule) {
        this.module = applicationScopeModule;
    }

    public static ApplicationScopeModule_ProvideApplicationSingleDispatcherFactory create(ApplicationScopeModule applicationScopeModule) {
        return new ApplicationScopeModule_ProvideApplicationSingleDispatcherFactory(applicationScopeModule);
    }

    public static ExecutorCoroutineDispatcher provideApplicationSingleDispatcher(ApplicationScopeModule applicationScopeModule) {
        return (ExecutorCoroutineDispatcher) Preconditions.checkNotNullFromProvides(applicationScopeModule.provideApplicationSingleDispatcher());
    }

    @Override // javax.inject.Provider
    public ExecutorCoroutineDispatcher get() {
        return provideApplicationSingleDispatcher(this.module);
    }
}
