package com.honeyspace.gesture.keyinject;

import dagger.Binds;
import dagger.Module;
import javax.inject.Singleton;

/* JADX INFO: loaded from: classes.dex */
@Module
public abstract class KeyInjectorModule {
    @Singleton
    @Binds
    public abstract KeyInjector bindKeyInjector(KeyInjectorImpl keyInjectorImpl);
}
