package com.android.systemui.plugins.aod;

import android.graphics.Rect;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public interface PluginTspEventCallback {
    boolean containsTouchableRect(int i6, int i10);

    Rect getTouchableRect();

    int getTspEventAction();

    boolean isWakeUpAction();

    boolean onTspEvent(View view, PluginTspEvent pluginTspEvent);
}
