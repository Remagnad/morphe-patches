package com.sec.android.app.launcher.plugins.gts;

import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.annotations.ProvidesInterface;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
@ProvidesInterface(action = GtsRequestProvider.ACTION, version = 1)
public interface GtsRequestProvider extends Plugin {
    public static final String ACTION = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_GTS";
    public static final int RECREATE_CODE = 1000;
    public static final int VERSION = 1;

    default void setProviderCallback(Consumer<Integer> consumer) {
    }
}
