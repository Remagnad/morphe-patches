package c9;

import android.app.SearchableInfo;
import android.database.Cursor;
import android.net.Uri;

/* JADX INFO: loaded from: classes.dex */
public final class t0 extends u0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final t0 f4260e = new t0();

    public final i0 d(Cursor cursor, SearchableInfo searchableInfo) {
        gi.k.m(searchableInfo, "searchableInfo");
        e0 e0Var = new e0();
        String strB = u0.b(cursor, "suggest_text_1");
        if (strB != null) {
            e0Var.f4204a = strB;
        }
        String suggestPackage = searchableInfo.getSuggestPackage();
        gi.k.l(suggestPackage, "searchableInfo.suggestPackage");
        Uri uriC = u0.c(cursor, suggestPackage);
        if (uriC != null) {
            e0Var.f4210g = uriC;
        }
        String strB2 = u0.b(cursor, "suggest_group");
        if (strB2 != null) {
            e0Var.f4209f = strB2;
        }
        String strB3 = u0.b(cursor, "suggest_text_2");
        if (strB3 != null) {
            e0Var.f4185m = strB3;
        }
        String strB4 = u0.b(cursor, "suggest_text_3");
        if (strB4 != null) {
            e0Var.f4186n = strB4;
        }
        return e0Var;
    }
}
