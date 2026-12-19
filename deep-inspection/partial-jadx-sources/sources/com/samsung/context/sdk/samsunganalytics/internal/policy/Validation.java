package com.samsung.context.sdk.samsunganalytics.internal.policy;

import android.app.Application;
import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.net.Uri;
import android.text.TextUtils;
import com.samsung.context.sdk.samsunganalytics.Configuration;
import com.samsung.context.sdk.samsunganalytics.internal.util.Debug;
import com.samsung.context.sdk.samsunganalytics.internal.util.Preferences;
import com.samsung.context.sdk.samsunganalytics.internal.util.Utils;
import java.math.BigInteger;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class Validation {
    private static final int MIN_SDK = 23;

    public static Map<String, String> checkSizeLimit(Map<String, String> map) {
        HashMap map2 = new HashMap();
        for (Map.Entry<String, String> entry : map.entrySet()) {
            String key = entry.getKey();
            String value = entry.getValue();
            if (TextUtils.isEmpty(key)) {
                Debug.LogENG("cd key is empty");
            } else {
                if (key.length() > 40) {
                    Debug.LogENG("cd key length over:".concat(key));
                    key = key.substring(0, 40);
                }
                if (value != null && value.length() > 1024) {
                    Debug.LogENG("cd value length over:".concat(value));
                    value = value.substring(0, 1024);
                }
                map2.put(key, value);
            }
        }
        return map2;
    }

    public static boolean isLoggingEnableDevice(Context context) {
        SharedPreferences preferences = Preferences.getPreferences(context);
        boolean zBooleanValue = false;
        int i6 = preferences.getInt(Preferences.PREFS_KEY_ENABLE_DEVICE, 0);
        if (i6 != 0) {
            return i6 == 1;
        }
        try {
            Class<?> cls = Class.forName("com.samsung.android.feature.SemFloatingFeature");
            zBooleanValue = ((Boolean) cls.getMethod("getBoolean", String.class).invoke(cls.getMethod("getInstance", null).invoke(null, new Object[0]), "SEC_FLOATING_FEATURE_CONTEXTSERVICE_ENABLE_SURVEY_MODE")).booleanValue();
        } catch (Exception e3) {
            try {
                Cursor cursorQuery = context.getContentResolver().query(Uri.parse("content://com.sec.android.log.diagmonagent.sa/check/diagnostic"), null, null, null);
                if (cursorQuery != null) {
                    cursorQuery.moveToNext();
                    zBooleanValue = 1 == cursorQuery.getInt(0);
                    cursorQuery.close();
                }
            } catch (Exception unused) {
                Debug.LogD("DMA is not supported");
                Debug.LogException(Validation.class, e3);
            }
        }
        if (zBooleanValue) {
            Debug.LogD("cf feature is supported");
            preferences.edit().putInt(Preferences.PREFS_KEY_ENABLE_DEVICE, 1).apply();
            return zBooleanValue;
        }
        Debug.LogD("feature is not supported");
        preferences.edit().putInt(Preferences.PREFS_KEY_ENABLE_DEVICE, 2).apply();
        return zBooleanValue;
    }

    public static boolean isValid(Application application, Configuration configuration) {
        if (application == null) {
            Utils.throwException("context cannot be null");
            return false;
        }
        if (configuration == null) {
            Utils.throwException("Configuration cannot be null");
            return false;
        }
        if (TextUtils.isEmpty(configuration.getTrackingId())) {
            Utils.throwException("TrackingId is empty, set TrackingId");
            return false;
        }
        if (TextUtils.isEmpty(configuration.getDeviceId()) && !configuration.isEnableAutoDeviceId()) {
            Utils.throwException("Device Id is empty, set Device Id or enable auto device id");
            return false;
        }
        if (configuration.isEnableUseInAppLogging()) {
            if (configuration.getUserAgreement() == null) {
                Utils.throwException("If you want to use In App Logging, you should implement UserAgreement interface");
                return false;
            }
        } else if (!TextUtils.isEmpty(configuration.getDeviceId())) {
            Utils.throwException("This mode is not allowed to set device Id");
            return false;
        }
        if (!TextUtils.isEmpty(configuration.getVersion())) {
            return true;
        }
        Utils.throwException("you should set the UI version");
        return false;
    }

    public static String sha256(String str) {
        if (str == null) {
            return null;
        }
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
            messageDigest.update(str.getBytes(StandardCharsets.UTF_8));
            return String.format(Locale.US, "%064x", new BigInteger(1, messageDigest.digest()));
        } catch (NoSuchAlgorithmException e3) {
            Debug.logwingE("failed to hash : " + e3.getMessage());
            return null;
        }
    }
}
