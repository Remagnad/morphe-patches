package com.android.systemui.unfold;

import com.android.systemui.unfold.config.UnfoldTransitionConfig;
import com.android.systemui.unfold.progress.FixedTimingTransitionProgressProvider;
import com.android.systemui.unfold.progress.PhysicsBasedUnfoldTransitionProgressProvider;
import com.android.systemui.unfold.progress.UnfoldTransitionProgressForwarder;
import com.android.systemui.unfold.updates.hinge.EmptyHingeAngleProvider;
import com.android.systemui.unfold.updates.hinge.HingeAngleProvider;
import com.android.systemui.unfold.updates.hinge.HingeSensorAngleProvider;
import com.android.systemui.unfold.util.ATraceLoggerTransitionProgressListener;
import com.android.systemui.unfold.util.ScaleAwareTransitionProgressProvider;
import com.samsung.android.gtscell.data.FieldName;
import dagger.Module;
import dagger.Provides;
import gi.k;
import java.util.Optional;
import javax.inject.Provider;
import javax.inject.Singleton;

/* JADX INFO: loaded from: classes.dex */
@Module
public final class UnfoldSharedInternalModule {
    @Provides
    public final HingeAngleProvider hingeAngleProvider(UnfoldTransitionConfig unfoldTransitionConfig, Provider<HingeSensorAngleProvider> provider) {
        k.m(unfoldTransitionConfig, FieldName.CONFIG);
        k.m(provider, "hingeAngleSensorProvider");
        if (!unfoldTransitionConfig.isHingeAngleEnabled()) {
            return EmptyHingeAngleProvider.INSTANCE;
        }
        HingeSensorAngleProvider hingeSensorAngleProvider = provider.get();
        k.l(hingeSensorAngleProvider, "{\n            hingeAngle…rProvider.get()\n        }");
        return hingeSensorAngleProvider;
    }

    @Provides
    @Singleton
    public final Optional<UnfoldTransitionProgressForwarder> provideProgressForwarder(UnfoldTransitionConfig unfoldTransitionConfig, Provider<UnfoldTransitionProgressForwarder> provider) {
        k.m(unfoldTransitionConfig, FieldName.CONFIG);
        k.m(provider, "progressForwarder");
        if (unfoldTransitionConfig.isEnabled()) {
            Optional<UnfoldTransitionProgressForwarder> optionalOf = Optional.of(provider.get());
            k.l(optionalOf, "of(progressForwarder.get())");
            return optionalOf;
        }
        Optional<UnfoldTransitionProgressForwarder> optionalEmpty = Optional.empty();
        k.l(optionalEmpty, "empty()");
        return optionalEmpty;
    }

    @Provides
    @Singleton
    public final Optional<UnfoldTransitionProgressProvider> unfoldTransitionProgressProvider(UnfoldTransitionConfig unfoldTransitionConfig, ScaleAwareTransitionProgressProvider.Factory factory, ATraceLoggerTransitionProgressListener aTraceLoggerTransitionProgressListener, Provider<PhysicsBasedUnfoldTransitionProgressProvider> provider, Provider<FixedTimingTransitionProgressProvider> provider2) {
        k.m(unfoldTransitionConfig, FieldName.CONFIG);
        k.m(factory, "scaleAwareProviderFactory");
        k.m(aTraceLoggerTransitionProgressListener, "tracingListener");
        k.m(provider, "physicsBasedUnfoldTransitionProgressProvider");
        k.m(provider2, "fixedTimingTransitionProgressProvider");
        if (!unfoldTransitionConfig.isEnabled()) {
            Optional<UnfoldTransitionProgressProvider> optionalEmpty = Optional.empty();
            k.l(optionalEmpty, "empty()");
            return optionalEmpty;
        }
        Object obj = unfoldTransitionConfig.isHingeAngleEnabled() ? provider.get() : provider2.get();
        k.l(obj, "baseProgressProvider");
        ScaleAwareTransitionProgressProvider scaleAwareTransitionProgressProviderWrap = factory.wrap((UnfoldTransitionProgressProvider) obj);
        scaleAwareTransitionProgressProviderWrap.addCallback((UnfoldTransitionProgressProvider.TransitionProgressListener) aTraceLoggerTransitionProgressListener);
        Optional<UnfoldTransitionProgressProvider> optionalOf = Optional.of(scaleAwareTransitionProgressProviderWrap);
        k.l(optionalOf, "of(\n            scaleAwa…)\n            }\n        )");
        return optionalOf;
    }
}
