package com.android.systemui.unfold.updates;

import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public final class DeviceFoldStateProviderKt {
    public static final float FULLY_OPEN_THRESHOLD_DEGREES = 15.0f;
    public static final float HINGE_ANGLE_CHANGE_THRESHOLD_DEGREES = 7.5f;
    public static final int START_CLOSING_ON_APPS_THRESHOLD_DEGREES = 60;
    private static final String TAG = "DeviceFoldProvider";
    private static final boolean DEBUG = Log.isLoggable(TAG, 3);

    public static /* synthetic */ void getFULLY_OPEN_THRESHOLD_DEGREES$annotations() {
    }

    public static /* synthetic */ void getHINGE_ANGLE_CHANGE_THRESHOLD_DEGREES$annotations() {
    }

    public static /* synthetic */ void getSTART_CLOSING_ON_APPS_THRESHOLD_DEGREES$annotations() {
    }

    public static final String name(int i6) {
        if (i6 == 0) {
            return "START_OPENING";
        }
        if (i6 == 1) {
            return "START_CLOSING";
        }
        if (i6 == 2) {
            return "FINISH_HALF_OPEN";
        }
        if (i6 != 3) {
            return i6 != 4 ? "UNKNOWN" : "FINISH_CLOSED";
        }
        return "FINISH_FULL_OPEN";
    }
}
