package com.honeyspace.gesture.recentsanimation;

import dagger.Binds;
import dagger.Module;

/* JADX INFO: loaded from: classes.dex */
@Module
public abstract class RecentsAnimationActionModule {
    @Binds
    public abstract RecentsAnimationAction bind(RecentsAnimationManager recentsAnimationManager);
}
