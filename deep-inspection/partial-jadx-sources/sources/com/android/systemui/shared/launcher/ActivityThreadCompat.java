package com.android.systemui.shared.launcher;

import android.app.ActivityThread;
import android.app.IApplicationThread;

/* JADX INFO: loaded from: classes.dex */
public class ActivityThreadCompat {
    public static IApplicationThread getApplicationThread() {
        return ActivityThread.currentActivityThread().getApplicationThread();
    }
}
