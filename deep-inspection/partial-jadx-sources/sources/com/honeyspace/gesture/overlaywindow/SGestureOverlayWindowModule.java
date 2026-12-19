package com.honeyspace.gesture.overlaywindow;

import dagger.Binds;
import dagger.Module;

/* JADX INFO: loaded from: classes.dex */
@Module
public abstract class SGestureOverlayWindowModule {
    @Binds
    public abstract OverlayWindow bindSGestureOverlayWindow(SGestureOverlayWindowImpl sGestureOverlayWindowImpl);
}
