package com.android.launcher3.notification;

import android.app.Notification;
import android.os.UserHandle;
import android.service.notification.NotificationListenerService;
import android.service.notification.StatusBarNotification;
import android.text.TextUtils;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.BadgeDataSource;
import com.honeyspace.sdk.source.entity.PackageKey;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.quickoption.NotificationManager;
import dagger.hilt.android.AndroidEntryPoint;
import gi.k;
import i4.e;
import java.util.ArrayList;
import javax.inject.Inject;
import w4.a;
import w4.b;

/* JADX INFO: loaded from: classes.dex */
@AndroidEntryPoint
public final class NotificationListener extends a implements LogTag {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static boolean f4831k;

    @Inject
    public BadgeDataSource badgeDataSource;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f4832j = "NotificationListener";

    @Inject
    public NotificationManager notificationManager;

    public final void a() {
        c().clear();
        LogTagBuildersKt.info(this, "notification count is initialized.");
        StatusBarNotification[] statusBarNotificationArrB = b();
        ArrayList<StatusBarNotification> arrayList = new ArrayList();
        for (StatusBarNotification statusBarNotification : statusBarNotificationArrB) {
            if (true ^ d(statusBarNotification)) {
                arrayList.add(statusBarNotification);
            }
        }
        for (StatusBarNotification statusBarNotification2 : arrayList) {
            BadgeDataSource badgeDataSourceC = c();
            String packageName = statusBarNotification2.getPackageName();
            k.l(packageName, "it.packageName");
            UserHandle user = statusBarNotification2.getUser();
            k.l(user, "it.user");
            PackageKey packageKey = new PackageKey(packageName, user);
            String key = statusBarNotification2.getKey();
            k.l(key, "it.key");
            int i6 = statusBarNotification2.getNotification().number;
            badgeDataSourceC.update(packageKey, key, 1 < i6 ? i6 : 1, statusBarNotification2.getNotification().number == -100, false);
        }
        c().notifyAllPackages();
    }

    public final StatusBarNotification[] b() {
        try {
            StatusBarNotification[] activeNotifications = getActiveNotifications(null);
            k.l(activeNotifications, "{\n            getActiveN…fications(keys)\n        }");
            return activeNotifications;
        } catch (SecurityException e3) {
            LogTagBuildersKt.warn(this, "Security Exception when getting active notifications. " + e3);
            return new StatusBarNotification[0];
        }
    }

    public final BadgeDataSource c() {
        BadgeDataSource badgeDataSource = this.badgeDataSource;
        if (badgeDataSource != null) {
            return badgeDataSource;
        }
        k.Z("badgeDataSource");
        throw null;
    }

    public final boolean d(StatusBarNotification statusBarNotification) {
        if (statusBarNotification == null || statusBarNotification.getNotification() == null) {
            LogTagBuildersKt.info(this, "invalid notification: statusBarNotification is invalid: " + (statusBarNotification == null));
            return true;
        }
        NotificationListenerService.Ranking ranking = new NotificationListenerService.Ranking();
        getCurrentRanking().getRanking(statusBarNotification.getKey(), ranking);
        if (!ranking.canShowBadge()) {
            LogTagBuildersKt.info(this, "invalid notification: " + statusBarNotification.getPackageName() + " " + statusBarNotification.getUser() + ": canShowBadge is false");
            return true;
        }
        if (ranking.getChannel().getId().equals("miscellaneous") && (statusBarNotification.getNotification().flags & 2) != 0) {
            LogTagBuildersKt.info(this, "invalid notification: " + statusBarNotification.getPackageName() + " " + statusBarNotification.getUser() + ": special filtering for the default, legacy Miscellaneous channel");
            return true;
        }
        boolean z2 = (statusBarNotification.getNotification().flags & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0;
        boolean zIsEmpty = TextUtils.isEmpty(statusBarNotification.getNotification().extras.getCharSequence("android.title")) & TextUtils.isEmpty(statusBarNotification.getNotification().extras.getCharSequence("android.text"));
        if (!z2 && !zIsEmpty) {
            return false;
        }
        LogTagBuildersKt.info(this, "invalid notification: " + statusBarNotification.getPackageName() + " " + statusBarNotification.getUser() + ": isGroup=" + z2 + ", isMissing=" + zIsEmpty);
        return true;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f4832j;
    }

    @Override // android.service.notification.NotificationListenerService
    public final void onListenerConnected() {
        super.onListenerConnected();
        LogTagBuildersKt.info(this, "onListenerConnected");
        f4831k = true;
        NotificationManager notificationManager = this.notificationManager;
        if (notificationManager == null) {
            k.Z("notificationManager");
            throw null;
        }
        notificationManager.setActiveNotificationProvider(new b(this, 0));
        NotificationManager notificationManager2 = this.notificationManager;
        if (notificationManager2 == null) {
            k.Z("notificationManager");
            throw null;
        }
        notificationManager2.onCancelNotification(new b(this, 1));
        c().registerBadgeObserver();
        try {
            a();
        } catch (SecurityException e3) {
            LogTagBuildersKt.errorInfo(this, "SecurityException when reading activeNotifications: " + e3);
        }
    }

    @Override // android.service.notification.NotificationListenerService
    public final void onListenerDisconnected() {
        super.onListenerDisconnected();
        f4831k = false;
        c().unregisterBadgeObserver();
        LogTagBuildersKt.info(this, "onListenerDisconnected");
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.service.notification.NotificationListenerService
    public final void onNotificationPosted(StatusBarNotification statusBarNotification) {
        super.onNotificationPosted(statusBarNotification);
        if (statusBarNotification == null) {
            return;
        }
        String packageName = statusBarNotification.getPackageName();
        String key = statusBarNotification.getKey();
        Notification notification = statusBarNotification.getNotification();
        Integer numValueOf = notification != null ? Integer.valueOf(notification.number) : null;
        StringBuilder sbM = e.m("onNotificationPosted ", packageName, ": ", key, ": ");
        sbM.append(numValueOf);
        LogTagBuildersKt.info(this, sbM.toString());
        if (d(statusBarNotification)) {
            BadgeDataSource badgeDataSourceC = c();
            String packageName2 = statusBarNotification.getPackageName();
            k.l(packageName2, "sbn.packageName");
            UserHandle user = statusBarNotification.getUser();
            k.l(user, "sbn.user");
            PackageKey packageKey = new PackageKey(packageName2, user);
            String key2 = statusBarNotification.getKey();
            k.l(key2, "sbn.key");
            int i6 = statusBarNotification.getNotification().number;
            badgeDataSourceC.remove(packageKey, key2, 1 < i6 ? i6 : 1);
            return;
        }
        BadgeDataSource badgeDataSourceC2 = c();
        String packageName3 = statusBarNotification.getPackageName();
        k.l(packageName3, "sbn.packageName");
        UserHandle user2 = statusBarNotification.getUser();
        k.l(user2, "sbn.user");
        PackageKey packageKey2 = new PackageKey(packageName3, user2);
        String key3 = statusBarNotification.getKey();
        k.l(key3, "sbn.key");
        int i10 = statusBarNotification.getNotification().number;
        badgeDataSourceC2.update(packageKey2, key3, 1 < i10 ? i10 : 1, statusBarNotification.getNotification().number != -100 ? 0 : 1, true);
    }

    @Override // android.service.notification.NotificationListenerService
    public final void onNotificationRankingUpdate(NotificationListenerService.RankingMap rankingMap) {
        a();
    }

    @Override // android.service.notification.NotificationListenerService
    public final void onNotificationRemoved(StatusBarNotification statusBarNotification) {
        super.onNotificationRemoved(statusBarNotification);
        if (statusBarNotification == null) {
            return;
        }
        String packageName = statusBarNotification.getPackageName();
        String key = statusBarNotification.getKey();
        Notification notification = statusBarNotification.getNotification();
        Integer numValueOf = notification != null ? Integer.valueOf(notification.number) : null;
        StringBuilder sbM = e.m("onNotificationRemoved ", packageName, ": ", key, ": ");
        sbM.append(numValueOf);
        LogTagBuildersKt.info(this, sbM.toString());
        BadgeDataSource badgeDataSourceC = c();
        String packageName2 = statusBarNotification.getPackageName();
        k.l(packageName2, "sbn.packageName");
        UserHandle user = statusBarNotification.getUser();
        k.l(user, "sbn.user");
        PackageKey packageKey = new PackageKey(packageName2, user);
        String key2 = statusBarNotification.getKey();
        k.l(key2, "sbn.key");
        int i6 = statusBarNotification.getNotification().number;
        if (1 >= i6) {
            i6 = 1;
        }
        badgeDataSourceC.remove(packageKey, key2, i6);
    }
}
