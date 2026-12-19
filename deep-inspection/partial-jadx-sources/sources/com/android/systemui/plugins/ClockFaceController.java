package com.android.systemui.plugins;

import android.view.View;
import com.android.systemui.log.LogBuffer;

/* JADX INFO: loaded from: classes.dex */
public interface ClockFaceController {
    ClockAnimations getAnimations();

    ClockFaceConfig getConfig();

    ClockFaceEvents getEvents();

    LogBuffer getLogBuffer();

    View getView();

    void setLogBuffer(LogBuffer logBuffer);
}
