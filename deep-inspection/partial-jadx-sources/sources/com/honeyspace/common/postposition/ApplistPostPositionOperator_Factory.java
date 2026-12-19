package com.honeyspace.common.postposition;

import android.content.Context;
import com.honeyspace.sdk.HoneySystemSource;
import dagger.internal.Factory;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineDispatcher;

/* JADX INFO: loaded from: classes.dex */
public final class ApplistPostPositionOperator_Factory implements Factory<ApplistPostPositionOperator> {
    private final Provider<Context> contextProvider;
    private final Provider<HoneySystemSource> honeySystemSourceProvider;
    private final Provider<CoroutineDispatcher> ioDispatcherProvider;

    public ApplistPostPositionOperator_Factory(Provider<Context> provider, Provider<CoroutineDispatcher> provider2, Provider<HoneySystemSource> provider3) {
        this.contextProvider = provider;
        this.ioDispatcherProvider = provider2;
        this.honeySystemSourceProvider = provider3;
    }

    public static ApplistPostPositionOperator_Factory create(Provider<Context> provider, Provider<CoroutineDispatcher> provider2, Provider<HoneySystemSource> provider3) {
        return new ApplistPostPositionOperator_Factory(provider, provider2, provider3);
    }

    public static ApplistPostPositionOperator newInstance() {
        return new ApplistPostPositionOperator();
    }

    @Override // javax.inject.Provider
    public ApplistPostPositionOperator get() {
        ApplistPostPositionOperator applistPostPositionOperatorNewInstance = newInstance();
        ApplistPostPositionOperator_MembersInjector.injectContext(applistPostPositionOperatorNewInstance, this.contextProvider.get());
        ApplistPostPositionOperator_MembersInjector.injectIoDispatcher(applistPostPositionOperatorNewInstance, this.ioDispatcherProvider.get());
        ApplistPostPositionOperator_MembersInjector.injectHoneySystemSource(applistPostPositionOperatorNewInstance, this.honeySystemSourceProvider.get());
        return applistPostPositionOperatorNewInstance;
    }
}
