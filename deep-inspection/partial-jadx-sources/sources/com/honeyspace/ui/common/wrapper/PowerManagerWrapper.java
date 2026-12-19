package com.honeyspace.ui.common.wrapper;

import android.os.PowerManager;
import android.os.SystemClock;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class PowerManagerWrapper {
    public static final Companion Companion = new Companion(null);
    private static final int GO_TO_SLEEP_REASON_DOUBLE_TAP = 23;
    private final PowerManager powerManager;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public PowerManagerWrapper(PowerManager powerManager) {
        k.m(powerManager, "powerManager");
        this.powerManager = powerManager;
    }

    public final void goToSleep() {
        this.powerManager.semGoToSleep(SystemClock.uptimeMillis(), 23, 0);
    }
}
