package com.honeyspace.ui.common.iconview.style;

import android.content.Context;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes2.dex */
public final class IconStyleCreatorImpl_Factory implements Factory<IconStyleCreatorImpl> {
    private final Provider<Context> contextProvider;
    private final Provider<HoneyGeneratedComponentManager<HoneySpaceComponent>> generatedComponentManagerProvider;

    public IconStyleCreatorImpl_Factory(Provider<Context> provider, Provider<HoneyGeneratedComponentManager<HoneySpaceComponent>> provider2) {
        this.contextProvider = provider;
        this.generatedComponentManagerProvider = provider2;
    }

    public static IconStyleCreatorImpl_Factory create(Provider<Context> provider, Provider<HoneyGeneratedComponentManager<HoneySpaceComponent>> provider2) {
        return new IconStyleCreatorImpl_Factory(provider, provider2);
    }

    public static IconStyleCreatorImpl newInstance(Context context) {
        return new IconStyleCreatorImpl(context);
    }

    @Override // javax.inject.Provider
    public IconStyleCreatorImpl get() {
        IconStyleCreatorImpl iconStyleCreatorImplNewInstance = newInstance(this.contextProvider.get());
        IconStyleCreatorImpl_MembersInjector.injectGeneratedComponentManager(iconStyleCreatorImplNewInstance, this.generatedComponentManagerProvider.get());
        return iconStyleCreatorImplNewInstance;
    }
}
