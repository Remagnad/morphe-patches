package com.samsung.context.sdk.samsunganalytics.internal.util;

import android.app.Application;
import android.content.BroadcastReceiver;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Build;
import android.provider.Settings;
import android.text.TextUtils;
import com.samsung.context.sdk.samsunganalytics.AnalyticsException;
import com.samsung.context.sdk.samsunganalytics.Configuration;
import com.samsung.context.sdk.samsunganalytics.internal.property.PropertyLogRegister;
import com.samsung.context.sdk.samsunganalytics.internal.property.PropertyLogSender;
import com.samsung.context.sdk.samsunganalytics.internal.sender.LogType;
import com.samsung.context.sdk.samsunganalytics.internal.setting.SettingLogRegister;
import com.samsung.context.sdk.samsunganalytics.internal.setting.SettingLogSender;
import com.samsung.context.sdk.samsunganalytics.internal.terms.RegisterLogSender;
import com.samsung.context.sdk.samsunganalytics.internal.terms.RegisterType;
import java.util.HashMap;
import java.util.Map;
import java.util.Set;
import k9.a;
import yl.b;

/* JADX INFO: loaded from: classes2.dex */
public class Utils {
    private static final int DMA_VERSION_NOT_SUPPORTED_APP_COMMON = 712601000;
    private static final int DMA_VERSION_PROVIDING_DATA = 710000000;
    private static final int DMA_VERSION_SUPPORTED_DELETE_SENSITIVE_DATA = 910701000;
    public static final String LOG_DELIMITER = "\u000e";
    private static BroadcastReceiver br;

    public enum Depth {
        ONE_DEPTH("\u0002", "\u0003"),
        TWO_DEPTH("\u0004", "\u0005"),
        THREE_DEPTH("\u0006", "\u0007");

        private final String collDlm;
        private final String keyValueDlm;

        Depth(String str, String str2) {
            this.collDlm = str;
            this.keyValueDlm = str2;
        }

        public String getCollectionDLM() {
            return this.collDlm;
        }

        public String getKeyValueDLM() {
            return this.keyValueDlm;
        }
    }

    public static void addAppCommonData(Context context, ContentValues contentValues, Configuration configuration) {
        String strMakeDelimiterString;
        HashMap map = new HashMap();
        map.put("av", a.O(context));
        map.put("uv", configuration.getVersion());
        map.put("v", "6.05.062");
        Depth depth = Depth.ONE_DEPTH;
        String strMakeDelimiterString2 = makeDelimiterString(map, depth);
        HashMap map2 = new HashMap();
        if (TextUtils.isEmpty(configuration.getDeviceId())) {
            strMakeDelimiterString = null;
        } else {
            map2.put("auid", configuration.getDeviceId());
            map2.put("at", String.valueOf(configuration.getAuidType()));
            strMakeDelimiterString = makeDelimiterString(map2, depth);
        }
        contentValues.put("appCommon_data", strMakeDelimiterString2);
        contentValues.put("appCommon_did", strMakeDelimiterString);
    }

    public static boolean compareDays(int i6, Long l10) {
        return System.currentTimeMillis() > (((long) i6) * 86400000) + l10.longValue();
    }

    public static boolean compareHours(int i6, Long l10) {
        return System.currentTimeMillis() > (((long) i6) * 3600000) + l10.longValue();
    }

    public static long getDaysAgo(int i6) {
        return System.currentTimeMillis() - (((long) i6) * 86400000);
    }

    public static LogType getTypeForServer(String str) {
        return "dl".equals(str) ? LogType.DEVICE : LogType.UIX;
    }

    public static boolean isAddingContentValueKeyAllowed(Context context) {
        return !isSendingAppCommonSupported(context);
    }

    public static boolean isDeletionOfSensitiveDataSupported(Context context) {
        return DMA_VERSION_SUPPORTED_DELETE_SENSITIVE_DATA <= a.G(context);
    }

    public static boolean isDiagnosticAgree(Context context) {
        return Settings.System.getInt(context.getContentResolver(), "samsung_errorlog_agree", 0) == 1;
    }

    public static boolean isEngBin() {
        return Build.TYPE.equals("eng");
    }

    public static boolean isMultipleTcTypeSupported(Context context) {
        return !isSendingAppCommonSupported(context);
    }

    public static boolean isProvidingDataSupported(Context context) {
        return DMA_VERSION_PROVIDING_DATA <= a.G(context);
    }

    public static boolean isSendProperty(Context context, String str) {
        String string = Preferences.getPreferences(context).getString(Preferences.PROPERTY_DATA, "");
        long j10 = Preferences.getPreferences(context).getLong(Preferences.PROPERTY_SENT_DATE, 0L);
        if (string.equals(str) && !compareDays(1, Long.valueOf(j10))) {
            Debug.LogW("do not send property < 1day");
            return false;
        }
        Preferences.getPreferences(context).edit().putString(Preferences.PROPERTY_DATA, str).apply();
        Preferences.getPreferences(context).edit().putLong(Preferences.PROPERTY_SENT_DATE, System.currentTimeMillis()).apply();
        Debug.LogI("update property, send it");
        return true;
    }

    public static boolean isSendingAppCommonSupported(Context context) {
        return DMA_VERSION_NOT_SUPPORTED_APP_COMMON > a.G(context);
    }

    public static boolean isTcTypeChanged(Context context, Configuration configuration, Configuration configuration2) {
        if (!isMultipleTcTypeSupported(context)) {
            return false;
        }
        if (configuration == null) {
            return true;
        }
        return (configuration2 == null || configuration.isEnableUseInAppLogging() == configuration2.isEnableUseInAppLogging()) ? false : true;
    }

    public static String makeDelimiterString(Map<String, String> map, Depth depth) {
        StringBuilder sb2 = new StringBuilder();
        for (Map.Entry<String, String> entry : map.entrySet()) {
            if (sb2.length() > 0) {
                sb2.append(depth.getCollectionDLM());
            }
            sb2.append(entry.getKey());
            sb2.append(depth.getKeyValueDLM());
            sb2.append(entry.getValue());
        }
        return sb2.toString();
    }

    public static Map<String, String> parseDelimiterString(String str, Depth depth) {
        HashMap map = new HashMap();
        for (String str2 : str.split(depth.getCollectionDLM())) {
            String[] strArrSplit = str2.split(depth.getKeyValueDLM());
            if (strArrSplit.length > 1) {
                map.put(strArrSplit[0], strArrSplit[1]);
            }
        }
        return map;
    }

    public static void registerProperties(Context context, Map<String, String> map) {
        new PropertyLogRegister(context).registerLog(map);
    }

    public static void registerReceiver(Context context, final Configuration configuration) {
        Debug.LogENG("register BR");
        if (br != null) {
            Debug.LogENG("BR is already registered");
            return;
        }
        br = new BroadcastReceiver() { // from class: com.samsung.context.sdk.samsunganalytics.internal.util.Utils.1
            @Override // android.content.BroadcastReceiver
            public void onReceive(final Context context2, Intent intent) {
                StringBuilder sb2 = new StringBuilder("receive BR ");
                sb2.append(intent != null ? intent.getAction() : "null");
                Debug.LogENG(sb2.toString());
                if (intent == null || !"android.intent.action.ACTION_POWER_CONNECTED".equals(intent.getAction())) {
                    return;
                }
                oc.a.t().o(new b() { // from class: com.samsung.context.sdk.samsunganalytics.internal.util.Utils.1.1
                    @Override // yl.b
                    public int onFinish() {
                        return 0;
                    }

                    @Override // yl.b
                    public void run() {
                        Utils.sendSettings(context2, configuration);
                        Utils.sendProperties(context2, configuration);
                    }
                });
            }
        };
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("android.intent.action.ACTION_POWER_CONNECTED");
        context.registerReceiver(br, intentFilter);
    }

    public static void registerSettings(Context context, Map<String, Set<String>> map) {
        new SettingLogRegister(context).registerLog(map);
    }

    public static void sendProperties(Context context, Configuration configuration) {
        new PropertyLogSender(context, configuration).sendLog();
    }

    public static void sendRegistration(Application application, Configuration configuration, RegisterType registerType) {
        new RegisterLogSender(application, configuration, registerType).sendLog();
    }

    public static void sendSettings(Context context, Configuration configuration) {
        new SettingLogSender(context, configuration).sendLog();
    }

    public static void throwException(String str) {
        if (isEngBin()) {
            throw new AnalyticsException(str);
        }
        Debug.LogE(str);
    }
}
