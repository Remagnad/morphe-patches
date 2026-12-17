package org.ungoogled.samsunglauncher;

import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.SystemClock;
import android.os.UserHandle;
import android.util.Log;

/**
 * Widget binding. A non-system home screen must request the user's widget-binding approval before a provider can be
 * bound. The diagnostics here make failures visible in logcat instead of silently swallowing them.
 */
public final class Widgets {
    private static final String TAG = "OneUiWidgets";
    private static long asked;

    private Widgets() {
    }

    public static boolean bind(AppWidgetManager manager, int id, ComponentName provider) {
        boolean bound = manager.bindAppWidgetIdIfAllowed(id, provider);
        return checked(manager, id, bound, provider, null);
    }

    public static boolean bind(AppWidgetManager manager, int id, ComponentName provider, Bundle options) {
        boolean bound = manager.bindAppWidgetIdIfAllowed(id, provider, options);
        return checked(manager, id, bound, provider, null);
    }

    public static boolean bind(AppWidgetManager manager, int id, UserHandle user, ComponentName provider, Bundle options) {
        boolean bound = manager.bindAppWidgetIdIfAllowed(id, user, provider, options);
        return checked(manager, id, bound, provider, user);
    }

    private static boolean checked(AppWidgetManager manager, int id, boolean bound, ComponentName provider, UserHandle user) {
        Log.i(TAG, "bind request: id=" + id + ", provider=" + provider + ", user=" + user + ", allowed=" + bound);
        if (bound) {
            try {
                AppWidgetProviderInfo info = manager.getAppWidgetInfo(id);
                if (info == null) {
                    Log.e(TAG, "bind returned true but getAppWidgetInfo(" + id + ") returned null");
                } else {
                    Log.i(TAG, "bound provider info: " + info.provider + ", configure=" + info.configure);
                }
            } catch (RuntimeException e) {
                Log.e(TAG, "unable to verify widget binding for id=" + id, e);
            }
            return true;
        }
        if (provider == null) {
            Log.e(TAG, "binding denied but provider is null; cannot request approval");
            return false;
        }

        // Several binds can fail together (for example, while restoring a layout): show only one approval prompt.
        long now = SystemClock.elapsedRealtime();
        if (asked != 0 && now - asked < 10_000) {
            Log.w(TAG, "permission request throttled for widget id=" + id);
            return false;
        }
        asked = now;

        Context c = App.context();
        if (c == null) {
            Log.e(TAG, "binding denied but application context is unavailable");
            return false;
        }

        Intent ask = new Intent(c, WidgetPermissionActivity.class)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                .putExtra(AppWidgetManager.EXTRA_APPWIDGET_PROVIDER, provider);
        if (user != null) ask.putExtra(AppWidgetManager.EXTRA_APPWIDGET_PROVIDER_PROFILE, user);
        try {
            c.startActivity(ask);
            Log.i(TAG, "started widget permission activity for " + provider);
        } catch (RuntimeException e) {
            Log.e(TAG, "failed to start widget permission activity for " + provider, e);
        }
        return false;
    }

    /**
     * One UI Home assumes getAppWidgetInfo always returns a provider. Android may return null when the ID is not bound
     * or is inaccessible to this host; in that case the widget simply has no configuration activity.
     */
    public static boolean isConfigurableWidget(Context context, int id) {
        if (context == null) {
            Log.e(TAG, "isConfigurableWidget called without a context (id=" + id + ")");
            return false;
        }
        try {
            AppWidgetManager manager = AppWidgetManager.getInstance(context);
            AppWidgetProviderInfo info = manager == null ? null : manager.getAppWidgetInfo(id);
            if (info == null) {
                Log.w(TAG, "widget provider info is null for id=" + id);
                return false;
            }
            boolean configurable = info.configure != null;
            Log.i(TAG, "widget id=" + id + ", provider=" + info.provider + ", configurable=" + configurable);
            return configurable;
        } catch (RuntimeException e) {
            Log.e(TAG, "failed to query widget provider info for id=" + id, e);
            return false;
        }
    }

    /**
     * AppWidgetHostViewReflection.getRemoteViewMode (16.0, 15.1): a widget view's mode, read from AppWidgetHostView's
     * hidden mViewMode. An installed app may not read it; the launcher then cast null to int and died while adding a
     * widget (15.1). Where it can't be read the view counts as showing its content (1).
     */
    public static int viewMode(android.appwidget.AppWidgetHostView view) {
        try {
            java.lang.reflect.Field mode = android.appwidget.AppWidgetHostView.class.getDeclaredField("mViewMode");
            mode.setAccessible(true);
            return mode.getInt(view);
        } catch (Throwable e) {
            return 1;
        }
    }
}
