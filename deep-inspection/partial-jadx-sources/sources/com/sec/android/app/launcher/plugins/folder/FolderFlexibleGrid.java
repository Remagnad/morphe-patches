package com.sec.android.app.launcher.plugins.folder;

import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.annotations.ProvidesInterface;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
@ProvidesInterface(action = FolderFlexibleGrid.ACTION, version = 2)
public interface FolderFlexibleGrid extends Plugin, FolderControllable {
    public static final String ACTION = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_FOLDER_FLEXIBLE_GRID";
    public static final int VERSION = 2;

    int getFolderContainerXSize();

    int getFolderContainerYSize();

    int getFolderIconXSize();

    int getFolderIconYSize();

    void setCurrentFolderGrid(int i6, int i10);

    default void setEnabled(boolean z2) {
    }

    void setup(Consumer<Boolean> consumer);
}
