package com.sec.android.app.launcher.plugins.finderaccess;

import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.annotations.ProvidesInterface;
import java.util.function.BiConsumer;

/* JADX INFO: loaded from: classes2.dex */
@ProvidesInterface(action = FinderAccessPlugin.ACTION, version = 2)
public interface FinderAccessPlugin extends Plugin {
    public static final String ACTION = "com.sec.android.app.launcher.action.PLUGIN_FINDER_ACCESS";
    public static final int VERSION = 2;

    public @interface Screen {
        public static final int SCREEN_APPS = 4;
        public static final int SCREEN_HOME = 2;
        public static final int SCREEN_NONE = 0;
    }

    void onExpandPanelSettingChanged(boolean z2);

    default void setup(BiConsumer<Boolean, Integer> biConsumer, boolean z2) {
    }
}
