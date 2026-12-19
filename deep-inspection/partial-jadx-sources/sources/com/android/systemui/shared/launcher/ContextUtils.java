package com.android.systemui.shared.launcher;

import android.app.IApplicationThread;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.UserHandle;
import android.window.WindowContext;

/* JADX INFO: loaded from: classes.dex */
public class ContextUtils {
    public static IApplicationThread getIApplicationThread(Context context) {
        return context.getIApplicationThread();
    }

    public static int getUserId(Context context) {
        return context.getUserId();
    }

    public static void releaseWindowContext(Context context) {
        if (context instanceof WindowContext) {
            ((WindowContext) context).release();
        }
    }

    public static void startActivityAsUser(Context context, Intent intent, Bundle bundle, UserHandle userHandle) {
        context.startActivityAsUser(intent, bundle, userHandle);
    }
}
