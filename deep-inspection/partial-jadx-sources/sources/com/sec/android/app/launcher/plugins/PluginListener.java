package com.sec.android.app.launcher.plugins;

import android.content.Context;
import com.sec.android.app.launcher.plugins.Plugin;

/* JADX INFO: loaded from: classes2.dex */
public interface PluginListener<T extends Plugin> {
    default void onPackageRemoved(T t10) {
    }

    void onPluginConnected(T t10, Context context);

    default void onPluginDisconnected(T t10) {
    }
}
