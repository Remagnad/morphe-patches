package com.sec.android.app.launcher.plugins.home;

import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.annotations.ProvidesInterface;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
@ProvidesInterface(action = ExpandableHomeGrid.ACTION, version = 2)
public interface ExpandableHomeGrid extends Plugin {
    public static final String ACTION = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_EXPANDABLE_HOME_GRID";
    public static final int VERSION = 2;

    void disablePreference();

    int getHomeNumColumns();

    int getHomeNumRows();

    boolean isWidgetResize();

    void setCurrentHomeGrid(int i6, int i10);

    void setCurrentWidgetResize(boolean z2);

    void setup(Consumer<Boolean> consumer);
}
