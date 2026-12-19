package com.samsung.android.gtscell.utils;

import android.os.Build;
import dn.n;

/* JADX INFO: loaded from: classes2.dex */
public final class Config {
    private static final String SAMSUNG = "SAMSUNG";
    public static final Config INSTANCE = new Config();
    private static final String BUILD_MANUFACTURER = Build.MANUFACTURER;

    private Config() {
    }

    public final boolean isSamsungDevice() {
        return n.k0(BUILD_MANUFACTURER, SAMSUNG, true);
    }
}
