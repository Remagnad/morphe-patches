package com.honeyspace.ui.common.minusonepage;

import android.content.Context;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes2.dex */
public final class MinusOnePageAppDataParser_Factory implements Factory<MinusOnePageAppDataParser> {
    private final Provider<Context> contextProvider;

    public MinusOnePageAppDataParser_Factory(Provider<Context> provider) {
        this.contextProvider = provider;
    }

    public static MinusOnePageAppDataParser_Factory create(Provider<Context> provider) {
        return new MinusOnePageAppDataParser_Factory(provider);
    }

    public static MinusOnePageAppDataParser newInstance(Context context) {
        return new MinusOnePageAppDataParser(context);
    }

    @Override // javax.inject.Provider
    public MinusOnePageAppDataParser get() {
        return newInstance(this.contextProvider.get());
    }
}
