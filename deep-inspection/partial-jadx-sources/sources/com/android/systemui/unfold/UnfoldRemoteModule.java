package com.android.systemui.unfold;

import com.android.systemui.unfold.config.UnfoldTransitionConfig;
import com.android.systemui.unfold.dagger.UseReceivingFilter;
import com.android.systemui.unfold.progress.RemoteUnfoldTransitionReceiver;
import com.android.systemui.unfold.util.ATraceLoggerTransitionProgressListener;
import com.samsung.android.gtscell.data.FieldName;
import dagger.Module;
import dagger.Provides;
import gi.k;
import java.util.Optional;
import javax.inject.Provider;
import javax.inject.Singleton;

/* JADX INFO: loaded from: classes.dex */
@Module
public final class UnfoldRemoteModule {
    @Provides
    @Singleton
    public final Optional<RemoteUnfoldTransitionReceiver> provideTransitionProvider(UnfoldTransitionConfig unfoldTransitionConfig, ATraceLoggerTransitionProgressListener aTraceLoggerTransitionProgressListener, Provider<RemoteUnfoldTransitionReceiver> provider) {
        k.m(unfoldTransitionConfig, FieldName.CONFIG);
        k.m(aTraceLoggerTransitionProgressListener, "traceListener");
        k.m(provider, "remoteReceiverProvider");
        if (!unfoldTransitionConfig.isEnabled()) {
            Optional<RemoteUnfoldTransitionReceiver> optionalEmpty = Optional.empty();
            k.l(optionalEmpty, "empty()");
            return optionalEmpty;
        }
        RemoteUnfoldTransitionReceiver remoteUnfoldTransitionReceiver = provider.get();
        remoteUnfoldTransitionReceiver.addCallback((UnfoldTransitionProgressProvider.TransitionProgressListener) aTraceLoggerTransitionProgressListener);
        Optional<RemoteUnfoldTransitionReceiver> optionalOf = Optional.of(remoteUnfoldTransitionReceiver);
        k.l(optionalOf, "of(remoteReceiver)");
        return optionalOf;
    }

    @Provides
    @UseReceivingFilter
    public final boolean useReceivingFilter() {
        return true;
    }
}
