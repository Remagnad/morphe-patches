package com.honeyspace.gesture;

import com.honeyspace.gesture.session.SettledListener;
import dagger.Binds;
import dagger.Module;

/* JADX INFO: loaded from: classes.dex */
@Module
public abstract class SettledListenerModule {
    @Binds
    public abstract SettledListener bindSettledListener(SettledEventImpl settledEventImpl);
}
