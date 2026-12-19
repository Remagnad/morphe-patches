package c9;

import android.app.SearchableInfo;
import android.database.Cursor;
import android.net.Uri;

/* JADX INFO: loaded from: classes.dex */
public final class q0 extends u0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final q0 f4253e = new q0();

    public final i0 d(Cursor cursor, SearchableInfo searchableInfo) {
        gi.k.m(searchableInfo, "searchableInfo");
        n nVar = new n();
        String strB = u0.b(cursor, "suggest_text_1");
        if (strB != null) {
            nVar.f4204a = strB;
        }
        String strB2 = u0.b(cursor, "suggest_text_2");
        if (strB2 != null) {
            nVar.f4242n = strB2;
        }
        String suggestPackage = searchableInfo.getSuggestPackage();
        gi.k.l(suggestPackage, "searchableInfo.suggestPackage");
        Uri uriC = u0.c(cursor, suggestPackage);
        if (uriC != null) {
            nVar.f4210g = uriC;
        }
        String strB3 = u0.b(cursor, "suggest_group");
        if (strB3 != null) {
            nVar.f4209f = strB3;
        }
        return nVar;
    }
}
