package com.honeyspace.ui.common.gesture;

import dagger.Binds;
import dagger.Module;
import javax.inject.Singleton;

/* JADX INFO: loaded from: classes2.dex */
@Module
public abstract class GestureTouchEventTrackerModule {
    @Singleton
    @Binds
    public abstract GestureTouchEventTracker bindGestureTouchEventTracker(GestureTouchEventTrackerImpl gestureTouchEventTrackerImpl);
}
