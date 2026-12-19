package com.android.systemui.plugins.keyguardstatusview;

import com.android.systemui.plugins.annotations.SupportVersionChecker;
import com.android.systemui.plugins.annotations.VersionCheck;
import java.util.ArrayList;
import java.util.function.Supplier;

/* JADX INFO: loaded from: classes.dex */
@SupportVersionChecker
public interface PluginSecKeyguardClockPositionAlgorithm {
    public static final int NOTIFICATION_CARD = 0;
    public static final int NOTIFICATION_ICON = 1;
    public static final int NOTIFICATION_TYPO = 2;

    int getBottomMarginY();

    float getMinStackScrollerPadding();

    boolean isPanelExpanded();

    @VersionCheck(version = 1005)
    void loadDimens();

    void run(ArrayList<Object> arrayList);

    void setup(int i6, int i10, int i11, float f10, int i12, int i13, int i14, boolean z2, boolean z3, float f11, float f12, boolean z9, int i15, int i16, int i17, Supplier<Float> supplier);
}
