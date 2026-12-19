package com.honeyspace.ui.common.model;

import android.content.Context;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes2.dex */
public final class StkOperator_Factory implements Factory<StkOperator> {
    private final Provider<Context> contextProvider;

    public StkOperator_Factory(Provider<Context> provider) {
        this.contextProvider = provider;
    }

    public static StkOperator_Factory create(Provider<Context> provider) {
        return new StkOperator_Factory(provider);
    }

    public static StkOperator newInstance(Context context) {
        return new StkOperator(context);
    }

    @Override // javax.inject.Provider
    public StkOperator get() {
        return newInstance(this.contextProvider.get());
    }
}
