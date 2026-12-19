package com.sec.android.app.launcher.plugins;

import com.samsung.android.feature.SemCscFeature;

/* JADX INFO: loaded from: classes2.dex */
public class CscFeatureWrapper {
    public static boolean getBoolean(String str) {
        SemCscFeature semCscFeature = SemCscFeature.getInstance();
        return semCscFeature != null && semCscFeature.getBoolean(str);
    }

    public static int getInt(String str) {
        SemCscFeature semCscFeature = SemCscFeature.getInstance();
        if (semCscFeature != null) {
            return semCscFeature.getInt(str);
        }
        return 0;
    }

    public static String getString(String str) {
        SemCscFeature semCscFeature = SemCscFeature.getInstance();
        if (semCscFeature != null) {
            return semCscFeature.getString(str);
        }
        return null;
    }

    public static boolean getBoolean(String str, boolean z2) {
        SemCscFeature semCscFeature = SemCscFeature.getInstance();
        return semCscFeature != null ? semCscFeature.getBoolean(str, z2) : z2;
    }

    public static int getInt(String str, int i6) {
        SemCscFeature semCscFeature = SemCscFeature.getInstance();
        return semCscFeature != null ? semCscFeature.getInt(str, i6) : i6;
    }

    public static String getString(String str, String str2) {
        SemCscFeature semCscFeature = SemCscFeature.getInstance();
        return semCscFeature != null ? semCscFeature.getString(str, str2) : str2;
    }
}
