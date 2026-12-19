package com.sec.android.app.launcher.plugins;

import android.content.Context;
import android.os.Looper;

/* JADX INFO: loaded from: classes2.dex */
public interface PluginInitializer {
    String[] getAllowlistedPlugins(Context context);

    Looper getBgLooper();

    default String[] getPermissionAllowlistedPlugins(Context context) {
        return new String[0];
    }

    PluginEnabler getPluginEnabler(Context context);

    void handleWtfs();

    void onPluginManagerInit();
}
