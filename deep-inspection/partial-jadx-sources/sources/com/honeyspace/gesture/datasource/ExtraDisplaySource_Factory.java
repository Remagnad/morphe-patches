package com.honeyspace.gesture.datasource;

import android.content.Context;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes.dex */
public final class ExtraDisplaySource_Factory implements Factory<ExtraDisplaySource> {
    private final Provider<Context> contextProvider;

    public ExtraDisplaySource_Factory(Provider<Context> provider) {
        this.contextProvider = provider;
    }

    public static ExtraDisplaySource_Factory create(Provider<Context> provider) {
        return new ExtraDisplaySource_Factory(provider);
    }

    public static ExtraDisplaySource newInstance(Context context) {
        return new ExtraDisplaySource(context);
    }

    @Override // javax.inject.Provider
    public ExtraDisplaySource get() {
        return newInstance(this.contextProvider.get());
    }
}
