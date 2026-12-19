package com.android.systemui.plugins.keyguardstatusview;

import android.graphics.Point;
import android.service.notification.StatusBarNotification;
import android.view.MotionEvent;
import android.view.View;
import com.android.systemui.plugins.annotations.SupportVersionChecker;
import com.android.systemui.plugins.annotations.VersionCheck;
import com.android.systemui.plugins.aod.PluginAODNotificationManager;
import java.util.List;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes.dex */
@SupportVersionChecker
public interface PluginNotificationController {

    public interface Callback {
        @VersionCheck(version = 2010)
        void expandToNotifications();

        int getActiveNotificationSize();

        @VersionCheck(version = 1026)
        List<StatusBarNotification> getAllNotifications();

        String getEntryKey(int i6);

        String getNotificationPackageName(int i6);

        int getNotificationUid(int i6);

        @VersionCheck(version = 2001)
        int getPluginLockDataGravity();

        @VersionCheck(version = 2005)
        int getPluginLockDataMarginTop();

        @VersionCheck(version = 2001)
        int getPluginLockDataPaddingEnd();

        @VersionCheck(version = 2001)
        int getPluginLockDataPaddingStart();

        @VersionCheck(version = 2001)
        boolean isPluginLockDataAvailable();

        @VersionCheck(version = 1050)
        boolean isTransformAnimating();

        @VersionCheck(version = 1050)
        void onClick();

        @VersionCheck(version = 1050)
        void onTouchEvent(int i6);

        @VersionCheck(version = 1050)
        void setNotificationIconsOnlyContainer();
    }

    void addFaceWidgetMusicNotification(String str);

    @VersionCheck(version = 1050)
    void calculateAlphaByQsExpansion(float f10, boolean z2, int i6, int i10);

    @VersionCheck(version = 1050)
    View getIconContainer();

    @VersionCheck(version = 1050)
    PluginAODNotificationManager getNotificationManager();

    void init(Consumer<Void> consumer);

    boolean isFaceWidgetMusicNotification(String str);

    @VersionCheck(version = 1050)
    boolean isIconsOnlyInterceptTouchEvent(MotionEvent motionEvent);

    @VersionCheck(version = 1050)
    boolean isIconsOnlyTouchEvent(MotionEvent motionEvent);

    boolean isMusicFaceWidgetOn();

    @VersionCheck(version = 1018)
    void onMediaDataLoaded(String str, String str2, PluginFaceWidgetMediaData pluginFaceWidgetMediaData);

    @VersionCheck(version = 1018)
    void onMediaDataRemoved(String str);

    void removeFaceWidgetMusicNotification(String str);

    boolean updateFaceWidgetMusicNotificationKey();

    void updateFaceWidgetMusicNotificationPkg(String str);

    @VersionCheck(version = 1050)
    Point updateNotificationIconsOnlyPosition();
}
