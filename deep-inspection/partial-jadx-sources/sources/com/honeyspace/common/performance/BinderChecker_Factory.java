package com.honeyspace.common.performance;

import android.content.Context;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes.dex */
public final class BinderChecker_Factory implements Factory<BinderChecker> {
    private final Provider<Context> contextProvider;

    public BinderChecker_Factory(Provider<Context> provider) {
        this.contextProvider = provider;
    }

    public static BinderChecker_Factory create(Provider<Context> provider) {
        return new BinderChecker_Factory(provider);
    }

    public static BinderChecker newInstance(Context context) {
        return new BinderChecker(context);
    }

    @Override // javax.inject.Provider
    public BinderChecker get() {
        return newInstance(this.contextProvider.get());
    }
}
