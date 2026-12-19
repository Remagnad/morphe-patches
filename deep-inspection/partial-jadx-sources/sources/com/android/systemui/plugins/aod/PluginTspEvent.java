package com.android.systemui.plugins.aod;

import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class PluginTspEvent {
    public final int action;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final int f4863x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final int f4864y;

    public PluginTspEvent(int i6, int i10, int i11) {
        this.action = i6;
        this.f4863x = i10;
        this.f4864y = i11;
    }

    public String toString() {
        return String.format(Locale.getDefault(), "[PluginTspEvent : action = %s, x = %d, y = %d]", Integer.valueOf(this.action), Integer.valueOf(this.f4863x), Integer.valueOf(this.f4864y));
    }
}
