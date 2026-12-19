package com.google.gson.internal.sql;

import android.support.v4.media.e;
import com.google.gson.a0;
import com.google.gson.b0;
import com.google.gson.j;
import com.google.gson.n;
import com.google.gson.reflect.TypeToken;
import java.io.IOException;
import java.sql.Date;
import java.text.ParseException;
import java.text.SimpleDateFormat;

/* JADX INFO: loaded from: classes.dex */
final class SqlDateTypeAdapter extends a0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final b0 f5753b = new b0() { // from class: com.google.gson.internal.sql.SqlDateTypeAdapter.1
        @Override // com.google.gson.b0
        public final a0 a(j jVar, TypeToken typeToken) {
            if (typeToken.getRawType() == Date.class) {
                return new SqlDateTypeAdapter(0);
            }
            return null;
        }
    };

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SimpleDateFormat f5754a;

    public /* synthetic */ SqlDateTypeAdapter(int i6) {
        this();
    }

    @Override // com.google.gson.a0
    public final Object b(c8.a aVar) throws IOException {
        java.util.Date date;
        if (aVar.r0() == 9) {
            aVar.n0();
            return null;
        }
        String strP0 = aVar.p0();
        try {
            synchronized (this) {
                date = this.f5754a.parse(strP0);
            }
            return new Date(date.getTime());
        } catch (ParseException e3) {
            StringBuilder sbT = e.t("Failed parsing '", strP0, "' as SQL Date; at path ");
            sbT.append(aVar.d0(true));
            throw new n(sbT.toString(), e3);
        }
    }

    @Override // com.google.gson.a0
    public final void c(c8.b bVar, Object obj) throws IOException {
        String str;
        Date date = (Date) obj;
        if (date == null) {
            bVar.e0();
            return;
        }
        synchronized (this) {
            str = this.f5754a.format((java.util.Date) date);
        }
        bVar.l0(str);
    }

    private SqlDateTypeAdapter() {
        this.f5754a = new SimpleDateFormat("MMM d, yyyy");
    }
}
