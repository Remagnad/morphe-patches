package com.google.gson.internal.sql;

import android.support.v4.media.e;
import com.google.gson.a0;
import com.google.gson.b0;
import com.google.gson.j;
import com.google.gson.n;
import com.google.gson.reflect.TypeToken;
import java.io.IOException;
import java.sql.Time;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

/* JADX INFO: loaded from: classes.dex */
final class SqlTimeTypeAdapter extends a0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final b0 f5755b = new b0() { // from class: com.google.gson.internal.sql.SqlTimeTypeAdapter.1
        @Override // com.google.gson.b0
        public final a0 a(j jVar, TypeToken typeToken) {
            if (typeToken.getRawType() == Time.class) {
                return new SqlTimeTypeAdapter(0);
            }
            return null;
        }
    };

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SimpleDateFormat f5756a;

    public /* synthetic */ SqlTimeTypeAdapter(int i6) {
        this();
    }

    @Override // com.google.gson.a0
    public final Object b(c8.a aVar) throws IOException {
        Time time;
        if (aVar.r0() == 9) {
            aVar.n0();
            return null;
        }
        String strP0 = aVar.p0();
        try {
            synchronized (this) {
                try {
                    time = new Time(this.f5756a.parse(strP0).getTime());
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            return time;
        } catch (ParseException e3) {
            StringBuilder sbT = e.t("Failed parsing '", strP0, "' as SQL Time; at path ");
            sbT.append(aVar.d0(true));
            throw new n(sbT.toString(), e3);
        }
    }

    @Override // com.google.gson.a0
    public final void c(c8.b bVar, Object obj) throws IOException {
        String str;
        Time time = (Time) obj;
        if (time == null) {
            bVar.e0();
            return;
        }
        synchronized (this) {
            str = this.f5756a.format((Date) time);
        }
        bVar.l0(str);
    }

    private SqlTimeTypeAdapter() {
        this.f5756a = new SimpleDateFormat("hh:mm:ss a");
    }
}
