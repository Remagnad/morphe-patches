package com.honeyspace.common.ui.window;

import android.content.Context;
import com.honeyspace.common.utils.DisplayHelper;
import dagger.internal.Factory;
import dagger.internal.Preconditions;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes.dex */
public final class WindowContextModule_ProvideFocusedDisplayContextFactory implements Factory<Context> {
    private final Provider<Context> contextProvider;
    private final Provider<DisplayHelper> displayHelperProvider;

    public WindowContextModule_ProvideFocusedDisplayContextFactory(Provider<Context> provider, Provider<DisplayHelper> provider2) {
        this.contextProvider = provider;
        this.displayHelperProvider = provider2;
    }

    public static WindowContextModule_ProvideFocusedDisplayContextFactory create(Provider<Context> provider, Provider<DisplayHelper> provider2) {
        return new WindowContextModule_ProvideFocusedDisplayContextFactory(provider, provider2);
    }

    public static Context provideFocusedDisplayContext(Context context, DisplayHelper displayHelper) {
        return (Context) Preconditions.checkNotNullFromProvides(WindowContextModule.INSTANCE.provideFocusedDisplayContext(context, displayHelper));
    }

    @Override // javax.inject.Provider
    public Context get() {
        return provideFocusedDisplayContext(this.contextProvider.get(), this.displayHelperProvider.get());
    }
}
