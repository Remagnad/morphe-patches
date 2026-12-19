package com.samsung.context.sdk.samsunganalytics.internal.policy;

import android.content.Context;
import android.content.SharedPreferences;
import android.support.v4.media.e;
import android.text.TextUtils;
import com.samsung.context.sdk.samsunganalytics.Configuration;
import com.samsung.context.sdk.samsunganalytics.LogBuilders;
import com.samsung.context.sdk.samsunganalytics.internal.Callback;
import com.samsung.context.sdk.samsunganalytics.internal.connection.API;
import com.samsung.context.sdk.samsunganalytics.internal.device.DeviceInfo;
import com.samsung.context.sdk.samsunganalytics.internal.util.ClientUtil;
import com.samsung.context.sdk.samsunganalytics.internal.util.Debug;
import com.samsung.context.sdk.samsunganalytics.internal.util.Preferences;
import com.samsung.context.sdk.samsunganalytics.internal.util.Utils;
import java.text.DateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import k9.a;
import yl.c;

/* JADX INFO: loaded from: classes2.dex */
public class PolicyUtils {
    private static final int ALL_NEW_DMA_VERSION = 600000000;
    public static final int DLS = 0;
    public static final int DMA_B = 2;
    public static final int DMA_P = 3;
    private static final int DMA_SUPPORT_VERSION = 540000000;
    public static final int NONE = -1;
    private static int senderType = -1;

    private static PolicyClient buildPolicyClient(Context context, Configuration configuration, DeviceInfo deviceInfo, Callback<Void, Boolean> callback) {
        Debug.LogENG("Build policy client, trid: " + configuration.getTrackingId().substring(0, 7) + ", uv: " + configuration.getVersion());
        return new PolicyClient(API.GET_POLICY, makePolicyParam(context, deviceInfo, configuration), Preferences.getPreferences(context), callback);
    }

    private static String getCSC() {
        return getSystemProperties("ro.csc.sales_code");
    }

    private static String getCountryIso() {
        return getSystemProperties("ro.csc.countryiso_code");
    }

    public static int getRemainingQuota(Context context, int i6) {
        int i10;
        int i11;
        int i12;
        SharedPreferences preferences = Preferences.getPreferences(context);
        int i13 = 0;
        if (i6 != 1) {
            if (i6 == 0) {
                i11 = preferences.getInt(Constants.KEY_DATA_QUOTA, 0);
                i12 = preferences.getInt(Constants.KEY_DATA_USED, 0);
            } else {
                i10 = 0;
            }
            return i13 - i10;
        }
        i11 = preferences.getInt(Constants.KEY_WIFI_QUOTA, 0);
        i12 = preferences.getInt(Constants.KEY_WIFI_USED, 0);
        i10 = i12;
        i13 = i11;
        return i13 - i10;
    }

    public static int getSenderType() {
        return senderType;
    }

    private static String getSystemProperties(String str) {
        try {
            return (String) Class.forName("android.os.SystemProperties").getMethod("get", String.class).invoke(null, str);
        } catch (Exception e3) {
            StringBuilder sbT = e.t("failed to get system properties : ", str, ", error : ");
            sbT.append(e3.getMessage());
            Debug.logwingW(sbT.toString());
            return "";
        }
    }

    public static int hasQuota(Context context, int i6, int i10) {
        int i11;
        int i12;
        int i13;
        SharedPreferences preferences = Preferences.getPreferences(context);
        if (i6 == 1) {
            i12 = preferences.getInt(Constants.KEY_WIFI_QUOTA, 0);
            i13 = preferences.getInt(Constants.KEY_WIFI_USED, 0);
            i11 = preferences.getInt(Constants.KEY_WIFI_ONCE_QUOTA, 0);
        } else if (i6 == 0) {
            i12 = preferences.getInt(Constants.KEY_DATA_QUOTA, 0);
            i13 = preferences.getInt(Constants.KEY_DATA_USED, 0);
            i11 = preferences.getInt(Constants.KEY_DATA_ONCE_QUOTA, 0);
        } else {
            i11 = 0;
            i12 = 0;
            i13 = 0;
        }
        StringBuilder sbS = e.s("Quota : ", i12, "/ Uploaded : ", i13, "/ limit : ");
        sbS.append(i11);
        sbS.append("/ size : ");
        sbS.append(i10);
        Debug.LogENG(sbS.toString());
        if (i12 >= i13 + i10) {
            if (i11 >= i10) {
                return 0;
            }
            Debug.LogD("DLS Sender", e.n("send result fail : Over once quota (limit: ", i11, "/ size: ", i10, ")"));
            return -11;
        }
        StringBuilder sbS2 = e.s("send result fail : Over daily quota (quota: ", i12, "/ uploaded: ", i13, "/ size: ");
        sbS2.append(i10);
        sbS2.append(")");
        Debug.LogD("DLS Sender", sbS2.toString());
        return -1;
    }

    public static boolean isPolicyExpired(Context context) {
        SharedPreferences preferences = Preferences.getPreferences(context);
        if (Utils.compareDays(1, Long.valueOf(preferences.getLong(Constants.LAST_QUOTA_RESET_DATE, 0L)))) {
            resetQuota(preferences);
        }
        return Utils.compareDays(preferences.getInt(Constants.POLICY_RINT, 1), Long.valueOf(preferences.getLong(Constants.POLICY_RECEIVED_DATE, 0L)));
    }

    private static Map<String, String> makePolicyParam(Context context, DeviceInfo deviceInfo, Configuration configuration) {
        HashMap map = new HashMap();
        map.put("pkn", context.getPackageName());
        map.put("dm", deviceInfo.getDeviceModel());
        if (!TextUtils.isEmpty(deviceInfo.getMcc())) {
            map.put("mcc", deviceInfo.getMcc());
        }
        if (!TextUtils.isEmpty(deviceInfo.getMnc())) {
            map.put("mnc", deviceInfo.getMnc());
        }
        map.put("uv", configuration.getVersion());
        map.put("sv", "6.05.062");
        map.put("tid", configuration.getTrackingId());
        String str = DateFormat.getTimeInstance(2, Locale.US).format(new Date());
        map.put("ts", str);
        map.put("hc", Validation.sha256(configuration.getTrackingId() + str + ClientUtil.SALT));
        String csc = getCSC();
        if (!TextUtils.isEmpty(csc)) {
            map.put("csc", csc);
        }
        String countryIso = getCountryIso();
        if (!TextUtils.isEmpty(countryIso)) {
            map.put(LogBuilders.Property.COUNTRY_CODE, countryIso);
        }
        return map;
    }

    private static void resetQuota(SharedPreferences sharedPreferences) {
        sharedPreferences.edit().putLong(Constants.LAST_QUOTA_RESET_DATE, System.currentTimeMillis()).putInt(Constants.KEY_DATA_USED, 0).putInt(Constants.KEY_WIFI_USED, 0).apply();
    }

    public static void setSenderType(Context context, Configuration configuration) {
        if (senderType != -1) {
            return;
        }
        int iG = a.G(context);
        if (iG >= DMA_SUPPORT_VERSION) {
            senderType = iG >= ALL_NEW_DMA_VERSION ? 3 : 2;
        } else {
            senderType = configuration.isEnableUseInAppLogging() ? 0 : -1;
        }
    }

    public static void updatePolicy(Context context, Configuration configuration, c cVar, DeviceInfo deviceInfo, Callback<Void, Boolean> callback) {
        ((oc.a) cVar).o(buildPolicyClient(context, configuration, deviceInfo, callback));
    }

    public static void useQuota(Context context, int i6, int i10) {
        SharedPreferences preferences = Preferences.getPreferences(context);
        if (i6 == 1) {
            preferences.edit().putInt(Constants.KEY_WIFI_USED, preferences.getInt(Constants.KEY_WIFI_USED, 0) + i10).apply();
        } else if (i6 == 0) {
            preferences.edit().putInt(Constants.KEY_DATA_USED, Preferences.getPreferences(context).getInt(Constants.KEY_DATA_USED, 0) + i10).apply();
        }
    }

    public static void updatePolicy(Context context, Configuration configuration, c cVar, DeviceInfo deviceInfo) {
        updatePolicy(context, configuration, cVar, deviceInfo, null);
    }
}
