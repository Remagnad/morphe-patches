package com.honeyspace.gesture.datasource;

import android.content.Context;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes.dex */
public final class DisplaySource_Factory implements Factory<DisplaySource> {
    private final Provider<Context> contextProvider;

    public DisplaySource_Factory(Provider<Context> provider) {
        this.contextProvider = provider;
    }

    public static DisplaySource_Factory create(Provider<Context> provider) {
        return new DisplaySource_Factory(provider);
    }

    public static DisplaySource newInstance(Context context) {
        return new DisplaySource(context);
    }

    @Override // javax.inject.Provider
    public DisplaySource get() {
        return newInstance(this.contextProvider.get());
    }
}
