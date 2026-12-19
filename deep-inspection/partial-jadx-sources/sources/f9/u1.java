package f9;

import android.content.ComponentName;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.search.datamodel.repository.SuggestionDatabase;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class u1 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f10743e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ComponentName f10744h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f10745i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f10746j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f10747k;

    @Inject
    public u1(@ApplicationContext Context context, SuggestionDatabase suggestionDatabase) {
        gi.k.m(context, "context");
        gi.k.m(suggestionDatabase, "suggestionDatabase");
        this.f10743e = context;
        this.f10744h = new ComponentName("com.android.settings", "com.samsung.android.settings.search.devicesearch.DeviceSearchTrampoline");
        this.f10745i = "query";
        this.f10746j = SALogging.Constants.Detail.KEY_TYPE;
        this.f10747k = "tag";
    }

    public final ArrayList a() {
        t1 t1Var;
        ArrayList arrayList;
        ArrayList arrayList2 = new ArrayList();
        long jA = en.d.a();
        t1 t1Var2 = new t1();
        String str = SALogging.Constants.Detail.KEY_TYPE;
        Context context = this.f10743e;
        gi.k.m(context, "context");
        ArrayList arrayList3 = new ArrayList();
        try {
            try {
                Cursor cursorQuery = context.getContentResolver().query(new Uri.Builder().scheme("content").authority("com.samsung.android.settings.intelligence.search.provider.SettingSearchProvider").appendPath("search_history").appendQueryParameter("queryLimit", String.valueOf(5)).build(), new String[]{"query", SALogging.Constants.Detail.KEY_TYPE}, null, null, null);
                if (cursorQuery != null) {
                    try {
                        cursorQuery.moveToFirst();
                        while (true) {
                            String string = cursorQuery.getString(cursorQuery.getColumnIndexOrThrow("query"));
                            int i6 = cursorQuery.getInt(cursorQuery.getColumnIndexOrThrow(str));
                            k9.b bVar = new k9.b();
                            gi.k.l(string, "query");
                            bVar.f16203a = string;
                            bVar.f16204b = i6 == 0 ? "0" : "1";
                            String str2 = str;
                            bVar.f16205c = System.currentTimeMillis();
                            arrayList3.add(bVar);
                            if (!cursorQuery.moveToNext() || arrayList3.size() >= 5) {
                                break;
                            }
                            str = str2;
                        }
                        k9.c.l(cursorQuery, null);
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            k9.c.l(cursorQuery, th2);
                            throw th3;
                        }
                    }
                }
            } catch (Exception unused) {
                LogTagBuildersKt.info(t1Var2, "getUpdatedSettingsHistory: invalid cursor info");
            }
            Cursor cursorQuery2 = context.getContentResolver().query(new Uri.Builder().scheme("content").authority("com.samsung.android.settings.intelligence.search.provider.SettingSearchProvider").appendPath("tag").appendQueryParameter("queryLimit", String.valueOf(5)).build(), new String[]{"title"}, null, null, null);
            if (cursorQuery2 != null) {
                try {
                    cursorQuery2.moveToFirst();
                    do {
                        k9.b bVar2 = new k9.b();
                        String string2 = cursorQuery2.getString(cursorQuery2.getColumnIndexOrThrow("title"));
                        gi.k.l(string2, "cursor.getString(cursor.…rThrow(COLUMN_TAG_TITLE))");
                        bVar2.f16203a = string2;
                        bVar2.f16204b = "2";
                        bVar2.f16205c = System.currentTimeMillis();
                        arrayList.add(bVar2);
                        if (!cursorQuery2.moveToNext()) {
                            break;
                        }
                    } while (arrayList.size() < 5);
                    k9.c.l(cursorQuery2, null);
                } catch (Throwable th4) {
                    try {
                        throw th4;
                    } catch (Throwable th5) {
                        k9.c.l(cursorQuery2, th4);
                        throw th5;
                    }
                }
            }
        } catch (Exception unused2) {
            LogTagBuildersKt.info(t1Var, "getUpdatedSettingsTag: invalid cursor info");
        }
        arrayList2.addAll(arrayList3);
        t1Var = new t1();
        arrayList = new ArrayList();
        arrayList2.addAll(arrayList);
        LogTagBuildersKt.info(this, "getFromProvider: takes ".concat(en.a.f(en.e.a(jA))));
        return arrayList2;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "SettingSuggestionManager";
    }
}
