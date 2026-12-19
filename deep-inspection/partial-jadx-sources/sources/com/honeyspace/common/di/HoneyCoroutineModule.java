package com.honeyspace.common.di;

import dagger.Module;
import dagger.Provides;
import gi.k;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;

/* JADX INFO: loaded from: classes.dex */
@Module
public final class HoneyCoroutineModule {
    @Provides
    @HoneyScoped
    public final CoroutineScope provideHoneyScope(CoroutineDispatcher coroutineDispatcher) {
        k.m(coroutineDispatcher, "dispatcher");
        return CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(coroutineDispatcher));
    }
}
