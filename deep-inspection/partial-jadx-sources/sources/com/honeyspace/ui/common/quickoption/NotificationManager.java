package com.honeyspace.ui.common.quickoption;

import android.app.ActivityOptions;
import android.app.PendingIntent;
import android.content.Context;
import android.os.Build;
import android.os.Bundle;
import android.service.notification.StatusBarNotification;
import android.view.Display;
import com.android.systemui.plugins.subscreen.SubRoom;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import java.util.List;
import javax.inject.Inject;
import javax.inject.Singleton;

/* JADX INFO: loaded from: classes2.dex */
@Singleton
public final class NotificationManager implements LogTag {
    private final String tag = "NotificationManager";
    private um.c _latestActiveNotification = NotificationManager$_latestActiveNotification$1.INSTANCE;
    private um.a callOnExecuteNotification = NotificationManager$callOnExecuteNotification$1.INSTANCE;
    private um.c _updateQuickOptionPopup = NotificationManager$_updateQuickOptionPopup$1.INSTANCE;
    private um.c _cancelNotification = NotificationManager$_cancelNotification$1.INSTANCE;

    @Inject
    public NotificationManager() {
    }

    public final void cancelNotification(StatusBarNotification statusBarNotification) {
        k.m(statusBarNotification, SubRoom.EXTRA_VALUE_NOTIFICATION);
        LogTagBuildersKt.info(this, "cancelNotification, notificationKey = " + statusBarNotification.getKey());
        um.c cVar = this._cancelNotification;
        String key = statusBarNotification.getKey();
        k.l(key, "notification.key");
        cVar.invoke(key);
        this._updateQuickOptionPopup.invoke(statusBarNotification);
    }

    public final void executeNotification(Context context, StatusBarNotification statusBarNotification) {
        Bundle bundle;
        k.m(context, "context");
        k.m(statusBarNotification, SubRoom.EXTRA_VALUE_NOTIFICATION);
        LogTagBuildersKt.info(this, "executeNotification, notification = " + statusBarNotification);
        PendingIntent pendingIntent = statusBarNotification.getNotification().contentIntent;
        if (Build.VERSION.SDK_INT >= 34) {
            ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
            Display display = context.getDisplay();
            if (display != null) {
                activityOptionsMakeBasic.setLaunchDisplayId(display.getDisplayId());
                activityOptionsMakeBasic.setPendingIntentBackgroundActivityStartMode(1);
            }
            if (pendingIntent != null) {
                if (activityOptionsMakeBasic != null) {
                    try {
                        bundle = activityOptionsMakeBasic.toBundle();
                    } catch (PendingIntent.CanceledException e3) {
                        LogTagBuildersKt.info(this, "CanceledException " + e3);
                    }
                } else {
                    bundle = null;
                }
                pendingIntent.send(null, 0, null, null, null, null, bundle);
            }
        } else {
            try {
                pendingIntent.send();
            } catch (PendingIntent.CanceledException e10) {
                LogTagBuildersKt.info(this, "CanceledException " + e10);
            }
        }
        this.callOnExecuteNotification.mo181invoke();
        cancelNotification(statusBarNotification);
    }

    public final List<StatusBarNotification> getActiveNotification(String str) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        return (List) this._latestActiveNotification.invoke(str);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void onCancelNotification(um.c cVar) {
        k.m(cVar, "callback");
        this._cancelNotification = cVar;
    }

    public final void onExecuteNotification(um.a aVar) {
        k.m(aVar, "callback");
        this.callOnExecuteNotification = aVar;
    }

    public final void onUpdateQuickOptionPopup(um.c cVar) {
        k.m(cVar, "callback");
        this._updateQuickOptionPopup = cVar;
    }

    public final void setActiveNotificationProvider(um.c cVar) {
        k.m(cVar, "provider");
        this._latestActiveNotification = cVar;
    }
}
