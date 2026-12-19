package com.android.systemui.plugins.cover;

import com.android.systemui.plugins.annotations.ProvidesInterface;

/* JADX INFO: loaded from: classes.dex */
@ProvidesInterface(action = PluginDisplayCover.ACTION, version = 1)
public interface PluginDisplayCover extends PluginCover {
    public static final String ACTION = "com.samsung.systemui.action.PLUGIN_DISPLAY_COVER";
    public static final int VERSION = 1;

    default void onLockDisabledChanged(boolean z2) {
    }

    default void onUserUnlocked() {
    }

    default void onWindowFocusChanged(boolean z2) {
    }
}
