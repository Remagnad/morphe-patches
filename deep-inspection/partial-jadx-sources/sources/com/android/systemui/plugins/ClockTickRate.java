package com.android.systemui.plugins;

/* JADX INFO: loaded from: classes.dex */
public enum ClockTickRate {
    PER_MINUTE(2),
    PER_SECOND(1),
    PER_FRAME(0);

    private final int value;

    ClockTickRate(int i6) {
        this.value = i6;
    }

    public final int getValue() {
        return this.value;
    }
}
