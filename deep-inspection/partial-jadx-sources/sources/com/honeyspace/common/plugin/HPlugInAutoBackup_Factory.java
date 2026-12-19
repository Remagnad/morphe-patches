package com.honeyspace.common.plugin;

import android.content.Context;
import dagger.internal.Factory;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes.dex */
public final class HPlugInAutoBackup_Factory implements Factory<HPlugInAutoBackup> {
    private final Provider<Context> contextProvider;

    public HPlugInAutoBackup_Factory(Provider<Context> provider) {
        this.contextProvider = provider;
    }

    public static HPlugInAutoBackup_Factory create(Provider<Context> provider) {
        return new HPlugInAutoBackup_Factory(provider);
    }

    public static HPlugInAutoBackup newInstance(Context context) {
        return new HPlugInAutoBackup(context);
    }

    @Override // javax.inject.Provider
    public HPlugInAutoBackup get() {
        return newInstance(this.contextProvider.get());
    }
}
