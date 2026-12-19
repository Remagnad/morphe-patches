package com.honeyspace.common.ui.window;

import android.content.Context;
import dagger.internal.Factory;
import dagger.internal.Preconditions;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes.dex */
public final class WindowContextModule_ProvideDesktopWindowContextFactory implements Factory<Context> {
    private final Provider<Context> contextProvider;

    public WindowContextModule_ProvideDesktopWindowContextFactory(Provider<Context> provider) {
        this.contextProvider = provider;
    }

    public static WindowContextModule_ProvideDesktopWindowContextFactory create(Provider<Context> provider) {
        return new WindowContextModule_ProvideDesktopWindowContextFactory(provider);
    }

    public static Context provideDesktopWindowContext(Context context) {
        return (Context) Preconditions.checkNotNullFromProvides(WindowContextModule.INSTANCE.provideDesktopWindowContext(context));
    }

    @Override // javax.inject.Provider
    public Context get() {
        return provideDesktopWindowContext(this.contextProvider.get());
    }
}
