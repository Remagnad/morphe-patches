package com.android.systemui.unfold.compat;

import com.android.systemui.unfold.updates.FoldProvider;
import com.android.systemui.unfold.updates.screen.ScreenStatusProvider;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public final class SizeScreenStatusProvider implements ScreenStatusProvider {
    private final SizeScreenStatusProvider$callback$1 callback;
    private final Executor executor;
    private final FoldProvider foldProvider;
    private final List<ScreenStatusProvider.ScreenListener> listeners;

    /* JADX WARN: Type inference failed for: r2v2, types: [com.android.systemui.unfold.compat.SizeScreenStatusProvider$callback$1] */
    public SizeScreenStatusProvider(FoldProvider foldProvider, Executor executor) {
        k.m(foldProvider, "foldProvider");
        k.m(executor, "executor");
        this.foldProvider = foldProvider;
        this.executor = executor;
        this.listeners = new ArrayList();
        this.callback = new FoldProvider.FoldCallback() { // from class: com.android.systemui.unfold.compat.SizeScreenStatusProvider$callback$1
            @Override // com.android.systemui.unfold.updates.FoldProvider.FoldCallback
            public void onFoldUpdated(boolean z2) {
                if (z2) {
                    return;
                }
                Iterator it = this.this$0.listeners.iterator();
                while (it.hasNext()) {
                    ((ScreenStatusProvider.ScreenListener) it.next()).onScreenTurnedOn();
                }
            }
        };
    }

    public final void start() {
        this.foldProvider.registerCallback(this.callback, this.executor);
    }

    public final void stop() {
        this.foldProvider.unregisterCallback(this.callback);
    }

    @Override // com.android.systemui.unfold.util.CallbackController
    public void addCallback(ScreenStatusProvider.ScreenListener screenListener) {
        k.m(screenListener, "listener");
        this.listeners.add(screenListener);
    }

    @Override // com.android.systemui.unfold.util.CallbackController
    public void removeCallback(ScreenStatusProvider.ScreenListener screenListener) {
        k.m(screenListener, "listener");
        this.listeners.remove(screenListener);
    }
}
