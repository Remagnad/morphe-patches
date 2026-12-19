package com.android.systemui.shared.hardware;

import android.view.InputDevice;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class InputDeviceKt {
    public static final boolean isAnyStylusSource(InputDevice inputDevice) {
        k.m(inputDevice, "<this>");
        return inputDevice.supportsSource(16386);
    }

    public static final boolean isExternalStylusSource(InputDevice inputDevice) {
        k.m(inputDevice, "<this>");
        return isAnyStylusSource(inputDevice) && inputDevice.isExternal();
    }

    public static final boolean isInternalStylusSource(InputDevice inputDevice) {
        k.m(inputDevice, "<this>");
        return isAnyStylusSource(inputDevice) && !inputDevice.isExternal();
    }
}
