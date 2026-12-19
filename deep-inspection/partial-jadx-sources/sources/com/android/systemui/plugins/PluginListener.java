package com.android.systemui.plugins;

import android.content.Context;
import com.android.systemui.plugins.Plugin;

/* JADX INFO: loaded from: classes.dex */
public interface PluginListener<T extends Plugin> {
    default boolean onPluginAttached(PluginLifecycleManager<T> pluginLifecycleManager) {
        return true;
    }

    @Deprecated
    default void onPluginConnected(T t10, Context context) {
    }

    default void onPluginDetached(PluginLifecycleManager<T> pluginLifecycleManager) {
    }

    @Deprecated
    default void onPluginDisconnected(T t10) {
    }

    default void onPluginLoaded(T t10, Context context, PluginLifecycleManager<T> pluginLifecycleManager) {
        onPluginConnected(t10, context);
    }

    default void onPluginUnloaded(T t10, PluginLifecycleManager<T> pluginLifecycleManager) {
        onPluginDisconnected(t10);
    }
}
