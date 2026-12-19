package com.android.systemui.shared.launcher;

import android.app.ActivityOptions;
import android.app.ActivityTaskManager;
import android.app.PendingIntent;
import android.appwidget.AppWidgetHostView;
import android.content.Intent;
import android.os.IBinder;
import android.os.RemoteException;
import android.util.Log;
import android.util.Pair;
import android.view.View;
import android.widget.RemoteViews;
import java.util.function.Function;

/* JADX INFO: loaded from: classes.dex */
public class QuickstepInteractionHandlerCompat implements RemoteViews.InteractionHandler {
    private static final String TAG = "QuickstepInteractionHandler";
    private final Function<View, AppWidgetHostView> mFindHostViewAncestorFunc;
    private final Function<AppWidgetHostView, ActivityOptions> mGetActivityLaunchOptionsFunc;
    private final Function<AppWidgetHostView, IBinder> mGetLaunchCookieFunc;

    public QuickstepInteractionHandlerCompat(Function<AppWidgetHostView, ActivityOptions> function, Function<View, AppWidgetHostView> function2, Function<AppWidgetHostView, IBinder> function3) {
        this.mGetActivityLaunchOptionsFunc = function;
        this.mFindHostViewAncestorFunc = function2;
        this.mGetLaunchCookieFunc = function3;
    }

    private AppWidgetHostView findHostViewAncestor(View view) {
        return this.mFindHostViewAncestorFunc.apply(view);
    }

    private ActivityOptions getActivityLaunchOptions(AppWidgetHostView appWidgetHostView) {
        return this.mGetActivityLaunchOptionsFunc.apply(appWidgetHostView);
    }

    private IBinder getLaunchCookie(AppWidgetHostView appWidgetHostView) {
        return this.mGetLaunchCookieFunc.apply(appWidgetHostView);
    }

    public boolean onInteraction(View view, PendingIntent pendingIntent, RemoteViews.RemoteResponse remoteResponse) {
        AppWidgetHostView appWidgetHostViewFindHostViewAncestor = findHostViewAncestor(view);
        if (appWidgetHostViewFindHostViewAncestor == null) {
            Log.e(TAG, "View did not have a LauncherAppWidgetHostView ancestor.");
            return RemoteViews.startPendingIntent(appWidgetHostViewFindHostViewAncestor, pendingIntent, remoteResponse.getLaunchOptions(view));
        }
        Pair launchOptions = remoteResponse.getLaunchOptions(view);
        ActivityOptions activityLaunchOptions = getActivityLaunchOptions(appWidgetHostViewFindHostViewAncestor);
        IBinder launchCookie = getLaunchCookie(appWidgetHostViewFindHostViewAncestor);
        if (!pendingIntent.isActivity()) {
            try {
                ActivityTaskManager.getService().registerRemoteTransitionForNextActivityStart(pendingIntent.getCreatorPackage(), activityLaunchOptions.getRemoteAnimationAdapter(), launchCookie, activityLaunchOptions.getRemoteTransition());
            } catch (RemoteException unused) {
            }
        }
        activityLaunchOptions.setPendingIntentLaunchFlags(268435456);
        return RemoteViews.startPendingIntent(appWidgetHostViewFindHostViewAncestor, pendingIntent, Pair.create((Intent) launchOptions.first, activityLaunchOptions));
    }
}
