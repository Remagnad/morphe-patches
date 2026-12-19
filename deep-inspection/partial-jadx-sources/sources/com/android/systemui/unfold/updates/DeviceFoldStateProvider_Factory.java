package com.android.systemui.unfold.updates;

import android.content.Context;
import android.os.Handler;
import com.android.systemui.unfold.config.UnfoldTransitionConfig;
import com.android.systemui.unfold.updates.hinge.HingeAngleProvider;
import com.android.systemui.unfold.updates.screen.ScreenStatusProvider;
import com.android.systemui.unfold.util.CurrentActivityTypeProvider;
import com.android.systemui.unfold.util.UnfoldKeyguardVisibilityProvider;
import dagger.internal.Factory;
import java.util.concurrent.Executor;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes.dex */
public final class DeviceFoldStateProvider_Factory implements Factory<DeviceFoldStateProvider> {
    private final Provider<CurrentActivityTypeProvider> activityTypeProvider;
    private final Provider<UnfoldTransitionConfig> configProvider;
    private final Provider<Context> contextProvider;
    private final Provider<FoldProvider> foldProvider;
    private final Provider<Handler> handlerProvider;
    private final Provider<HingeAngleProvider> hingeAngleProvider;
    private final Provider<Executor> mainExecutorProvider;
    private final Provider<RotationChangeProvider> rotationChangeProvider;
    private final Provider<ScreenStatusProvider> screenStatusProvider;
    private final Provider<UnfoldKeyguardVisibilityProvider> unfoldKeyguardVisibilityProvider;

    public DeviceFoldStateProvider_Factory(Provider<UnfoldTransitionConfig> provider, Provider<HingeAngleProvider> provider2, Provider<ScreenStatusProvider> provider3, Provider<FoldProvider> provider4, Provider<CurrentActivityTypeProvider> provider5, Provider<UnfoldKeyguardVisibilityProvider> provider6, Provider<RotationChangeProvider> provider7, Provider<Context> provider8, Provider<Executor> provider9, Provider<Handler> provider10) {
        this.configProvider = provider;
        this.hingeAngleProvider = provider2;
        this.screenStatusProvider = provider3;
        this.foldProvider = provider4;
        this.activityTypeProvider = provider5;
        this.unfoldKeyguardVisibilityProvider = provider6;
        this.rotationChangeProvider = provider7;
        this.contextProvider = provider8;
        this.mainExecutorProvider = provider9;
        this.handlerProvider = provider10;
    }

    public static DeviceFoldStateProvider_Factory create(Provider<UnfoldTransitionConfig> provider, Provider<HingeAngleProvider> provider2, Provider<ScreenStatusProvider> provider3, Provider<FoldProvider> provider4, Provider<CurrentActivityTypeProvider> provider5, Provider<UnfoldKeyguardVisibilityProvider> provider6, Provider<RotationChangeProvider> provider7, Provider<Context> provider8, Provider<Executor> provider9, Provider<Handler> provider10) {
        return new DeviceFoldStateProvider_Factory(provider, provider2, provider3, provider4, provider5, provider6, provider7, provider8, provider9, provider10);
    }

    public static DeviceFoldStateProvider newInstance(UnfoldTransitionConfig unfoldTransitionConfig, HingeAngleProvider hingeAngleProvider, ScreenStatusProvider screenStatusProvider, FoldProvider foldProvider, CurrentActivityTypeProvider currentActivityTypeProvider, UnfoldKeyguardVisibilityProvider unfoldKeyguardVisibilityProvider, RotationChangeProvider rotationChangeProvider, Context context, Executor executor, Handler handler) {
        return new DeviceFoldStateProvider(unfoldTransitionConfig, hingeAngleProvider, screenStatusProvider, foldProvider, currentActivityTypeProvider, unfoldKeyguardVisibilityProvider, rotationChangeProvider, context, executor, handler);
    }

    @Override // javax.inject.Provider
    public DeviceFoldStateProvider get() {
        return newInstance(this.configProvider.get(), this.hingeAngleProvider.get(), this.screenStatusProvider.get(), this.foldProvider.get(), this.activityTypeProvider.get(), this.unfoldKeyguardVisibilityProvider.get(), this.rotationChangeProvider.get(), this.contextProvider.get(), this.mainExecutorProvider.get(), this.handlerProvider.get());
    }
}
