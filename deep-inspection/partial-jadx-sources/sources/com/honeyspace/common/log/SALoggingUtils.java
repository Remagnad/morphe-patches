package com.honeyspace.common.log;

import android.app.Application;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.util.Log;
import com.android.systemui.flags.FlagManager;
import com.samsung.context.sdk.samsunganalytics.Configuration;
import com.samsung.context.sdk.samsunganalytics.LogBuilders;
import com.samsung.context.sdk.samsunganalytics.SamsungAnalytics;
import gi.k;
import i4.e;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import xn.s;
import zl.b;

/* JADX INFO: loaded from: classes.dex */
public final class SALoggingUtils extends LoggingThread implements LogTag {
    private static final long INVALID_LONG_VALUE = -1;
    private static final String INVALID_STRING_VALUE = "";
    public static final String SA_APPLICATION = "application";
    public static final String SA_CATEGORY = "category";
    public static final String SA_DETAIL = "detail";
    public static final String SA_EVENT_ID = "event_id";
    public static final String SA_POSITION = "position";
    public static final String SA_SCREEN_ID = "screen_id";
    public static final String SA_SOURCE = "source";
    public static final String SA_VALUE_LONG = "long";
    public static final SALoggingUtils INSTANCE = new SALoggingUtils();
    private static final String tag = "SALoggingUtils";
    private static final String TRACKING_ID = "4C7-399-5010210";
    private static final String SERVICE_ID = "exitmqobp9";
    private static final String VERSION = "15.0";

    private SALoggingUtils() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void sendEvent$lambda$2(String str, String str2, Map map, long j10, String str3) {
        Map<String, String> mapBuild;
        k.m(str, "$eventId");
        k.m(str2, "$screenId");
        k.m(map, "$dimension");
        k.m(str3, "$detail");
        SamsungAnalytics samsungAnalytics = SamsungAnalytics.getInstance();
        if (str.length() == 0) {
            mapBuild = new LogBuilders.ScreenViewBuilder().setScreenView(str2).build();
        } else {
            LogBuilders.EventBuilder eventId = new LogBuilders.EventBuilder().setScreenView(str2).setEventId(str);
            if (j10 != -1) {
                eventId.setEventValue(j10);
            }
            if (!k.d(str3, "")) {
                map.put("det", str3);
            }
            eventId.setDimension(map);
            mapBuild = eventId.build();
        }
        samsungAnalytics.sendLog(mapBuild);
        SALoggingUtils sALoggingUtils = INSTANCE;
        StringBuilder sbM = e.m("SA Logging screenID: ", str2, " eventId: ", str, " detail: ");
        sbM.append(map);
        sbM.append(" value: ");
        sbM.append(j10);
        LogTagBuildersKt.info(sALoggingUtils, sbM.toString());
    }

    public final SharedPreferences.Editor getShardPreferenceEditor(Context context, String str) {
        k.m(context, "context");
        k.m(str, FlagManager.EXTRA_NAME);
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(str, 0).edit();
        k.l(editorEdit, "context.getSharedPrefere…text.MODE_PRIVATE).edit()");
        return editorEdit;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return tag;
    }

    public final void registerSharedPreference(String str, List<String> list) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(list, "list");
        SamsungAnalytics samsungAnalytics = SamsungAnalytics.getInstance();
        LogBuilders.SettingPrefBuilder settingPrefBuilder = new LogBuilders.SettingPrefBuilder();
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            settingPrefBuilder.addKey(str, (String) it.next());
        }
        samsungAnalytics.registerSettingPref(settingPrefBuilder.build());
    }

    public final void sendEvent(final String str, final String str2, final String str3, final long j10, final Map<String, String> map) {
        k.m(str, "screenId");
        k.m(str2, "eventId");
        k.m(str3, "detail");
        k.m(map, "dimension");
        launchLogging(new Runnable() { // from class: com.honeyspace.common.log.a
            @Override // java.lang.Runnable
            public final void run() {
                SALoggingUtils.sendEvent$lambda$2(str2, str, map, j10, str3);
            }
        });
    }

    public final void setConfiguration(Application application) {
        int i6;
        k.m(application, "app");
        Configuration configuration = new Configuration();
        String str = TRACKING_ID;
        SamsungAnalytics.setConfiguration(application, configuration.setTrackingId(str).setVersion(VERSION).enableAutoDeviceId().setAlwaysRunningApp(true));
        s.N(application, str);
        if (b.f26451e == 3) {
            s.j0("setDefaultConfiguration can't be used because CustomLogging is using");
        } else if (b.f26447a != null) {
            s.j0("setDefaultConfiguration is already set");
        } else {
            try {
                i6 = application.getPackageManager().getPackageInfo("com.sec.android.diagmonagent", 0).versionCode;
            } catch (PackageManager.NameNotFoundException unused) {
                s.o("DMA Client is not exist");
                i6 = 0;
            }
            if (i6 == 0) {
                Log.w(bm.a.f3905a, "It is not supported : NO_DMA");
            } else {
                h0.e eVar = new h0.e(application);
                eVar.f12593d = str;
                eVar.f12595f = "D";
                if (bm.a.a(application) == 1) {
                    com.google.gson.internal.e eVar2 = (com.google.gson.internal.e) eVar.f12598i;
                    String str2 = (String) eVar.f12595f;
                    eVar2.f5718c = str2;
                    if ("S".equals(str2)) {
                        eVar2.f5718c = "Y";
                    }
                    if (((String) eVar2.f5718c).isEmpty()) {
                        Log.w(bm.a.f3905a, "Empty agreement");
                        eVar2.f5717b = false;
                    } else if ("Y".equals((String) eVar2.f5718c) || "D".equals((String) eVar2.f5718c)) {
                        eVar2.f5717b = true;
                    } else {
                        Log.w(bm.a.f3905a, "Wrong agreement : " + str2);
                        eVar2.f5717b = false;
                    }
                } else if ("D".equals((String) eVar.f12595f) || "S".equals((String) eVar.f12595f)) {
                    eVar.f12590a = true;
                } else {
                    eVar.f12590a = false;
                }
                b.f26447a = eVar;
                b.f26451e = 2;
                s.m("setConfiguration type : ".concat(w1.a.g(2)));
                b.Q();
            }
        }
        try {
            h0.e eVar3 = b.f26447a;
            if (eVar3 == null) {
                Log.w(bm.a.f3905a, "UncaughtExceptionLogging can't be enabled because Configuration is null");
                return;
            }
            s.N((Context) eVar3.f12592c, (String) eVar3.f12593d);
            if (b.f26451e == 1) {
                s.j0("You first have to call configuration method");
            } else {
                if (b.f26450d) {
                    s.j0("UncaughtExceptionLogging is already enabled");
                    return;
                }
                b.f26450d = true;
                b.f26449c = Thread.getDefaultUncaughtExceptionHandler();
                Thread.setDefaultUncaughtExceptionHandler(new zl.a(application, b.f26449c, b.f26447a));
            }
        } catch (Exception e3) {
            s.o("failed to enableUncaughtExceptionLogging" + e3);
        }
    }
}
