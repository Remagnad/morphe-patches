package com.honeyspace.gesture.region;

import dagger.Binds;
import dagger.Module;

/* JADX INFO: loaded from: classes.dex */
@Module
public abstract class RegionManagerModule {
    @Binds
    public abstract RegionManager bindRegionManager(RegionManagerImpl regionManagerImpl);
}
