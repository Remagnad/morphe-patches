package com.android.systemui.unfold;

import android.content.Context;
import android.hardware.display.DisplayManager;
import android.os.Handler;
import com.android.systemui.unfold.config.UnfoldTransitionConfig;
import com.android.systemui.unfold.progress.RemoteUnfoldTransitionReceiver;
import com.android.systemui.unfold.progress.RemoteUnfoldTransitionReceiver_Factory;
import com.android.systemui.unfold.updates.RotationChangeProvider;
import com.android.systemui.unfold.util.ATraceLoggerTransitionProgressListener;
import com.android.systemui.unfold.util.ATraceLoggerTransitionProgressListener_Factory;
import dagger.internal.DoubleCheck;
import dagger.internal.InstanceFactory;
import dagger.internal.Preconditions;
import java.util.Optional;
import java.util.concurrent.Executor;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes.dex */
public final class DaggerRemoteUnfoldSharedComponent implements RemoteUnfoldSharedComponent {
    private Provider<ATraceLoggerTransitionProgressListener> aTraceLoggerTransitionProgressListenerProvider;
    private Provider<UnfoldTransitionConfig> configProvider;
    private final Context context;
    private final DisplayManager displayManager;
    private Provider<Executor> executorProvider;
    private final Handler handler;
    private Provider<Optional<RemoteUnfoldTransitionReceiver>> provideTransitionProvider;
    private final DaggerRemoteUnfoldSharedComponent remoteUnfoldSharedComponent;
    private Provider<RemoteUnfoldTransitionReceiver> remoteUnfoldTransitionReceiverProvider;
    private Provider<String> tracingTagPrefixProvider;
    private Provider<Boolean> useReceivingFilterProvider;

    public static final class Factory implements RemoteUnfoldSharedComponent.Factory {
        private Factory() {
        }

        @Override // com.android.systemui.unfold.RemoteUnfoldSharedComponent.Factory
        public RemoteUnfoldSharedComponent create(Context context, UnfoldTransitionConfig unfoldTransitionConfig, Executor executor, Handler handler, Executor executor2, DisplayManager displayManager, String str) {
            Preconditions.checkNotNull(context);
            Preconditions.checkNotNull(unfoldTransitionConfig);
            Preconditions.checkNotNull(executor);
            Preconditions.checkNotNull(handler);
            Preconditions.checkNotNull(executor2);
            Preconditions.checkNotNull(displayManager);
            Preconditions.checkNotNull(str);
            return new DaggerRemoteUnfoldSharedComponent(new UnfoldRemoteModule(), context, unfoldTransitionConfig, executor, handler, executor2, displayManager, str);
        }
    }

    public static RemoteUnfoldSharedComponent.Factory factory() {
        return new Factory();
    }

    private void initialize(UnfoldRemoteModule unfoldRemoteModule, Context context, UnfoldTransitionConfig unfoldTransitionConfig, Executor executor, Handler handler, Executor executor2, DisplayManager displayManager, String str) {
        this.configProvider = InstanceFactory.create(unfoldTransitionConfig);
        dagger.internal.Factory factoryCreate = InstanceFactory.create(str);
        this.tracingTagPrefixProvider = factoryCreate;
        this.aTraceLoggerTransitionProgressListenerProvider = ATraceLoggerTransitionProgressListener_Factory.create(factoryCreate);
        this.useReceivingFilterProvider = UnfoldRemoteModule_UseReceivingFilterFactory.create(unfoldRemoteModule);
        dagger.internal.Factory factoryCreate2 = InstanceFactory.create(executor);
        this.executorProvider = factoryCreate2;
        RemoteUnfoldTransitionReceiver_Factory remoteUnfoldTransitionReceiver_FactoryCreate = RemoteUnfoldTransitionReceiver_Factory.create(this.useReceivingFilterProvider, factoryCreate2);
        this.remoteUnfoldTransitionReceiverProvider = remoteUnfoldTransitionReceiver_FactoryCreate;
        this.provideTransitionProvider = DoubleCheck.provider(UnfoldRemoteModule_ProvideTransitionProviderFactory.create(unfoldRemoteModule, this.configProvider, this.aTraceLoggerTransitionProgressListenerProvider, remoteUnfoldTransitionReceiver_FactoryCreate));
    }

    @Override // com.android.systemui.unfold.RemoteUnfoldSharedComponent
    public Optional<RemoteUnfoldTransitionReceiver> getRemoteTransitionProgress() {
        return this.provideTransitionProvider.get();
    }

    @Override // com.android.systemui.unfold.RemoteUnfoldSharedComponent
    public RotationChangeProvider getRotationChangeProvider() {
        return new RotationChangeProvider(this.displayManager, this.context, this.handler);
    }

    private DaggerRemoteUnfoldSharedComponent(UnfoldRemoteModule unfoldRemoteModule, Context context, UnfoldTransitionConfig unfoldTransitionConfig, Executor executor, Handler handler, Executor executor2, DisplayManager displayManager, String str) {
        this.remoteUnfoldSharedComponent = this;
        this.displayManager = displayManager;
        this.context = context;
        this.handler = handler;
        initialize(unfoldRemoteModule, context, unfoldTransitionConfig, executor, handler, executor2, displayManager, str);
    }
}
