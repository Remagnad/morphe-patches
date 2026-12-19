package com.android.systemui.animation.back;

import android.util.DisplayMetrics;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class BackAnimationSpecForSysUiKt {
    public static final BackAnimationSpec crossTaskForSysUi(BackAnimationSpec.Companion companion, DisplayMetrics displayMetrics) {
        k.m(companion, "<this>");
        k.m(displayMetrics, "displayMetrics");
        return BackAnimationSpecKt.createFloatingSurfaceAnimationSpec$default(BackAnimationSpec.Companion, displayMetrics, 8.0f, 8.0f, 0.8f, null, null, null, 112, null);
    }

    public static final BackAnimationSpec dismissAppForSysUi(BackAnimationSpec.Companion companion, DisplayMetrics displayMetrics) {
        k.m(companion, "<this>");
        k.m(displayMetrics, "displayMetrics");
        return BackAnimationSpecKt.createFloatingSurfaceAnimationSpec$default(BackAnimationSpec.Companion, displayMetrics, 8.0f, 8.0f, 0.8f, null, null, null, 112, null);
    }

    public static final BackAnimationSpec floatingSystemSurfacesForSysUi(BackAnimationSpec.Companion companion, DisplayMetrics displayMetrics) {
        k.m(companion, "<this>");
        k.m(displayMetrics, "displayMetrics");
        return BackAnimationSpecKt.createFloatingSurfaceAnimationSpec$default(BackAnimationSpec.Companion, displayMetrics, 8.0f, 8.0f, 0.8f, null, null, null, 112, null);
    }

    public static final BackAnimationSpec innerAreaDismissForSysUi(BackAnimationSpec.Companion companion, DisplayMetrics displayMetrics) {
        k.m(companion, "<this>");
        k.m(displayMetrics, "displayMetrics");
        return BackAnimationSpecKt.createFloatingSurfaceAnimationSpec$default(BackAnimationSpec.Companion, displayMetrics, 0.0f, 0.0f, 0.9f, null, null, null, 112, null);
    }
}
