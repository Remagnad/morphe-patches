package com.sec.android.app.launcher.plugins.folder;

import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.annotations.ProvidesInterface;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
@ProvidesInterface(action = FolderSettingPlugin.ACTION, version = 1)
public interface FolderSettingPlugin extends Plugin, FolderControllable {
    public static final String ACTION = "com.sec.android.app.launcher.action.PLUGIN_FOLDER_SETTING";
    public static final int VERSION = 1;

    public interface FolderBgSetting {
        default boolean bgBlurEnabled() {
            return false;
        }

        default boolean bgColorEnabled() {
            return false;
        }
    }

    default void setup(Consumer<FolderBgSetting> consumer) {
    }
}
