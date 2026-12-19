package com.honeyspace.core.repository;

import android.content.Context;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes.dex */
public final class PredictionDataSourceImpl_Factory implements Factory<PredictionDataSourceImpl> {
    private final Provider<Context> contextProvider;

    public PredictionDataSourceImpl_Factory(Provider<Context> provider) {
        this.contextProvider = provider;
    }

    public static PredictionDataSourceImpl_Factory create(Provider<Context> provider) {
        return new PredictionDataSourceImpl_Factory(provider);
    }

    public static PredictionDataSourceImpl newInstance(Context context) {
        return new PredictionDataSourceImpl(context);
    }

    @Override // javax.inject.Provider
    public PredictionDataSourceImpl get() {
        return newInstance(this.contextProvider.get());
    }
}
