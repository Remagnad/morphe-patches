package com.honeyspace.common.di;

import dagger.Module;
import dagger.Provides;
import gi.k;
import javax.inject.Singleton;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.ExecutorCoroutineDispatcher;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import kotlinx.coroutines.ThreadPoolDispatcherKt;

/* JADX INFO: loaded from: classes.dex */
@Module
public final class ApplicationScopeModule {
    @Provides
    @Singleton
    public final CoroutineScope provideApplicationScope(CoroutineDispatcher coroutineDispatcher) {
        k.m(coroutineDispatcher, "dispatcher");
        return CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(coroutineDispatcher));
    }

    @Provides
    @Singleton
    public final ExecutorCoroutineDispatcher provideApplicationSingleDispatcher() {
        return ThreadPoolDispatcherKt.newSingleThreadContext("ApplicationSingleDispatcher");
    }
}
