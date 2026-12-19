package com.samsung.android.gtscell.utils;

import android.os.Handler;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsTimer {
    private final long duration;
    private final Runnable expired;
    private final Handler handler;

    public GtsTimer(Handler handler, long j10, Runnable runnable) {
        k.n(handler, "handler");
        k.n(runnable, "expired");
        this.handler = handler;
        this.duration = j10;
        this.expired = runnable;
    }

    public final void refresh() {
        stop();
        start();
    }

    public final void start() {
        this.handler.postDelayed(this.expired, this.duration);
    }

    public final void stop() {
        this.handler.removeCallbacks(this.expired);
    }
}
