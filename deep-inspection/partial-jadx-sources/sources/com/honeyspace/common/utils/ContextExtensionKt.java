package com.honeyspace.common.utils;

import android.content.Context;
import android.content.ContextWrapper;
import com.honeyspace.common.plugin.PluginContextWrapper;
import gi.k;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class ContextExtensionKt {
    public static final Context getHomeAppContext(Context context) {
        Context homeAppContext;
        k.m(context, "<this>");
        PluginContextWrapper pluginContextWrapper = context instanceof PluginContextWrapper ? (PluginContextWrapper) context : null;
        if (pluginContextWrapper != null && (homeAppContext = pluginContextWrapper.getHomeAppContext()) != null) {
            return homeAppContext;
        }
        ContextWrapper contextWrapper = context instanceof ContextWrapper ? (ContextWrapper) context : null;
        Context baseContext = contextWrapper != null ? contextWrapper.getBaseContext() : null;
        PluginContextWrapper pluginContextWrapper2 = baseContext instanceof PluginContextWrapper ? (PluginContextWrapper) baseContext : null;
        if (pluginContextWrapper2 != null) {
            return pluginContextWrapper2;
        }
        Context applicationContext = context.getApplicationContext();
        k.l(applicationContext, "applicationContext");
        return applicationContext;
    }

    public static final Context getHomeContext(Context context) {
        WeakReference<Context> homeContext;
        k.m(context, "<this>");
        Context context2 = null;
        PluginContextWrapper pluginContextWrapper = context instanceof PluginContextWrapper ? (PluginContextWrapper) context : null;
        if (pluginContextWrapper != null && (homeContext = pluginContextWrapper.getHomeContext()) != null) {
            context2 = homeContext.get();
        }
        return context2 == null ? context : context2;
    }

    public static final boolean isCoverDisplay(Context context) {
        k.m(context, "<this>");
        return context.getResources().getConfiguration().semDisplayDeviceType == 5;
    }

    public static final boolean isMainDisplay(Context context) {
        k.m(context, "<this>");
        return context.getResources().getConfiguration().semDisplayDeviceType == 0;
    }
}
