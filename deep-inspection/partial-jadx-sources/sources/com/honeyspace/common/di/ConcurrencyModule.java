package com.honeyspace.common.di;

import android.content.Context;
import com.honeyspace.common.di.qualifier.HomeAppContext;
import dagger.Module;
import dagger.Provides;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Singleton;

/* JADX INFO: loaded from: classes.dex */
@Module
public final class ConcurrencyModule {
    @Provides
    @Singleton
    @HomeAppContext
    public final Context provideHomeAppContext(@ApplicationContext Context context) {
        k.m(context, "context");
        return context;
    }
}
