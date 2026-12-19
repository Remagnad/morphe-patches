package com.sec.android.app.launcher.plugins.model;

import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.annotations.ProvidesInterface;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
@ProvidesInterface(action = BackupLayout.ACTION, version = 2)
public interface BackupLayout extends Plugin {
    public static final String ACTION = "com.sec.android.app.launcher.action.PLUGIN_BACKUP_LAYOUT";
    public static final int VERSION = 2;

    public static class BackupLayoutInfo {
        public int mFrequency;
        public boolean mIsEnabled;
        public String mPath;
    }

    public static class RestoreLayoutInfo {
        public String mFileName;
        public String mPath;
    }

    default void backupComplete() {
    }

    default void init() {
    }

    @Override // com.sec.android.app.launcher.plugins.Plugin
    default void onDestroy() {
    }

    boolean onRequestPermissionResult(int i6, boolean z2);

    default void restoreComplete() {
    }

    default void setup(Consumer consumer, Consumer<BackupLayoutInfo> consumer2, Consumer<RestoreLayoutInfo> consumer3, boolean z2) {
    }
}
