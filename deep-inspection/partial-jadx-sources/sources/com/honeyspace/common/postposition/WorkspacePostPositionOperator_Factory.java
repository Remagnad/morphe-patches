package com.honeyspace.common.postposition;

import android.content.Context;
import com.honeyspace.common.omc.OMCConfigOperator;
import com.honeyspace.sdk.HoneySystemSource;
import dagger.internal.Factory;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineDispatcher;

/* JADX INFO: loaded from: classes.dex */
public final class WorkspacePostPositionOperator_Factory implements Factory<WorkspacePostPositionOperator> {
    private final Provider<Context> contextProvider;
    private final Provider<HoneySystemSource> honeySystemSourceProvider;
    private final Provider<CoroutineDispatcher> ioDispatcherProvider;
    private final Provider<OMCConfigOperator> omcConfigOperatorProvider;

    public WorkspacePostPositionOperator_Factory(Provider<OMCConfigOperator> provider, Provider<Context> provider2, Provider<CoroutineDispatcher> provider3, Provider<HoneySystemSource> provider4) {
        this.omcConfigOperatorProvider = provider;
        this.contextProvider = provider2;
        this.ioDispatcherProvider = provider3;
        this.honeySystemSourceProvider = provider4;
    }

    public static WorkspacePostPositionOperator_Factory create(Provider<OMCConfigOperator> provider, Provider<Context> provider2, Provider<CoroutineDispatcher> provider3, Provider<HoneySystemSource> provider4) {
        return new WorkspacePostPositionOperator_Factory(provider, provider2, provider3, provider4);
    }

    public static WorkspacePostPositionOperator newInstance(OMCConfigOperator oMCConfigOperator) {
        return new WorkspacePostPositionOperator(oMCConfigOperator);
    }

    @Override // javax.inject.Provider
    public WorkspacePostPositionOperator get() {
        WorkspacePostPositionOperator workspacePostPositionOperatorNewInstance = newInstance(this.omcConfigOperatorProvider.get());
        WorkspacePostPositionOperator_MembersInjector.injectContext(workspacePostPositionOperatorNewInstance, this.contextProvider.get());
        WorkspacePostPositionOperator_MembersInjector.injectIoDispatcher(workspacePostPositionOperatorNewInstance, this.ioDispatcherProvider.get());
        WorkspacePostPositionOperator_MembersInjector.injectHoneySystemSource(workspacePostPositionOperatorNewInstance, this.honeySystemSourceProvider.get());
        return workspacePostPositionOperatorNewInstance;
    }
}
