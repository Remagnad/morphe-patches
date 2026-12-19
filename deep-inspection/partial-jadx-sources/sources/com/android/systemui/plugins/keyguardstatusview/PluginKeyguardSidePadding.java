package com.android.systemui.plugins.keyguardstatusview;

import com.android.systemui.plugins.annotations.SupportVersionChecker;
import com.android.systemui.plugins.annotations.VersionCheck;

/* JADX INFO: loaded from: classes.dex */
@SupportVersionChecker
public interface PluginKeyguardSidePadding {
    int getClockSidePadding();

    @VersionCheck(version = 1023)
    int getClockSidePadding(boolean z2);

    int getShortCutSidePadding();

    @VersionCheck(version = 1022)
    int getShortCutSidePadding(boolean z2);

    int getSidePaddingWhenIndisplayFP();

    int getTabletClockSidePadding(int i6, int i10, boolean z2);

    boolean needToSidePaddingForClock();
}
