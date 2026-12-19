package com.honeyspace.common.ui.window;

import android.content.Context;
import dagger.internal.Factory;
import dagger.internal.Preconditions;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes.dex */
public final class WindowContextModule_ProvideWindowContextFactory implements Factory<Context> {
    private final Provider<Context> contextProvider;

    public WindowContextModule_ProvideWindowContextFactory(Provider<Context> provider) {
        this.contextProvider = provider;
    }

    public static WindowContextModule_ProvideWindowContextFactory create(Provider<Context> provider) {
        return new WindowContextModule_ProvideWindowContextFactory(provider);
    }

    public static Context provideWindowContext(Context context) {
        return (Context) Preconditions.checkNotNullFromProvides(WindowContextModule.INSTANCE.provideWindowContext(context));
    }

    @Override // javax.inject.Provider
    public Context get() {
        return provideWindowContext(this.contextProvider.get());
    }
}
