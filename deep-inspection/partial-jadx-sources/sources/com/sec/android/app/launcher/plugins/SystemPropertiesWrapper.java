package com.sec.android.app.launcher.plugins;

import android.os.SemSystemProperties;

/* JADX INFO: loaded from: classes2.dex */
public class SystemPropertiesWrapper {
    public static String get(String str) {
        return SemSystemProperties.get(str);
    }

    public static boolean getBoolean(String str, boolean z2) {
        return SemSystemProperties.getBoolean(str, z2);
    }

    public static String getCountryCode() {
        return SemSystemProperties.getCountryCode();
    }

    public static int getInt(String str, int i6) {
        return SemSystemProperties.getInt(str, i6);
    }

    public static String getSalesCode() {
        return SemSystemProperties.getSalesCode();
    }

    public static String get(String str, String str2) {
        return SemSystemProperties.get(str, str2);
    }
}
