package com.honeyspace.common.utils;

import android.os.Build;
import android.os.SemSystemProperties;
import android.text.TextUtils;
import dn.n;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class DeviceType {
    public static final Companion Companion = new Companion(null);
    public static final int DEBUG_LEVEL_HIGH = 2;
    public static final int DEBUG_LEVEL_LOW = 0;
    public static final int DEBUG_LEVEL_MID = 1;
    private static final boolean IS_DEBUG_DEVICE;
    public static final int NOT_INITIALIZED = -1;
    private static final String PROP_DEBUG_LEVEL_HIGH = "0x4948";
    private static final String PROP_DEBUG_LEVEL_LOW = "0x4f4c";
    private static final String PROP_DEBUG_LEVEL_MID = "0x494d";
    private static int debugLevel;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final int getDebugLevel() {
            if (DeviceType.debugLevel == -1) {
                String str = SemSystemProperties.get("ro.boot.debug_level", "");
                if (TextUtils.isEmpty(str)) {
                    str = SemSystemProperties.get("ro.debug_level", "");
                }
                if (TextUtils.isEmpty(str) || n.k0(DeviceType.PROP_DEBUG_LEVEL_LOW, str, true)) {
                    DeviceType.debugLevel = 0;
                } else if (n.k0(DeviceType.PROP_DEBUG_LEVEL_MID, str, true)) {
                    DeviceType.debugLevel = 1;
                } else if (n.k0(DeviceType.PROP_DEBUG_LEVEL_HIGH, str, true)) {
                    DeviceType.debugLevel = 2;
                }
            }
            return DeviceType.debugLevel;
        }

        public final boolean getIS_DEBUG_DEVICE() {
            return DeviceType.IS_DEBUG_DEVICE;
        }
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0026  */
    static {
        boolean z2;
        if (k.d("robolectric", Build.FINGERPRINT)) {
            z2 = false;
        } else {
            String str = Build.TYPE;
            if (k.d("debug", str) || k.d("userdebug", str)) {
                z2 = true;
            } else {
                z2 = false;
            }
        }
        IS_DEBUG_DEVICE = z2;
        debugLevel = -1;
    }
}
