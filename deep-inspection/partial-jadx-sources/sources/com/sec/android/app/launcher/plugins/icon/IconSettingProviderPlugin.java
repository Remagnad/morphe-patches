package com.sec.android.app.launcher.plugins.icon;

import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.annotations.ProvidesInterface;
import java.util.function.Consumer;
import java.util.function.Supplier;

/* JADX INFO: loaded from: classes2.dex */
@ProvidesInterface(action = IconSettingProviderPlugin.ACTION, version = 2)
public interface IconSettingProviderPlugin extends Plugin {
    public static final String ACTION = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_ICON_SETTING";
    public static final int VERSION = 2;

    void setUpLabelSettingCallback(Consumer<Boolean> consumer);

    default int setup(Consumer<Boolean> consumer, Consumer<Boolean> consumer2, Consumer<Float> consumer3, Supplier<Integer> supplier) {
        return -1;
    }
}
