package com.android.systemui.shared.launcher;

import android.view.IWindowManager;
import android.view.WindowManagerGlobal;

/* JADX INFO: loaded from: classes.dex */
public class WindowManagerGlobalCompat {
    public static IWindowManager getWindowManagerService() {
        return WindowManagerGlobal.getWindowManagerService();
    }

    public static void setRecentsAppBehindSystemBars(boolean z2) {
        getWindowManagerService().setRecentsAppBehindSystemBars(z2);
    }
}
