package com.android.wm.shell.util;

/* JADX INFO: loaded from: classes.dex */
public class StageUtils {
    public static int convertStagePositionToDockSide(int i6) {
        if (i6 == 8) {
            return 1;
        }
        if (i6 == 16) {
            return 2;
        }
        if (i6 != 32) {
            return i6 != 64 ? -1 : 4;
        }
        return 3;
    }

    public static int convertStageTypeToWindowConfig(int i6) {
        if (i6 == 0) {
            return 1;
        }
        if (i6 != 1) {
            return i6 != 2 ? 0 : 4;
        }
        return 2;
    }

    public static int getMultiSplitLaunchPosition(boolean z2, int i6) {
        if (i6 == 0) {
            return z2 ? 96 : 48;
        }
        if (z2) {
            return (i6 & 8) != 0 ? 24 : 96;
        }
        return (i6 & 16) != 0 ? 48 : 72;
    }
}
