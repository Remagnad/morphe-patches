package com.honeyspace.gesture.inputproxy;

import dagger.Binds;
import dagger.Module;

/* JADX INFO: loaded from: classes.dex */
@Module
public abstract class InputMonitorModule {
    @Binds
    public abstract InputMonitorProxy bind(InputMonitorProxyImpl inputMonitorProxyImpl);
}
