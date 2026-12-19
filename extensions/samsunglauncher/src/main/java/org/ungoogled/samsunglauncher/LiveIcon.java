package org.ungoogled.samsunglauncher;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.util.Log;

import java.lang.reflect.Method;

/**
 * Loads the Clock app's own live-icon implementation for One UI Home.
 *
 * <p>Samsung Clock exposes LiveIconLoader.getLiveIcon(Context, int, Resources) as a public
 * static method. Loading it from the Clock package preserves Samsung's icon assets and
 * theming; failures return null so One UI Home can keep using its normal launcher icon API.</p>
 */
public final class LiveIcon {
    private static final String TAG = "OneUiLiveIcon";
    private static final String CLOCK_PACKAGE = "com.sec.android.app.clockpackage";
    private static final String LOADER_CLASS = "com.sec.android.app.clockpackage.LiveIconLoader";

    private static volatile boolean successLogged;
    private static volatile boolean failureLogged;

    private LiveIcon() {
    }

    /**
     * Returns a fresh Clock icon snapshot, or null to use LauncherActivityInfo's platform icon.
     */
    public static Drawable getSamsungClockIcon(Context launcherContext) {
        if (launcherContext == null) return null;

        try {
            Context clockContext = launcherContext.createPackageContext(
                    CLOCK_PACKAGE,
                    Context.CONTEXT_INCLUDE_CODE | Context.CONTEXT_IGNORE_SECURITY
            );
            Class<?> loader = clockContext.getClassLoader().loadClass(LOADER_CLASS);
            Method getLiveIcon = loader.getMethod(
                    "getLiveIcon",
                    Context.class,
                    int.class,
                    Resources.class
            );

            // Pass the launcher's context so Settings.System and the active icon theme are resolved
            // in the same user as the launcher. A null Resources argument asks Samsung's loader
            // to resolve the Clock package resources itself.
            Object result = getLiveIcon.invoke(null, launcherContext, 0, null);
            if (!(result instanceof Drawable)) {
                logFailure("Samsung LiveIconLoader returned no Drawable", null);
                return null;
            }

            if (!successLogged) {
                synchronized (LiveIcon.class) {
                    if (!successLogged) {
                        Log.i(TAG, "Samsung Clock LiveIconLoader is active");
                        successLogged = true;
                    }
                }
            }
            return (Drawable) result;
        } catch (Exception | LinkageError error) {
            logFailure("Could not load Samsung Clock LiveIconLoader; using the platform icon", error);
            return null;
        }
    }

    private static void logFailure(String message, Throwable error) {
        synchronized (LiveIcon.class) {
            if (failureLogged) return;
            failureLogged = true;
            Log.w(TAG, message, error);
        }
    }
}
