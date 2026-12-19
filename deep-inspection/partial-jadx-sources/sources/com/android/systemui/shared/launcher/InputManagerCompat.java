package com.android.systemui.shared.launcher;

import android.hardware.input.InputManager;
import android.view.InputEvent;

/* JADX INFO: loaded from: classes.dex */
public class InputManagerCompat {
    public static final int INJECT_INPUT_EVENT_MODE_ASYNC = 0;

    public static boolean injectInputEvent(InputEvent inputEvent, int i6) {
        return InputManager.getInstance().injectInputEvent(inputEvent, i6, -1);
    }
}
