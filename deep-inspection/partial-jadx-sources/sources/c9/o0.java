package c9;

import android.app.SearchableInfo;
import android.database.Cursor;
import android.net.Uri;

/* JADX INFO: loaded from: classes.dex */
public abstract class o0 extends u0 {
    public static d d(Cursor cursor, SearchableInfo searchableInfo) {
        gi.k.m(searchableInfo, "searchableInfo");
        d dVar = new d();
        String strB = u0.b(cursor, "suggest_text_1");
        if (strB != null) {
            dVar.f4204a = strB;
        }
        String strB2 = u0.b(cursor, "suggest_text_2");
        if (strB2 != null) {
            dVar.f4205b = strB2;
        }
        String suggestPackage = searchableInfo.getSuggestPackage();
        gi.k.l(suggestPackage, "searchableInfo.suggestPackage");
        Uri uriC = u0.c(cursor, suggestPackage);
        if (uriC != null) {
            dVar.f4210g = uriC;
        }
        String strB3 = u0.b(cursor, "suggest_group");
        if (strB3 != null) {
            dVar.f4209f = strB3;
        }
        return dVar;
    }
}
