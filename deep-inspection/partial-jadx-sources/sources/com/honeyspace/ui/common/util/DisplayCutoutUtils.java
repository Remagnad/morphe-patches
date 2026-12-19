package com.honeyspace.ui.common.util;

import android.content.Context;
import android.content.res.Resources;
import android.text.TextUtils;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import dn.n;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class DisplayCutoutUtils implements LogTag {
    private static final int DISPLAY_CUTOUT_LOCATION_CENTER = 3;
    private static final int DISPLAY_CUTOUT_LOCATION_LEFT = 1;
    private static final int DISPLAY_CUTOUT_LOCATION_NO = 0;
    private static final int DISPLAY_CUTOUT_LOCATION_RIGHT = 2;
    public static final DisplayCutoutUtils INSTANCE = new DisplayCutoutUtils();
    private static final String tag = "DisplayCutoutUtils";

    private DisplayCutoutUtils() {
    }

    private final int getCutoutLocation(Context context, boolean z2) {
        String string;
        try {
            String string2 = context.getResources().getString(z2 ? context.getResources().getIdentifier("config_subBuiltInDisplayCutout", "string", "android") : context.getResources().getIdentifier("config_mainBuiltInDisplayCutout", "string", "android"));
            k.l(string2, "context.resources.getString(resourceId)");
            int length = string2.length() - 1;
            int i6 = 0;
            boolean z3 = false;
            while (i6 <= length) {
                boolean z9 = k.o(string2.charAt(!z3 ? i6 : length), 32) <= 0;
                if (z3) {
                    if (!z9) {
                        break;
                    }
                    length--;
                } else if (z9) {
                    i6++;
                } else {
                    z3 = true;
                }
            }
            string = string2.subSequence(i6, length + 1).toString();
        } catch (Resources.NotFoundException e3) {
            LogTagBuildersKt.warn(this, "Invalid DisplayCoutout resource: " + e3);
            string = "";
        }
        if (TextUtils.isEmpty(string)) {
            return 0;
        }
        if (n.j0(string, "@left", false)) {
            return 1;
        }
        return n.j0(string, "@right", false) ? 2 : 3;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return tag;
    }

    public final boolean needToShiftLayout(Context context, boolean z2) {
        k.m(context, "context");
        return getCutoutLocation(context, z2) == 3 && !z2;
    }
}
