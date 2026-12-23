package org.ungoogled.samsunglauncher;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.util.Log;

import java.lang.reflect.Method;

/** Loads Samsung Calendar's native live-icon drawable. */
public final class CalendarLiveIcon {
    private static final String TAG = "OneUiLiveIcon";
    private static final String CALENDAR_PACKAGE = "com.samsung.android.calendar";
    private static final String LOADER_CLASS = "com.samsung.android.calendar.LiveIconLoader";

    private static boolean attemptLogged;
    private static boolean successLogged;
    private static boolean failureLogged;

    private CalendarLiveIcon() {
    }

    /**
     * Returns null when Calendar's live-icon loader is unavailable.
     *
     * The launcher context is passed to Samsung's loader so its icon density and theme metrics
     * match One UI Home. The extension manifest explicitly exposes Calendar to PackageManager
     * because the native loader calls getApplicationInfo() and getResourcesForApplication().
     */
    public static Drawable getSamsungCalendarIcon(Context launcherContext) {
        if (launcherContext == null) return null;
        logAttempt();

        try {
            Context calendarContext = launcherContext.createPackageContext(
                    CALENDAR_PACKAGE,
                    Context.CONTEXT_INCLUDE_CODE | Context.CONTEXT_IGNORE_SECURITY
            );
            Class<?> loader = calendarContext.getClassLoader().loadClass(LOADER_CLASS);
            Method method = loader.getMethod("getLiveIcon", Context.class);

            Object icon = method.invoke(null, launcherContext);
            if (!(icon instanceof Drawable)) {
                logFailure("LiveIconLoader returned no Drawable", null);
                return null;
            }

            logSuccess(icon.getClass().getName());
            return (Drawable) icon;
        } catch (Exception | LinkageError error) {
            logFailure("Could not load Samsung Calendar LiveIconLoader", error);
            return null;
        }
    }

    private static synchronized void logAttempt() {
        if (attemptLogged) return;
        attemptLogged = true;
        Log.i(TAG, "Samsung Calendar live-icon hook reached");
    }

    private static synchronized void logSuccess(String drawableType) {
        if (successLogged) return;
        successLogged = true;
        Log.i(TAG, "Samsung Calendar live icon loader is active; drawable=" + drawableType);
    }

    private static synchronized void logFailure(String message, Throwable error) {
        if (failureLogged) return;
        failureLogged = true;
        Log.w(TAG, message + "; using the platform icon", error);
    }
}
