package com.samsung.context.sdk.samsunganalytics;

import android.app.Application;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.text.TextUtils;
import android.webkit.CookieManager;
import android.webkit.WebView;
import com.samsung.context.sdk.samsunganalytics.internal.Tracker;
import com.samsung.context.sdk.samsunganalytics.internal.policy.Validation;
import com.samsung.context.sdk.samsunganalytics.internal.util.Debug;
import com.samsung.context.sdk.samsunganalytics.internal.util.Utils;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes2.dex */
public class SamsungAnalytics {
    public static final String SDK_VERSION = "6.05.062";
    private static SamsungAnalytics instance;
    private Tracker tracker;

    private SamsungAnalytics(Application application, Configuration configuration) {
        this.tracker = null;
        if (Validation.isValid(application, configuration)) {
            this.tracker = new Tracker(application, configuration);
        }
    }

    public static Configuration getConfiguration() {
        if (isInstanceNull()) {
            return null;
        }
        return instance.tracker.getConfiguration();
    }

    /* JADX WARN: Code duplicated, block: B:29:0x0060 A[Catch: NullPointerException -> 0x006f, TRY_ENTER, TryCatch #2 {NullPointerException -> 0x006f, blocks: (B:3:0x0003, B:5:0x000f, B:7:0x001b, B:13:0x0036, B:18:0x003e, B:29:0x0060, B:30:0x0063, B:31:0x0064), top: B:38:0x0003 }] */
    private String getDeviceId(Context context) throws Throwable {
        Cursor cursorQuery;
        try {
            if (this.tracker.getConfiguration().isEnableAutoDeviceId() && !this.tracker.getConfiguration().isEnableUseInAppLogging()) {
                try {
                    cursorQuery = context.getContentResolver().query(Uri.parse("content://com.sec.android.log.diagmonagent.sa/deviceid"), null, null, null);
                    if (cursorQuery != null) {
                        try {
                            try {
                                if (cursorQuery.moveToNext()) {
                                    String string = cursorQuery.getString(0);
                                    cursorQuery.close();
                                    return string;
                                }
                            } catch (Exception e3) {
                                e = e3;
                                Debug.logwingW("failed to get deviceId from DMA : " + e.getMessage());
                                if (cursorQuery != null) {
                                }
                                return this.tracker.getConfiguration().getDeviceId();
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            if (cursorQuery != null) {
                                cursorQuery.close();
                            }
                            throw th;
                        }
                    }
                    if (cursorQuery != null) {
                        cursorQuery.close();
                    }
                } catch (Exception e10) {
                    e = e10;
                    cursorQuery = null;
                } catch (Throwable th3) {
                    th = th3;
                    cursorQuery = null;
                    if (cursorQuery != null) {
                        cursorQuery.close();
                    }
                    throw th;
                }
            }
            return this.tracker.getConfiguration().getDeviceId();
        } catch (NullPointerException e11) {
            Debug.LogException(getClass(), e11);
            return null;
        }
    }

    public static SamsungAnalytics getInstance() {
        if (instance == null) {
            Utils.throwException("call after setConfiguration() method");
            if (!Utils.isEngBin()) {
                return getInstanceAndConfig(null, null);
            }
        }
        return instance;
    }

    private static SamsungAnalytics getInstanceAndConfig(Application application, Configuration configuration) {
        if (isInstanceNull() || isTcTypeChanged(application, configuration)) {
            synchronized (SamsungAnalytics.class) {
                if (isTcTypeChanged(application, configuration)) {
                    instance = SamsungAnalyticsHolder.getInstance(configuration);
                }
                if (isInstanceNull()) {
                    SamsungAnalytics samsungAnalytics = new SamsungAnalytics(application, configuration);
                    instance = samsungAnalytics;
                    SamsungAnalyticsHolder.putInstance(samsungAnalytics, configuration);
                }
            }
        }
        return instance;
    }

    private static boolean isInstanceNull() {
        SamsungAnalytics samsungAnalytics = instance;
        return samsungAnalytics == null || samsungAnalytics.tracker == null;
    }

    private static boolean isTcTypeChanged(Application application, Configuration configuration) {
        if (isInstanceNull()) {
            return false;
        }
        return Utils.isTcTypeChanged(application.getApplicationContext(), instance.tracker.getConfiguration(), configuration);
    }

    public static void setConfiguration(Application application, Configuration configuration) {
        getInstanceAndConfig(application, configuration);
    }

    public void deleteLogData() {
        try {
            this.tracker.deleteLogData();
        } catch (NullPointerException e3) {
            Debug.LogException(getClass(), e3);
        }
    }

    public void deleteSensitiveLogData() {
        try {
            this.tracker.deleteSensitiveLogData();
        } catch (NullPointerException e3) {
            Debug.LogException(getClass(), e3);
        }
    }

    public SamsungAnalytics enableAutoActivityTracking() {
        try {
            this.tracker.enableAutoActivityTracking();
        } catch (NullPointerException e3) {
            Debug.LogException(getClass(), e3);
        }
        return this;
    }

    public void registerSettingPref(Map<String, Set<String>> map) {
        try {
            this.tracker.registerSettingPref(map);
        } catch (NullPointerException e3) {
            Debug.LogException(getClass(), e3);
        }
    }

    public int sendLog(Map<String, String> map) {
        try {
            return this.tracker.sendLog(map);
        } catch (NullPointerException unused) {
            return -100;
        }
    }

    public void useWebAppLogging(Context context, WebView webView, String[] strArr) throws Throwable {
        if (context == null) {
            Utils.throwException("useWebAppLogging: context is null");
            return;
        }
        if (strArr == null) {
            Utils.throwException("useWebAppLogging: domain is null");
            return;
        }
        Tracker tracker = this.tracker;
        if (tracker == null || tracker.getConfiguration() == null) {
            Utils.throwException("useWebAppLogging: call after setConfiguration() method");
            return;
        }
        CookieManager cookieManager = CookieManager.getInstance();
        cookieManager.setAcceptCookie(true);
        cookieManager.setAcceptThirdPartyCookies(webView, true);
        webView.getSettings().setJavaScriptEnabled(true);
        int auidType = TextUtils.isEmpty(this.tracker.getConfiguration().getDeviceId()) ? 4 : this.tracker.getConfiguration().getAuidType();
        String deviceId = getDeviceId(context);
        String packageName = context.getPackageName();
        String str = Build.MODEL;
        if (TextUtils.isEmpty(deviceId)) {
            Debug.LogE("useWebAppLogging: device id is null");
            return;
        }
        for (String str2 : strArr) {
            cookieManager.setCookie(str2, "_sa_auid=" + deviceId);
            cookieManager.setCookie(str2, "_sa_apn=" + packageName);
            cookieManager.setCookie(str2, "_sa_at=" + auidType);
            cookieManager.setCookie(str2, "_sa_dm=" + str);
        }
    }
}
