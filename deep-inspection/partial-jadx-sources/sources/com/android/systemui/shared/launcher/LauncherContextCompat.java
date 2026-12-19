package com.android.systemui.shared.launcher;

import android.content.Context;
import android.os.Handler;

/* JADX INFO: loaded from: classes.dex */
public class LauncherContextCompat {
    public static Handler getMainThreadHandler(Context context) {
        return context.getMainThreadHandler();
    }
}
