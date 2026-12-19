package com.honeyspace.gesture.overlaywindow;

import android.content.Context;
import com.honeyspace.gesture.usecase.SystemGestureUseCase;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes.dex */
public final class OverlayWindowFactory_Factory implements Factory<OverlayWindowFactory> {
    private final Provider<Context> contextProvider;
    private final Provider<SystemGestureUseCase> systemGestureUseCaseProvider;

    public OverlayWindowFactory_Factory(Provider<Context> provider, Provider<SystemGestureUseCase> provider2) {
        this.contextProvider = provider;
        this.systemGestureUseCaseProvider = provider2;
    }

    public static OverlayWindowFactory_Factory create(Provider<Context> provider, Provider<SystemGestureUseCase> provider2) {
        return new OverlayWindowFactory_Factory(provider, provider2);
    }

    public static OverlayWindowFactory newInstance(Context context, SystemGestureUseCase systemGestureUseCase) {
        return new OverlayWindowFactory(context, systemGestureUseCase);
    }

    @Override // javax.inject.Provider
    public OverlayWindowFactory get() {
        return newInstance(this.contextProvider.get(), this.systemGestureUseCaseProvider.get());
    }
}
