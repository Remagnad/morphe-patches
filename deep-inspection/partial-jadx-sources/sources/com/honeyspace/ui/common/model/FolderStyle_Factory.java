package com.honeyspace.ui.common.model;

import android.content.Context;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes2.dex */
public final class FolderStyle_Factory implements Factory<FolderStyle> {
    private final Provider<Context> contextProvider;

    public FolderStyle_Factory(Provider<Context> provider) {
        this.contextProvider = provider;
    }

    public static FolderStyle_Factory create(Provider<Context> provider) {
        return new FolderStyle_Factory(provider);
    }

    public static FolderStyle newInstance(Context context) {
        return new FolderStyle(context);
    }

    @Override // javax.inject.Provider
    public FolderStyle get() {
        return newInstance(this.contextProvider.get());
    }
}
