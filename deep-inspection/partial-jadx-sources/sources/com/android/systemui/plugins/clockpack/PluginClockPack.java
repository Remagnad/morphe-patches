package com.android.systemui.plugins.clockpack;

import android.os.Bundle;
import android.view.ViewGroup;
import com.android.systemui.plugins.Plugin;
import com.android.systemui.plugins.annotations.ProvidesInterface;
import com.android.systemui.plugins.aod.PluginAOD;
import com.android.systemui.plugins.aod.PluginAODSystemUIConfiguration;
import java.io.PrintWriter;

/* JADX INFO: loaded from: classes.dex */
@ProvidesInterface(action = PluginClockPack.ACTION, version = 1)
public interface PluginClockPack extends Plugin {
    public static final String ACTION = "com.samsung.systemui.action.PLUGIN_CLOCK_PACK";
    public static final int VERSION = 1;

    void dump(PrintWriter printWriter);

    boolean needDozeAlwaysOn();

    void onChargingAnimStarted(boolean z2);

    void onDreamingStarted(ViewGroup viewGroup, PluginAODSystemUIConfiguration pluginAODSystemUIConfiguration);

    void onDreamingStopped();

    void onSystemUIConfigurationChanged(PluginAODSystemUIConfiguration pluginAODSystemUIConfiguration);

    void requestMODState(int i6, boolean z2);

    Bundle sendExtraData(Bundle bundle);

    void setAODPluginCallback(PluginAOD.Callback callback);

    void setAODUICallback(PluginAOD.UICallback uICallback);
}
