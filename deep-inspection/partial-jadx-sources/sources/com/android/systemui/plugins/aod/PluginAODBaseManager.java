package com.android.systemui.plugins.aod;

import java.io.PrintWriter;

/* JADX INFO: loaded from: classes.dex */
public interface PluginAODBaseManager {
    default void dump(PrintWriter printWriter) {
    }

    default void onTrimMemory() {
    }
}
