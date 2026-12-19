package com.honeyspace.ui.common;

import android.content.Context;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes2.dex */
public final class LocatedAppBouncing_Factory implements Factory<LocatedAppBouncing> {
    private final Provider<Context> contextProvider;

    public LocatedAppBouncing_Factory(Provider<Context> provider) {
        this.contextProvider = provider;
    }

    public static LocatedAppBouncing_Factory create(Provider<Context> provider) {
        return new LocatedAppBouncing_Factory(provider);
    }

    public static LocatedAppBouncing newInstance(Context context) {
        return new LocatedAppBouncing(context);
    }

    @Override // javax.inject.Provider
    public LocatedAppBouncing get() {
        return newInstance(this.contextProvider.get());
    }
}
