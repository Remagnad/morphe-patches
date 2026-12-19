package c9;

import android.app.SearchableInfo;
import android.database.Cursor;
import android.net.Uri;

/* JADX INFO: loaded from: classes.dex */
public final class s0 extends u0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final s0 f4259e = new s0();

    public final i0 d(Cursor cursor, SearchableInfo searchableInfo) {
        gi.k.m(searchableInfo, "searchableInfo");
        u uVar = new u();
        String strB = u0.b(cursor, "suggest_text_1");
        if (strB != null) {
            uVar.f4204a = strB;
        }
        String strB2 = u0.b(cursor, "suggest_text_2");
        if (strB2 != null) {
            uVar.f4205b = strB2;
        }
        String suggestPackage = searchableInfo.getSuggestPackage();
        gi.k.l(suggestPackage, "searchableInfo.suggestPackage");
        Uri uriC = u0.c(cursor, suggestPackage);
        if (uriC != null) {
            uVar.f4210g = uriC;
        }
        String strB3 = u0.b(cursor, "suggest_group");
        if (strB3 != null) {
            uVar.f4209f = strB3;
        }
        String strB4 = u0.b(cursor, "suggest_text_3");
        if (strB4 != null) {
            uVar.f4262n = strB4;
        }
        String strB5 = u0.b(cursor, "suggest_text_4");
        if (strB5 != null) {
            uVar.f4263o = strB5;
        }
        String suggestPackage2 = searchableInfo.getSuggestPackage();
        gi.k.l(suggestPackage2, "searchableInfo.suggestPackage");
        Uri uriA = u0.a(u0.b(cursor, "suggest_icon_2"), suggestPackage2);
        if (uriA != null) {
            uVar.f4264p = uriA;
        }
        u0.b(cursor, "suggest_extra_flags");
        return uVar;
    }
}
