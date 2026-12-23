package org.ungoogled.samsunglauncher;

import android.content.Context;
import android.graphics.drawable.Drawable;

import java.lang.reflect.Method;

/** Loads Samsung Calendar's native live-icon drawable. */
public final class CalendarLiveIcon {
    private static final String CALENDAR_PACKAGE = "com.samsung.android.calendar";
    private static final String LOADER_CLASS = "com.samsung.android.calendar.LiveIconLoader";

    private CalendarLiveIcon() {
    }

    /** Returns null when Calendar's native loader is unavailable. */
    public static Drawable getSamsungCalendarIcon(Context launcherContext) {
        if (launcherContext == null) return null;

        try {
            Context calendarContext = launcherContext.createPackageContext(
                    CALENDAR_PACKAGE,
                    Context.CONTEXT_INCLUDE_CODE | Context.CONTEXT_IGNORE_SECURITY
            );
            Class<?> loader = calendarContext.getClassLoader().loadClass(LOADER_CLASS);
            Method method = loader.getMethod("getLiveIcon", Context.class);

            Object icon = method.invoke(null, launcherContext);
            return icon instanceof Drawable ? (Drawable) icon : null;
        } catch (Exception | LinkageError ignored) {
            return null;
        }
    }
}
