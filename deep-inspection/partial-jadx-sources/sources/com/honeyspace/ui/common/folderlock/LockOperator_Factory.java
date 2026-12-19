package com.honeyspace.ui.common.folderlock;

import android.content.Context;
import dagger.internal.Factory;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class LockOperator_Factory implements Factory<LockOperator> {
    private final Provider<Context> contextProvider;
    private final Provider<CoroutineScope> honeySpaceScopeProvider;

    public LockOperator_Factory(Provider<Context> provider, Provider<CoroutineScope> provider2) {
        this.contextProvider = provider;
        this.honeySpaceScopeProvider = provider2;
    }

    public static LockOperator_Factory create(Provider<Context> provider, Provider<CoroutineScope> provider2) {
        return new LockOperator_Factory(provider, provider2);
    }

    public static LockOperator newInstance(Context context, CoroutineScope coroutineScope) {
        return new LockOperator(context, coroutineScope);
    }

    @Override // javax.inject.Provider
    public LockOperator get() {
        return newInstance(this.contextProvider.get(), this.honeySpaceScopeProvider.get());
    }
}
