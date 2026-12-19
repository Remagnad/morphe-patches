package com.honeyspace.ui.common.widget;

import android.content.Context;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes2.dex */
public final class BadgeIconProviderUtils_Factory implements Factory<BadgeIconProviderUtils> {
    private final Provider<Context> contextProvider;

    public BadgeIconProviderUtils_Factory(Provider<Context> provider) {
        this.contextProvider = provider;
    }

    public static BadgeIconProviderUtils_Factory create(Provider<Context> provider) {
        return new BadgeIconProviderUtils_Factory(provider);
    }

    public static BadgeIconProviderUtils newInstance(Context context) {
        return new BadgeIconProviderUtils(context);
    }

    @Override // javax.inject.Provider
    public BadgeIconProviderUtils get() {
        return newInstance(this.contextProvider.get());
    }
}
