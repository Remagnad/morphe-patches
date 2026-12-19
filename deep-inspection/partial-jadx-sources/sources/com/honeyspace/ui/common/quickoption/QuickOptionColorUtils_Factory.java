package com.honeyspace.ui.common.quickoption;

import android.content.Context;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes2.dex */
public final class QuickOptionColorUtils_Factory implements Factory<QuickOptionColorUtils> {
    private final Provider<Context> contextProvider;

    public QuickOptionColorUtils_Factory(Provider<Context> provider) {
        this.contextProvider = provider;
    }

    public static QuickOptionColorUtils_Factory create(Provider<Context> provider) {
        return new QuickOptionColorUtils_Factory(provider);
    }

    public static QuickOptionColorUtils newInstance(Context context) {
        return new QuickOptionColorUtils(context);
    }

    @Override // javax.inject.Provider
    public QuickOptionColorUtils get() {
        return newInstance(this.contextProvider.get());
    }
}
