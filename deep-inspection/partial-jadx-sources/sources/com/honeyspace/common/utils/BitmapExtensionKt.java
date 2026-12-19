package com.honeyspace.common.utils;

import android.graphics.Bitmap;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class BitmapExtensionKt {
    public static final Bitmap copyWithConfig(Bitmap bitmap, Bitmap.Config config) {
        k.m(bitmap, "<this>");
        k.m(config, "targetConfig");
        if (bitmap.getConfig().ordinal() == config.ordinal()) {
            return bitmap;
        }
        Bitmap bitmapCopy = bitmap.copy(config, config != Bitmap.Config.HARDWARE);
        k.l(bitmapCopy, "{\n        copy(targetCon…ap.Config.HARDWARE)\n    }");
        return bitmapCopy;
    }

    public static final Bitmap copyWithMutable(Bitmap bitmap, boolean z2) {
        k.m(bitmap, "<this>");
        if (bitmap.isMutable() == z2) {
            return bitmap;
        }
        Bitmap.Config config = bitmap.getConfig();
        if (bitmap.getConfig() == Bitmap.Config.HARDWARE) {
            z2 = false;
        }
        Bitmap bitmapCopy = bitmap.copy(config, z2);
        k.l(bitmapCopy, "{\n        copy(config, i…false else mutable)\n    }");
        return bitmapCopy;
    }
}
