package com.sec.android.app.launcher.plugins.apptray;

import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.annotations.ProvidesInterface;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
@ProvidesInterface(action = BackgroundDimControlPlugin.ACTION, version = 2)
public interface BackgroundDimControlPlugin extends Plugin {
    public static final String ACTION = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_BACKGROUND_DIM_CONTROL";
    public static final int INVALID_TRANSPARENCY = -1;
    public static final int VERSION = 2;

    int getDimColorFromHomeUp();

    default int getDimTransparencyFromHomeUp() {
        return -1;
    }

    default void setup(Consumer<Boolean> consumer) {
    }
}
