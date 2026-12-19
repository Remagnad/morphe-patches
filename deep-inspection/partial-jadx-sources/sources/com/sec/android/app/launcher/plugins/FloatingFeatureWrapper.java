package com.sec.android.app.launcher.plugins;

import com.samsung.android.feature.SemFloatingFeature;

/* JADX INFO: loaded from: classes2.dex */
public class FloatingFeatureWrapper {
    public static boolean getBoolean(String str) {
        SemFloatingFeature semFloatingFeature = SemFloatingFeature.getInstance();
        return semFloatingFeature != null && semFloatingFeature.getBoolean(str);
    }

    public static int getInt(String str) {
        SemFloatingFeature semFloatingFeature = SemFloatingFeature.getInstance();
        if (semFloatingFeature != null) {
            return semFloatingFeature.getInt(str);
        }
        return 0;
    }

    public static String getString(String str, String str2) {
        SemFloatingFeature semFloatingFeature = SemFloatingFeature.getInstance();
        return semFloatingFeature != null ? semFloatingFeature.getString(str, str2) : str2;
    }

    public static boolean getBoolean(String str, boolean z2) {
        SemFloatingFeature semFloatingFeature = SemFloatingFeature.getInstance();
        return semFloatingFeature != null ? semFloatingFeature.getBoolean(str, z2) : z2;
    }

    public static int getInt(String str, int i6) {
        SemFloatingFeature semFloatingFeature = SemFloatingFeature.getInstance();
        return semFloatingFeature != null ? semFloatingFeature.getInt(str, i6) : i6;
    }

    public static String getString(String str) {
        SemFloatingFeature semFloatingFeature = SemFloatingFeature.getInstance();
        if (semFloatingFeature != null) {
            return semFloatingFeature.getString(str);
        }
        return null;
    }
}
