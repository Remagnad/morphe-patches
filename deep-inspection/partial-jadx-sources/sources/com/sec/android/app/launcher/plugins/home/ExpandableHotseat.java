package com.sec.android.app.launcher.plugins.home;

import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.annotations.ProvidesInterface;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
@ProvidesInterface(action = ExpandableHotseat.ACTION, version = 2)
public interface ExpandableHotseat extends Plugin {
    public static final String ACTION = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_EXPANDABLE_HOTSEAT";
    public static final int VERSION = 2;

    int getHotseastCount();

    void setCurrentHotseatCount(int i6);

    void setup(Consumer<Boolean> consumer);
}
