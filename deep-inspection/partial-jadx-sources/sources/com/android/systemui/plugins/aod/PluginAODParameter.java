package com.android.systemui.plugins.aod;

/* JADX INFO: loaded from: classes.dex */
public interface PluginAODParameter {
    boolean getBoolean(int i6, boolean z2);

    int getInt(int i6, int i10);

    int[] getSensorToBrightness();

    String getString(int i6, String str);
}
