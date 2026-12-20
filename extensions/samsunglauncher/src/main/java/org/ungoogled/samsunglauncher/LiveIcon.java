package org.ungoogled.samsunglauncher;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.util.Log;

import java.lang.reflect.Method;

/** Loads Samsung Clock's live-icon snapshot. */
public final class LiveIcon {
    private static final String TAG = "OneUiLiveIcon";
    private static final String CLOCK_PACKAGE = "com.sec.android.app.clockpackage";
    private static final String LOADER_CLASS = "com.sec.android.app.clockpackage.LiveIconLoader";

    private static boolean successLogged;
    private static boolean failureLogged;

    private LiveIcon() {
    }

    /** Returns null when Clock's loader is unavailable. */
    public static Drawable getSamsungClockIcon(Context launcherContext) {
        if (launcherContext == null) return null;

        try {
            Context clockContext = launcherContext.createPackageContext(
                    CLOCK_PACKAGE,
                    Context.CONTEXT_INCLUDE_CODE | Context.CONTEXT_IGNORE_SECURITY
            );
            Class<?> loader = clockContext.getClassLoader().loadClass(LOADER_CLASS);
            Method method = loader.getMethod(
                    "getLiveIcon",
                    Context.class,
                    int.class,
                    Resources.class
            );

            // Keep Clock's user and icon-theme context.
            Object icon = method.invoke(null, launcherContext, 0, null);
            if (!(icon instanceof Drawable)) {
                logFailure("LiveIconLoader returned no Drawable", null);
                return null;
            }

            logSuccess();
            return (Drawable) icon;
        } catch (Exception | LinkageError error) {
            logFailure("Could not load Samsung Clock LiveIconLoader", error);
            return null;
        }
    }

    private static synchronized void logSuccess() {
        if (successLogged) return;
        successLogged = true;
        Log.i(TAG, "Samsung Clock live icon loader is active");
    }

    private static synchronized void logFailure(String message, Throwable error) {
        if (failureLogged) return;
        failureLogged = true;
        Log.w(TAG, message + "; using the platform icon", error);
    }
}
