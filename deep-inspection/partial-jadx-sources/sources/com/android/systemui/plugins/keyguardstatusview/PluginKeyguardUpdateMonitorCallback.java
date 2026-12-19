package com.android.systemui.plugins.keyguardstatusview;

import android.content.Intent;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import com.android.systemui.plugins.annotations.VersionCheck;
import java.util.TimeZone;

/* JADX INFO: loaded from: classes.dex */
public interface PluginKeyguardUpdateMonitorCallback {
    void dismissFaceWidgetFullScreen();

    void onBiometricAcquired();

    void onBiometricAuthFailed();

    void onBiometricAuthenticated(int i6, boolean z2);

    void onBiometricError(int i6, String str);

    void onBiometricHelp(int i6, String str);

    void onBiometricLockoutChanged(boolean z2);

    void onBiometricRunningStateChanged(boolean z2);

    void onBootCompleted();

    void onClockVisibilityChanged();

    void onConfigurationChanged(Configuration configuration);

    void onDevicePolicyManagerStateChanged();

    void onDeviceProvisioned();

    void onDexModeChanged(boolean z2);

    void onDlsViewModeChanged(int i6);

    void onDreamingStateChanged(boolean z2);

    void onEmergencyCallAction();

    void onEmergencyStateChanged(int i6);

    void onFaceUnlockStateChanged(boolean z2, int i6);

    void onFailedUnlockAttemptChanged();

    void onFinishedGoingToSleep(int i6);

    void onHasLockscreenWallpaperChanged(boolean z2);

    void onICCCardStateChanged(String str);

    void onKeyguardBouncerFullyShowingChanged(boolean z2);

    void onKeyguardBouncerStateChanged(boolean z2);

    void onKeyguardVisibilityChanged(boolean z2);

    void onLocaleChanged();

    void onLockModeChanged();

    void onLogoutEnabledChanged();

    void onNotifyKeyguardLockout();

    void onOpenThemeChangeStarted();

    void onOpenThemeChanged();

    void onOpenThemeReApply();

    @VersionCheck(version = 1021)
    default void onOwnerInfoChanged() {
    }

    void onPackageAdded(String str);

    void onPackageChanged(String str);

    void onPackageDataCleared(String str);

    void onPackageRemoved(String str, boolean z2);

    void onPhoneStateChanged(int i6);

    @VersionCheck(version = 2003)
    void onPrimaryBouncerVisibilityChanged(boolean z2);

    void onRefreshBatteryInfo();

    void onRefreshCarrierInfo();

    void onRemoteLockInfoChanged();

    void onRingerModeChanged(int i6);

    void onScreenTurnedOff();

    void onScreenTurnedOn();

    void onSecurityModeChanged(boolean z2);

    void onSecurityViewChanged();

    void onSetBackground(Bitmap bitmap);

    void onShadeExpandedChanged(boolean z2);

    void onSimStateChanged(int i6, int i10, int i11);

    void onSimulationUnlock(int i6);

    void onStartedGoingToSleep(int i6);

    void onStartedWakingUp();

    void onStrongAuthStateChanged(int i6);

    void onSystemDialogsShowing();

    void onTelephonyCapable(boolean z2);

    void onTimeChanged();

    void onTimeZoneChanged(TimeZone timeZone);

    void onTrustAgentErrorMessage(CharSequence charSequence);

    void onTrustChanged(int i6);

    void onTrustGrantedWithFlags(int i6, int i10);

    void onTrustManagedChanged(int i6);

    void onUpdateCoverState(boolean z2);

    @VersionCheck(version = 1032)
    void onUpdateFaceWidgetMediaOutputRemoteViews(Intent intent);

    void onUserInfoChanged(int i6);

    void onUserSwitchComplete(int i6);

    void onUserSwitching(int i6);

    void onUserUnlocked();

    void showBackgroundAuthToast(int i6);

    void updateBackgroundAuthToast(boolean z2, int i6);
}
