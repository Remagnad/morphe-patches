package com.android.systemui.shared.controls;

import android.service.controls.ControlsManager;

/* JADX INFO: loaded from: classes.dex */
public class ControlsManagerWrapper {
    public int getVersion() {
        return new ControlsManager().getVersion();
    }

    public boolean hasFeature(String str) {
        return new ControlsManager().hasFeature(str);
    }
}
