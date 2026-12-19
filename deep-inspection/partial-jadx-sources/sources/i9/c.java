package i9;

import android.content.Context;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.LoggingThread;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.log.SALoggingUtils;
import com.samsung.context.sdk.samsunganalytics.LogBuilders;
import com.samsung.context.sdk.samsunganalytics.SamsungAnalytics;
import f.e;
import f9.p1;
import f9.t0;
import gi.k;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class c extends LoggingThread implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final c f14208e = new c();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final String f14209h = "SearchSAUtils";

    public static void e(String str, int i6, String str2) {
        k.m(str2, "detail");
        g(str, str2, i6);
    }

    public static void g(String str, String str2, long j10) {
        k.m(str2, "detail");
        HashMap map = new HashMap();
        map.put("det", str2);
        Map<String, String> mapBuild = new LogBuilders.EventBuilder().setEventId("FD_".concat(str)).setDimension(map).setEventValue(j10).build();
        k.l(mapBuild, "EventBuilder()\n         …\n                .build()");
        h(mapBuild);
    }

    public static void h(Map map) {
        SamsungAnalytics.getInstance().sendLog(map);
    }

    public final void a(String str, String str2, String str3, String str4) {
        k.m(str2, "detail");
        k.m(str4, "evValue");
        HashMap map = new HashMap();
        map.put("det", str2);
        map.put(str3, str4);
        b(str, map);
    }

    public final void b(String str, HashMap map) {
        launchLogging(new e(17, str, map));
    }

    public final void c(int i6, final String str) {
        final long j10 = i6;
        launchLogging(new Runnable() { // from class: i9.b
            @Override // java.lang.Runnable
            public final void run() {
                String str2 = str;
                k.m(str2, "$eventId");
                Map<String, String> mapBuild = new LogBuilders.EventBuilder().setEventId("FD_".concat(str2)).setEventValue(j10).build();
                k.l(mapBuild, "EventBuilder()\n         …                 .build()");
                c.f14208e.getClass();
                c.h(mapBuild);
            }
        });
    }

    public final void d(String str) {
        launchLogging(new androidx.activity.b(20, str));
    }

    public final void f(String str, String str2) {
        k.m(str2, "detail");
        launchLogging(new a(str, 1, str2));
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return f14209h;
    }

    public final void i(String str, String str2) {
        launchLogging(new a(str, 0, str2));
    }

    public final void j(Context context, t0 t0Var, p1 p1Var) {
        try {
            SALoggingUtils.INSTANCE.getShardPreferenceEditor(context, SALogging.HOME_SA_STATUS_SHARED_PREFS).putBoolean(SALogging.Constants.Status.KEY_SHOW_SUGGESTED_APPS, t0Var.f()).putInt(SALogging.Constants.Status.KEY_SUGGESTED_APPS_ROW, context.getSharedPreferences("pref_default", 0).getBoolean("expand_suggestion_apps", false) ? 2 : 1).putBoolean(SALogging.Constants.Status.KEY_SHOW_SEARCH_SUGGESTION, t0Var.d()).putBoolean(SALogging.Constants.Status.KEY_SHOW_SUGGESTED_SETTINGS, t0Var.e()).putBoolean(SALogging.Constants.Status.KEY_SHOW_DOWNLOADS_SCREENSHOTS, t0Var.b()).putBoolean(SALogging.Constants.Status.KEY_SHOW_SEARCH_HISTORY, t0Var.c()).putBoolean(SALogging.Constants.Status.KEY_SHOW_HIDDEN_APPS, t0Var.f10712a.getSharedPreferences("pref_default", 0).getBoolean("show_hidden_apps", false)).putBoolean(SALogging.Constants.Status.KEY_SELECT_SEARCH_LOCATIONS, p1Var.isAllItemsEnabled()).putBoolean(SALogging.Constants.Status.KEY_SEARCH_FOR_PLACE, p1Var.isBranchEnable()).apply();
        } catch (Exception e3) {
            LogTagBuildersKt.info(this, "updateSASettingsPref: " + e3);
        }
    }
}
