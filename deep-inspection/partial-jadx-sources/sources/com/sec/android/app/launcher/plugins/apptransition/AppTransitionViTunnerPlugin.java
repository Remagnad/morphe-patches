package com.sec.android.app.launcher.plugins.apptransition;

import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.annotations.ProvidesInterface;
import java.util.ArrayList;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes2.dex */
@ProvidesInterface(action = AppTransitionViTunnerPlugin.ACTION, version = 1)
public interface AppTransitionViTunnerPlugin extends Plugin {
    public static final String ACTION = "com.sec.android.app.launcher.action.HOMESCREEN_PLUGIN_APP_TANSITION_VI_TUNNER";
    public static final int VERSION = 1;

    int getAnimDelay(int i6);

    int getAnimDuration(int i6);

    boolean getAnimationOption(int i6);

    float getFrom(int i6);

    ArrayList<String> getInterpolator(int i6);

    float getTo(int i6);

    void setUpdateCallback(Consumer<Boolean> consumer);
}
