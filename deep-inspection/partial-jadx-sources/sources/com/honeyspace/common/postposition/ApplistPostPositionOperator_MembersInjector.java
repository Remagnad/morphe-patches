package com.honeyspace.common.postposition;

import android.content.Context;
import com.honeyspace.sdk.HoneySystemSource;
import dagger.MembersInjector;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineDispatcher;

/* JADX INFO: loaded from: classes.dex */
public final class ApplistPostPositionOperator_MembersInjector implements MembersInjector<ApplistPostPositionOperator> {
    private final Provider<Context> contextProvider;
    private final Provider<HoneySystemSource> honeySystemSourceProvider;
    private final Provider<CoroutineDispatcher> ioDispatcherProvider;

    public ApplistPostPositionOperator_MembersInjector(Provider<Context> provider, Provider<CoroutineDispatcher> provider2, Provider<HoneySystemSource> provider3) {
        this.contextProvider = provider;
        this.ioDispatcherProvider = provider2;
        this.honeySystemSourceProvider = provider3;
    }

    public static MembersInjector<ApplistPostPositionOperator> create(Provider<Context> provider, Provider<CoroutineDispatcher> provider2, Provider<HoneySystemSource> provider3) {
        return new ApplistPostPositionOperator_MembersInjector(provider, provider2, provider3);
    }

    public static void injectContext(ApplistPostPositionOperator applistPostPositionOperator, Context context) {
        applistPostPositionOperator.context = context;
    }

    public static void injectHoneySystemSource(ApplistPostPositionOperator applistPostPositionOperator, HoneySystemSource honeySystemSource) {
        applistPostPositionOperator.honeySystemSource = honeySystemSource;
    }

    public static void injectIoDispatcher(ApplistPostPositionOperator applistPostPositionOperator, CoroutineDispatcher coroutineDispatcher) {
        applistPostPositionOperator.ioDispatcher = coroutineDispatcher;
    }

    @Override // dagger.MembersInjector
    public void injectMembers(ApplistPostPositionOperator applistPostPositionOperator) {
        injectContext(applistPostPositionOperator, this.contextProvider.get());
        injectIoDispatcher(applistPostPositionOperator, this.ioDispatcherProvider.get());
        injectHoneySystemSource(applistPostPositionOperator, this.honeySystemSourceProvider.get());
    }
}
