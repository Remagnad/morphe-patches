package com.honeyspace.gesture.utils;

import android.content.Context;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.UserUnlockSource;
import com.honeyspace.gesture.usecase.SystemGestureUseCase;
import dagger.internal.Factory;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class RoleComponentObserver_Factory implements Factory<RoleComponentObserver> {
    private final Provider<BroadcastDispatcher> broadcastDispatcherProvider;
    private final Provider<Context> contextProvider;
    private final Provider<CoroutineScope> scopeProvider;
    private final Provider<SystemGestureUseCase> systemGestureUseCaseProvider;
    private final Provider<UserUnlockSource> userUnlockSourceProvider;

    public RoleComponentObserver_Factory(Provider<Context> provider, Provider<CoroutineScope> provider2, Provider<BroadcastDispatcher> provider3, Provider<SystemGestureUseCase> provider4, Provider<UserUnlockSource> provider5) {
        this.contextProvider = provider;
        this.scopeProvider = provider2;
        this.broadcastDispatcherProvider = provider3;
        this.systemGestureUseCaseProvider = provider4;
        this.userUnlockSourceProvider = provider5;
    }

    public static RoleComponentObserver_Factory create(Provider<Context> provider, Provider<CoroutineScope> provider2, Provider<BroadcastDispatcher> provider3, Provider<SystemGestureUseCase> provider4, Provider<UserUnlockSource> provider5) {
        return new RoleComponentObserver_Factory(provider, provider2, provider3, provider4, provider5);
    }

    public static RoleComponentObserver newInstance(Context context, CoroutineScope coroutineScope, BroadcastDispatcher broadcastDispatcher, SystemGestureUseCase systemGestureUseCase, UserUnlockSource userUnlockSource) {
        return new RoleComponentObserver(context, coroutineScope, broadcastDispatcher, systemGestureUseCase, userUnlockSource);
    }

    @Override // javax.inject.Provider
    public RoleComponentObserver get() {
        return newInstance(this.contextProvider.get(), this.scopeProvider.get(), this.broadcastDispatcherProvider.get(), this.systemGestureUseCaseProvider.get(), this.userUnlockSourceProvider.get());
    }
}
