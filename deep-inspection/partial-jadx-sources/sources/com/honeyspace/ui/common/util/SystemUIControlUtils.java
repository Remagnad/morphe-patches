package com.honeyspace.ui.common.util;

import android.util.Log;
import android.view.Window;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class SystemUIControlUtils {
    public static final SystemUIControlUtils INSTANCE = new SystemUIControlUtils();
    private static final String TAG = "SystemUIControlUtils";

    private SystemUIControlUtils() {
    }

    private final void toggleFullScreen(Window window, boolean z2) {
        Log.i(TAG, "toggleFullScreen, " + z2 + ", " + window);
        boolean z3 = (window.getAttributes().flags & 1024) != 0;
        if (!z3 && z2) {
            window.addFlags(1024);
        } else {
            if (!z3 || z2) {
                return;
            }
            window.clearFlags(1024);
        }
    }

    public final void hideNavigationBar(Window window) {
        k.m(window, "window");
        Log.i(TAG, "hideNavigationBar, " + window);
        int systemUiVisibility = window.getDecorView().getSystemUiVisibility();
        int i6 = systemUiVisibility | 2;
        if (i6 != systemUiVisibility) {
            window.getDecorView().setSystemUiVisibility(i6);
        }
    }

    public final void hideStatusBar(Window window) {
        k.m(window, "window");
        Log.i(TAG, "hideStatusBar, " + window);
        int systemUiVisibility = window.getDecorView().getSystemUiVisibility();
        int i6 = systemUiVisibility | 4;
        if (i6 != systemUiVisibility) {
            window.getDecorView().setSystemUiVisibility(i6);
        }
    }

    public final void showNavigationBar(Window window) {
        k.m(window, "window");
        Log.i(TAG, "showNavigationBar, " + window);
        int systemUiVisibility = window.getDecorView().getSystemUiVisibility();
        int i6 = systemUiVisibility & (-3);
        if (i6 != systemUiVisibility) {
            window.getDecorView().setSystemUiVisibility(i6);
        }
    }

    public final void showStatusBar(Window window) {
        k.m(window, "window");
        Log.i(TAG, "showStatusBar, " + window);
        toggleFullScreen(window, false);
        int systemUiVisibility = window.getDecorView().getSystemUiVisibility();
        int i6 = systemUiVisibility & (-5);
        if (i6 != systemUiVisibility) {
            window.getDecorView().setSystemUiVisibility(i6);
        }
    }
}
