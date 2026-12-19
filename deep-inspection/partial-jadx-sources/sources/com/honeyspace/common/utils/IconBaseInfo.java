package com.honeyspace.common.utils;

import android.content.Context;
import android.provider.Settings;
import com.honeyspace.common.R;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class IconBaseInfo implements LogTag {
    public static final int ICON_SIZE_DEFINED_IN_APP_DP = 48;
    private static final float ICON_TEXT_SIZE_COEFFICIENT = 0.1f;
    private static final float ICON_TEXT_SIZE_MAX_RATIO = 1.3f;
    private static final float ICON_TEXT_SIZE_MIN_RATIO = 0.8f;
    public static final IconBaseInfo INSTANCE = new IconBaseInfo();
    private static final String tag = "DensityInfo";
    private static final ArrayList<Integer> densityList = uh.a.c(640, 480, 320, 240, 213, 160, 120);
    private static int requiredIconSize = 144;
    private static int iconDensity = 480;
    private static float iconTextSizeRatio = 1.0f;

    private IconBaseInfo() {
    }

    public final int calculateIconDensity(Context context) {
        k.m(context, "context");
        requiredIconSize = context.getResources().getDimensionPixelSize(R.dimen.app_icon_size);
        Iterator<T> it = densityList.iterator();
        int i6 = 640;
        while (it.hasNext()) {
            int iIntValue = ((Number) it.next()).intValue();
            if ((iIntValue * 48) / 160 >= requiredIconSize) {
                i6 = iIntValue;
            }
        }
        return i6;
    }

    public final int getIconDensity() {
        return iconDensity;
    }

    public final float getIconTextSizeRatio() {
        return iconTextSizeRatio;
    }

    public final int getRequiredIconSize() {
        return requiredIconSize;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return tag;
    }

    public final void setIconDensity(int i6) {
        iconDensity = i6;
    }

    public final void setIconTextSizeRatio(float f10) {
        iconTextSizeRatio = f10;
    }

    public final void setRequiredIconSize(int i6) {
        requiredIconSize = i6;
    }

    public final boolean updateHoneySpaceIconDensity(Context context) {
        k.m(context, "context");
        int iCalculateIconDensity = calculateIconDensity(context);
        int i6 = iconDensity;
        if (iCalculateIconDensity == i6) {
            LogTagBuildersKt.info(this, "not updated : " + requiredIconSize + " | " + i6);
            return false;
        }
        iconDensity = iCalculateIconDensity;
        LogTagBuildersKt.info(INSTANCE, "update icon density : " + requiredIconSize + " | " + iCalculateIconDensity);
        return true;
    }

    public final void updateHoneySpaceIconTextRatio(Context context) {
        k.m(context, "context");
        float f10 = (Settings.Global.getInt(context.getContentResolver(), "font_size", 2) * 0.1f) + 0.8f;
        if (1.3f <= f10) {
            f10 = 1.3f;
        }
        iconTextSizeRatio = f10;
        LogTagBuildersKt.info(this, "update text ratio : " + f10);
    }
}
