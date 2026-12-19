package com.sec.android.app.launcher.plugins.apptray;

import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.annotations.ProvidesInterface;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
@ProvidesInterface(action = AppsPageLoopingPlugin.ACTION, version = 2)
public interface AppsPageLoopingPlugin extends Plugin {
    public static final String ACTION = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_APPS_PAGE_LOOPING";
    public static final int VERSION = 2;

    default void setup(Consumer<Boolean> consumer) {
    }
}
