package com.sec.android.app.launcher.plugins.apptray;

import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.annotations.ProvidesInterface;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
@ProvidesInterface(action = ExpandableAppsGrid.ACTION, version = 2)
public interface ExpandableAppsGrid extends Plugin {
    public static final String ACTION = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_EXPANDABLE_APPS_GRID";
    public static final int VERSION = 2;

    int getAppsNumColumns();

    int getAppsNumRows();

    void setCurrentAppsGrid(int i6, int i10);

    void setup(Consumer<Boolean> consumer);
}
