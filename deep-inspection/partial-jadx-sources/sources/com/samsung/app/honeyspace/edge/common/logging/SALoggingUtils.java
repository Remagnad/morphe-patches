package com.samsung.app.honeyspace.edge.common.logging;

import android.app.KeyguardManager;
import android.content.ComponentName;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.support.v4.media.e;
import android.util.Log;
import android.widget.Toast;
import com.samsung.context.sdk.samsunganalytics.LogBuilders;
import com.samsung.context.sdk.samsunganalytics.SamsungAnalytics;
import hi.a;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class SALoggingUtils {
    private static final int LOGGING_ALL = 4;
    private static final int LOGGING_ENTRANCE = 1;
    private static final int LOGGING_EVENT = 3;
    private static final int LOGGING_FLOW = 2;
    public static final int LOGGING_NONE = 0;
    private static final String SA_LOGGING_CHECK_STATE = "sa_logging_check_state";
    private static final String TAG = "Edge.SALoggingUtils";
    private static Toast sToast;
    private static final boolean SAFE_DEBUG = a.P0();
    public static boolean sIsRevolved = false;
    public static boolean sIsPanelClicked = false;

    public static Map<String, String> getCustomDimen(String... strArr) {
        HashMap map = new HashMap();
        if (strArr == null) {
            return map;
        }
        for (int i6 = 0; i6 < strArr.length; i6++) {
            map.put(e.l("det", i6), strArr[i6]);
        }
        return map;
    }

    public static String getHandlerWidthDetail(int i6) {
        if (i6 == 0) {
            return SALoggingId.EdgeHandleSettings.THIN;
        }
        return i6 == 1 ? SALoggingId.EdgeHandleSettings.MIDDLE : SALoggingId.EdgeHandleSettings.THICK;
    }

    public static int getSaLoggingCheckState(Context context) {
        return Settings.System.getInt(context.getContentResolver(), SA_LOGGING_CHECK_STATE, 0);
    }

    public static void initUserActionFlag() {
        sIsPanelClicked = false;
        sIsRevolved = false;
    }

    public static boolean isPanelClicked() {
        return sIsPanelClicked;
    }

    public static boolean isRevolved() {
        return sIsRevolved;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void lambda$printSALog$0(Context context, String str) {
        Toast toastMakeText = Toast.makeText(context, str, 0);
        sToast = toastMakeText;
        toastMakeText.show();
    }

    public static void loggingBackgroundProcess(Context context) {
        ComponentName componentNameK = a.K(context, 1);
        if (componentNameK == null) {
            return;
        }
        KeyguardManager keyguardManager = (KeyguardManager) context.getSystemService("keyguard");
        String className = componentNameK.getClassName();
        if (keyguardManager.isKeyguardLocked()) {
            String strJ = com.honeyspace.ui.common.parser.a.j(className, "_LockScreen");
            className = keyguardManager.isKeyguardSecure() ? com.honeyspace.ui.common.parser.a.j(strJ, "_Secure") : com.honeyspace.ui.common.parser.a.j(strJ, "_NonSecure");
        }
        sendEventLogWithoutSI(context, SALoggingId.Common.EDGE_PANELS_HANDLE_OPEN, className);
    }

    public static void printSALog(Context context, String str, String str2, String str3, Long l10) {
        if (!SAFE_DEBUG || getSaLoggingCheckState(context) == 0) {
            return;
        }
        StringBuilder sb2 = new StringBuilder("Edge panel SA Logging");
        String str4 = "";
        sb2.append(str != null ? " screenID: ".concat(str) : "");
        sb2.append(str2 != null ? " eventID: ".concat(str2) : "");
        sb2.append(str3 != null ? " detail : ".concat(str3) : "");
        if (l10 != null) {
            str4 = " value: " + l10;
        }
        sb2.append(str4);
        new Handler(Looper.getMainLooper()).post(new ak.a(context, 0, sb2.toString()));
    }

    public static void sendEventLog(Context context, String str, String str2, long j10) {
        StringBuilder sbM = i4.e.m("SendEventLog... screenID:", str, ", eventID:", str2, ", value:");
        sbM.append(j10);
        Log.i(TAG, sbM.toString());
        SamsungAnalytics.getInstance().sendLog(new LogBuilders.EventBuilder().setScreenView(str).setEventName(str2).setEventValue(j10).build());
        printSALog(context, str, str2, null, Long.valueOf(j10));
    }

    public static void sendEventLogWithoutSI(Context context, String str, String str2, long j10) {
        StringBuilder sbM = i4.e.m("SendEventLog... eventID:", str, ", detail:", str2, ", value:");
        sbM.append(j10);
        Log.i(TAG, sbM.toString());
        HashMap map = new HashMap();
        map.put("det", str2);
        SamsungAnalytics.getInstance().sendLog(new LogBuilders.EventBuilder().setEventName(str).setEventValue(j10).setDimension(map).build());
        printSALog(context, null, str, str2, Long.valueOf(j10));
    }

    public static void sendScreenLog(Context context, String str) {
        Log.i(TAG, "SendEventLog... screenID:" + str);
        SamsungAnalytics.getInstance().sendLog(new LogBuilders.ScreenViewBuilder().setScreenView(str).build());
        printSALog(context, str, null, null, null);
    }

    public static void setIsPanelClicked(boolean z2) {
        sIsPanelClicked = z2;
    }

    public static void setIsRevolved(boolean z2) {
        sIsRevolved = z2;
    }

    public static void sendEventLog(Context context, String str, String str2, String str3) {
        StringBuilder sbM = i4.e.m("SendEventLog... screenID:", str, ", eventID:", str2, ", detail:");
        sbM.append(str3);
        Log.i(TAG, sbM.toString());
        HashMap map = new HashMap();
        map.put("det", str3);
        SamsungAnalytics.getInstance().sendLog(new LogBuilders.EventBuilder().setScreenView(str).setEventName(str2).setDimension(map).build());
        printSALog(context, str, str2, str3, null);
    }

    public static void sendEventLogWithoutSI(Context context, String str, String str2) {
        Log.i(TAG, "SendEventLog... eventID:" + str + ", detail:" + str2);
        HashMap map = new HashMap();
        map.put("det", str2);
        SamsungAnalytics.getInstance().sendLog(new LogBuilders.EventBuilder().setEventName(str).setDimension(map).build());
        printSALog(context, null, str, str2, null);
    }

    public static void sendEventLogWithoutSI(Context context, String str, Map<String, String> map) {
        Log.i(TAG, "SendEventLog... eventID:" + str + ", customDimen:" + map);
        SamsungAnalytics.getInstance().sendLog(new LogBuilders.EventBuilder().setEventName(str).setDimension(map).build());
        printSALog(context, null, str, map.toString(), null);
    }

    public static void sendEventLogWithoutSI(Context context, String str, long j10) {
        Log.i(TAG, "SendEventLog... eventID:" + str + ", value:" + j10);
        SamsungAnalytics.getInstance().sendLog(new LogBuilders.EventBuilder().setEventName(str).setEventValue(j10).build());
        printSALog(context, null, str, null, Long.valueOf(j10));
    }

    public static void sendEventLog(Context context, String str, String str2) {
        Log.i(TAG, "SendEventLog... screenID:" + str + ", eventID:" + str2);
        SamsungAnalytics.getInstance().sendLog(new LogBuilders.EventBuilder().setScreenView(str).setEventName(str2).build());
        printSALog(context, str, str2, null, null);
    }

    public static void sendEventLogWithoutSI(Context context, String str) {
        Log.i(TAG, "SendEventLog... eventID:" + str);
        SamsungAnalytics.getInstance().sendLog(new LogBuilders.EventBuilder().setEventName(str).build());
        printSALog(context, null, str, null, null);
    }
}
