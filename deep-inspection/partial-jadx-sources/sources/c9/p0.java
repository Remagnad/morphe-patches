package c9;

import android.app.SearchableInfo;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.Formatter;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class p0 extends u0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final p0 f4246e = new p0();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final p0 f4247h = new p0();

    public static l d(Cursor cursor, SearchableInfo searchableInfo) {
        int i6;
        String string;
        Intent intent;
        gi.k.m(searchableInfo, "searchableInfo");
        l lVar = new l();
        p0 p0Var = f4247h;
        String strB = u0.b(cursor, "suggest_text_1");
        if (strB != null) {
            lVar.f4204a = strB;
        }
        String suggestPackage = searchableInfo.getSuggestPackage();
        gi.k.l(suggestPackage, "searchableInfo.suggestPackage");
        Uri uriC = u0.c(cursor, suggestPackage);
        if (uriC != null) {
            lVar.f4210g = uriC;
        }
        String strB2 = u0.b(cursor, "suggest_group");
        if (strB2 != null) {
            lVar.f4209f = strB2;
        }
        String strB3 = u0.b(cursor, "suggest_target_type");
        int i10 = lVar.f4237n;
        if (strB3 != null) {
            int i11 = lVar.f4236m;
            if (!gi.k.d(strB3, String.valueOf(i11))) {
                i11 = i10;
            }
            lVar.f4238o = i11;
            y yVar = new y();
            yVar.f4283a = "android.permission.READ_MEDIA_IMAGES";
            y yVar2 = new y();
            yVar2.f4283a = "android.permission.READ_MEDIA_VIDEO";
            lVar.f4214k = uh.a.P(yVar, yVar2);
        }
        if (lVar.f4238o == i10) {
            String strB4 = u0.b(cursor, "suggest_text_2");
            if (strB4 != null) {
                try {
                    i6 = Integer.parseInt(strB4);
                } catch (NumberFormatException e3) {
                    LogTagBuildersKt.info(p0Var, "applyFormatter : " + e3.getMessage());
                    i6 = 0;
                }
                if (i6 < 0) {
                    string = "-:--:--";
                } else {
                    int i12 = i6 / 1000;
                    int i13 = i12 % 60;
                    int i14 = (i12 / 60) % 60;
                    int i15 = i12 / 3600;
                    StringBuilder sb2 = new StringBuilder();
                    sb2.setLength(0);
                    Formatter formatter = new Formatter(sb2, Locale.getDefault());
                    if (i15 != 0) {
                        string = formatter.format("%02d:%02d:%02d", Integer.valueOf(i15), Integer.valueOf(i14), Integer.valueOf(i13)).toString();
                        gi.k.l(string, "formatter.format(\"%02d:%…              .toString()");
                    } else if (i14 < 10) {
                        string = formatter.format("%01d:%02d", Integer.valueOf(i14), Integer.valueOf(i13)).toString();
                        gi.k.l(string, "formatter.format(\"%01d:%…utes, seconds).toString()");
                    } else if (i14 >= 10) {
                        string = formatter.format("%02d:%02d", Integer.valueOf(i14), Integer.valueOf(i13)).toString();
                        gi.k.l(string, "formatter.format(\"%02d:%…utes, seconds).toString()");
                    } else {
                        string = "";
                    }
                    formatter.close();
                }
                lVar.f4239p = string;
            }
            Uri uri = lVar.f4210g;
            if (uri != null) {
                intent = new Intent("android.intent.action.VIEW");
                intent.setFlags(268468224);
                intent.setDataAndType(uri, "video/*");
            } else {
                intent = null;
            }
            lVar.f4212i = intent;
        }
        return lVar;
    }

    public i0 e(Cursor cursor, SearchableInfo searchableInfo) {
        gi.k.m(searchableInfo, "searchableInfo");
        g gVar = new g();
        String strB = u0.b(cursor, "suggest_text_1");
        if (strB != null) {
            gVar.f4204a = strB;
        }
        String strB2 = u0.b(cursor, "suggest_text_3");
        if (strB2 != null) {
            gVar.f4188m = strB2;
        }
        String strB3 = u0.b(cursor, "suggest_text_4");
        if (strB3 != null) {
            gVar.f4189n = strB3;
        }
        String strB4 = u0.b(cursor, "suggest_text_5");
        if (strB4 != null) {
            gVar.f4190o = strB4;
        }
        String strB5 = u0.b(cursor, "suggest_group");
        if (strB5 != null) {
            gVar.f4209f = strB5;
        }
        String strB6 = u0.b(cursor, "suggest_target_type");
        if (strB6 != null) {
            gVar.f4191p = strB6;
        }
        return gVar;
    }
}
