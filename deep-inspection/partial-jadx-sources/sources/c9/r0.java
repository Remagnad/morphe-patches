package c9;

import android.app.SearchableInfo;
import android.database.Cursor;
import android.net.Uri;

/* JADX INFO: loaded from: classes.dex */
public final class r0 extends u0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final r0 f4255e = new r0();

    public final i0 d(Cursor cursor, SearchableInfo searchableInfo) {
        gi.k.m(searchableInfo, "searchableInfo");
        r rVar = new r();
        String strB = u0.b(cursor, "suggest_text_1");
        if (strB != null) {
            rVar.f4204a = strB;
        }
        String strB2 = u0.b(cursor, "suggest_text_2");
        if (strB2 != null) {
            rVar.f4205b = strB2;
        }
        String suggestPackage = searchableInfo.getSuggestPackage();
        gi.k.l(suggestPackage, "searchableInfo.suggestPackage");
        Uri uriC = u0.c(cursor, suggestPackage);
        if (uriC != null) {
            rVar.f4210g = uriC;
        }
        String suggestPackage2 = searchableInfo.getSuggestPackage();
        gi.k.l(suggestPackage2, "searchableInfo.suggestPackage");
        Uri uriA = u0.a(u0.b(cursor, "suggest_icon_2"), suggestPackage2);
        if (uriA != null) {
            rVar.f4254m = uriA;
        }
        String strB3 = u0.b(cursor, "suggest_group");
        if (strB3 != null) {
            rVar.f4209f = strB3;
        }
        return rVar;
    }
}
