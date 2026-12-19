package f9;

import android.content.ContentResolver;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.CancellationSignal;
import android.os.UserHandle;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.iconview.LiveIconSupplier;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class m implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ContentResolver f10639e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Locale f10640h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CancellationSignal f10641i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Uri f10642j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Uri f10643k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f10644l;

    public m(ContentResolver contentResolver, Locale locale, CancellationSignal cancellationSignal) {
        gi.k.m(contentResolver, "contentResolver");
        gi.k.m(cancellationSignal, "cancellationSignal");
        this.f10639e = contentResolver;
        this.f10640h = locale;
        this.f10641i = cancellationSignal;
        this.f10642j = Uri.parse("content://com.samsung.android.scs.ai.search/v1/application");
        this.f10643k = Uri.parse("content://com.samsung.android.scs.ai.search/v1/suggest");
        this.f10644l = "query-arg-suggest-target-indexes";
    }

    public final List a(String str, long j10, boolean z2) {
        gi.k.m(str, "query");
        try {
            HashMap map = new HashMap();
            Boolean bool = Boolean.TRUE;
            map.put("isTransliterationEnabled", bool);
            map.put("isInitialEnabled", bool);
            long jA = en.d.a();
            List listB = b(str, j10, z2, map, this.f10641i);
            LogTagBuildersKt.debug(this, "time normal search: " + en.a.f(en.e.a(jA)) + " ms");
            if (!listB.isEmpty()) {
                return listB;
            }
            map.clear();
            map.put("isExtremeFuzzyEnabled", bool);
            if (gi.k.d(Locale.KOREA.getLanguage(), this.f10640h.getLanguage())) {
                map.put("isKoreanQwertyConversionEnabled", bool);
            }
            long jA2 = en.d.a();
            List listB2 = b(str, j10, z2, map, this.f10641i);
            LogTagBuildersKt.debug(this, "time extreme search: " + en.a.f(en.e.a(jA2)) + " ms");
            return nm.m.W0(listB2);
        } catch (Exception e3) {
            LogTagBuildersKt.debug(this, "Fail to get application query result: " + e3);
            return nm.o.f18313e;
        }
    }

    public final List b(String str, long j10, boolean z2, HashMap map, CancellationSignal cancellationSignal) {
        ArrayList arrayList = new ArrayList();
        Bundle bundle = new Bundle();
        if (j10 > 0) {
            bundle.putInt("android:query-arg-limit", (int) j10);
        }
        bundle.putString("android:query-arg-sql-selection", str);
        bundle.putBoolean("query-arg-include-hidden-apps", z2);
        if (!map.isEmpty()) {
            Set setKeySet = map.keySet();
            gi.k.l(setKeySet, "queryPolicy.keys");
            LogTagBuildersKt.debug(this, "getApplicationPredictions: ".concat(nm.m.M0(setKeySet, ",", null, null, null, 62)));
            bundle.putSerializable("query-arg-lucene-query-policy", new HashMap(map));
        }
        LogTagBuildersKt.debug(this, "request predictions for application: ql=" + str.length());
        Cursor cursorQuery = this.f10639e.query(this.f10642j, null, bundle, cancellationSignal);
        if (cursorQuery == null) {
            nm.o oVar = nm.o.f18313e;
            LogTagBuildersKt.debug(this, "No App Results with Cursor");
            return oVar;
        }
        try {
            LogTagBuildersKt.debug(this, "App Predictions Results : " + cursorQuery.getCount());
            Bundle extras = cursorQuery.getExtras();
            gi.k.l(extras, "cursor.extras");
            boolean zD = gi.k.d("ready", extras.getString("index_status", "ready"));
            LogTagBuildersKt.debug(this, "valid check: " + zD);
            if (!zD) {
                throw new RuntimeException("Invalid result. not ready");
            }
            while (cursorQuery.moveToNext()) {
                arrayList.add(d(cursorQuery));
            }
            k9.c.l(cursorQuery, null);
            return arrayList;
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                k9.c.l(cursorQuery, th2);
                throw th3;
            }
        }
    }

    public final ArrayList c(String str, HashMap map) {
        ArrayList arrayList = new ArrayList();
        Bundle bundle = new Bundle();
        bundle.putInt("android:query-arg-limit", 2);
        bundle.putString("android:query-arg-sql-selection", "key_word=?");
        bundle.putStringArray("android:query-arg-sql-selection-args", new String[]{str});
        bundle.putString("android:query-arg-sql-sort-order", null);
        bundle.putStringArray(this.f10644l, new String[]{"com.android.settings", LiveIconSupplier.Type.PACKAGE_CALENDAR});
        if (map != null) {
            bundle.putSerializable("query-arg-lucene-query-policy", map);
        }
        try {
            Cursor cursorQuery = this.f10639e.query(this.f10643k, null, bundle, this.f10641i);
            if (cursorQuery != null) {
                while (cursorQuery.moveToNext()) {
                    try {
                        String string = cursorQuery.getString(cursorQuery.getColumnIndexOrThrow("suggest"));
                        if (!dn.n.k0(str, string, true)) {
                            gi.k.l(string, "suggestedItem");
                            arrayList.add(new c9.w(string));
                        }
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            k9.c.l(cursorQuery, th2);
                            throw th3;
                        }
                    }
                }
                k9.c.l(cursorQuery, null);
            }
        } catch (Exception unused) {
            LogTagBuildersKt.info(this, "getBixbyPredictions: fail get bixby keyword");
        }
        return arrayList;
    }

    public final c9.b d(Cursor cursor) {
        String string = cursor.getString(cursor.getColumnIndexOrThrow(ParserConstants.ATTR_PACKAGE_NAME));
        String string2 = cursor.getString(cursor.getColumnIndexOrThrow(ExternalMethodEvent.COMPONENT_NAME));
        String string3 = cursor.getString(cursor.getColumnIndexOrThrow(SharedDataConstants.STACKED_WIDGET_LABEL_KEY));
        String string4 = cursor.getString(cursor.getColumnIndexOrThrow("user"));
        int iSemGetMyUserId = UserHandle.semGetMyUserId();
        try {
            gi.k.l(string4, "user");
            iSemGetMyUserId = Integer.parseInt(string4);
        } catch (Exception e3) {
            LogTagBuildersKt.debug(this, "Fail to get userId " + e3);
        }
        c9.b bVar = new c9.b();
        gi.k.l(string3, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        bVar.i(string3);
        gi.k.l(string, ParserConstants.ATTR_PACKAGE_NAME);
        bVar.m(string);
        gi.k.l(string2, ParserConstants.ATTR_CLASS_NAME);
        bVar.l(string2);
        bVar.o(iSemGetMyUserId);
        return bVar;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "BixbyProvider";
    }
}
