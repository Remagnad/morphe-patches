package com.honeyspace.common.utils;

import android.content.Context;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes.dex */
public final class DisplayHelper_Factory implements Factory<DisplayHelper> {
    private final Provider<Context> contextProvider;

    public DisplayHelper_Factory(Provider<Context> provider) {
        this.contextProvider = provider;
    }

    public static DisplayHelper_Factory create(Provider<Context> provider) {
        return new DisplayHelper_Factory(provider);
    }

    public static DisplayHelper newInstance(Context context) {
        return new DisplayHelper(context);
    }

    @Override // javax.inject.Provider
    public DisplayHelper get() {
        return newInstance(this.contextProvider.get());
    }
}
