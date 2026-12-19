package com.honeyspace.ui.common.util;

import android.content.Context;
import android.content.res.Resources;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.Display;
import android.view.WindowManager;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class ResourceUtil {
    public static final ResourceUtil INSTANCE = new ResourceUtil();
    private static final int INVALID_RESOURCE_HANDLE = -1;
    private static final String NAVBAR_LANDSCAPE_LEFT_RIGHT_SIZE = "navigation_bar_width";
    private static final String NAVBAR_SIZE = "navigation_bar_height";

    private ResourceUtil() {
    }

    private final int getDimenByName(String str, Resources resources, int i6) {
        Integer numValueOf = Integer.valueOf(resources.getIdentifier(str, "dimen", "android"));
        if (!(numValueOf.intValue() != 0)) {
            numValueOf = null;
        }
        return numValueOf != null ? resources.getDimensionPixelSize(numValueOf.intValue()) : pxFromDp$default(this, i6, resources.getDisplayMetrics(), 0.0f, 4, null);
    }

    private final int pxFromDp(float f10, DisplayMetrics displayMetrics, float f11) {
        if (f10 < 0.0f) {
            return -1;
        }
        return tm.a.m0(TypedValue.applyDimension(1, f10, displayMetrics) * f11);
    }

    public static /* synthetic */ int pxFromDp$default(ResourceUtil resourceUtil, float f10, DisplayMetrics displayMetrics, float f11, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            f11 = 1.0f;
        }
        return resourceUtil.pxFromDp(f10, displayMetrics, f11);
    }

    public final int getNavbarSize(boolean z2) {
        Resources system = Resources.getSystem();
        String str = z2 ? NAVBAR_LANDSCAPE_LEFT_RIGHT_SIZE : NAVBAR_SIZE;
        k.l(system, "res");
        return getDimenByName(str, system, 0);
    }

    public final double getScreenInches(Context context) {
        double dPow;
        double dPow2;
        k.m(context, "context");
        Object systemService = context.getSystemService("window");
        k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        Display defaultDisplay = ((WindowManager) systemService).getDefaultDisplay();
        DisplayMetrics displayMetrics = new DisplayMetrics();
        defaultDisplay.getMetrics(displayMetrics);
        try {
            dPow = Math.pow(defaultDisplay.getMode().getPhysicalWidth() / displayMetrics.xdpi, 2.0d);
            dPow2 = Math.pow(defaultDisplay.getMode().getPhysicalHeight() / displayMetrics.ydpi, 2.0d);
        } catch (IllegalArgumentException unused) {
            dPow = Math.pow(displayMetrics.widthPixels / displayMetrics.xdpi, 2.0d);
            dPow2 = Math.pow(displayMetrics.heightPixels / displayMetrics.ydpi, 2.0d);
        }
        return Math.sqrt(dPow + dPow2);
    }
}
