package com.android.systemui.shared.system;

import android.text.TextUtils;
import android.view.View;
import com.android.internal.jank.InteractionJankMonitor;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

/* JADX INFO: loaded from: classes.dex */
public final class InteractionJankMonitorWrapper {
    public static final int CUJ_ALL_APPS_SCROLL = 26;
    public static final int CUJ_APP_CLOSE_TO_HOME = 9;
    public static final int CUJ_APP_CLOSE_TO_PIP = 10;
    public static final int CUJ_APP_LAUNCH_FROM_ICON = 8;
    public static final int CUJ_APP_LAUNCH_FROM_RECENTS = 7;
    public static final int CUJ_APP_LAUNCH_FROM_WIDGET = 27;
    public static final int CUJ_APP_SWIPE_TO_RECENTS = 66;
    public static final int CUJ_CLOSE_ALL_APPS_SWIPE = 67;
    public static final int CUJ_CLOSE_ALL_APPS_TO_HOME = 68;
    public static final int CUJ_LAUNCHER_UNLOCK_ENTRANCE_ANIMATION = 63;
    public static final int CUJ_OPEN_ALL_APPS = 25;
    public static final int CUJ_OPEN_SEARCH_RESULT = 71;
    public static final int CUJ_QUICK_SWITCH = 11;
    public static final int CUJ_RECENTS_SCROLLING = 65;
    public static final int CUJ_SPLIT_SCREEN_ENTER = 49;
    private static final String TAG = "JankMonitorWrapper";

    @Retention(RetentionPolicy.SOURCE)
    public @interface CujType {
    }

    public static void begin(View view, int i6) {
        InteractionJankMonitor.getInstance().begin(view, i6);
    }

    public static void cancel(int i6) {
        InteractionJankMonitor.getInstance().cancel(i6);
    }

    public static void end(int i6) {
        InteractionJankMonitor.getInstance().end(i6);
    }

    public static void begin(View view, int i6, long j10) {
        InteractionJankMonitor.getInstance().begin(InteractionJankMonitor.Configuration.Builder.withView(i6, view).setTimeout(j10));
    }

    public static void begin(View view, int i6, String str) {
        InteractionJankMonitor.Configuration.Builder builderWithView = InteractionJankMonitor.Configuration.Builder.withView(i6, view);
        if (!TextUtils.isEmpty(str)) {
            builderWithView.setTag(str);
        }
        InteractionJankMonitor.getInstance().begin(builderWithView);
    }
}
