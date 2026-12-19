package com.honeyspace.gesture.overlaywindow;

import android.content.Context;
import com.honeyspace.gesture.usecase.SystemGestureUseCase;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class OverlayWindowFactory {
    private final Context context;
    private OverlayWindow overlayWindow;
    private final SystemGestureUseCase systemGestureUseCase;

    @Inject
    public OverlayWindowFactory(@ApplicationContext Context context, SystemGestureUseCase systemGestureUseCase) {
        k.m(context, "context");
        k.m(systemGestureUseCase, "systemGestureUseCase");
        this.context = context;
        this.systemGestureUseCase = systemGestureUseCase;
    }

    public final OverlayWindow create(int i6) {
        if (i6 == 1) {
            this.overlayWindow = new SGestureOverlayWindowImpl(this.context, this.systemGestureUseCase);
        }
        OverlayWindow overlayWindow = this.overlayWindow;
        k.j(overlayWindow);
        return overlayWindow;
    }

    public final Context getContext() {
        return this.context;
    }
}
