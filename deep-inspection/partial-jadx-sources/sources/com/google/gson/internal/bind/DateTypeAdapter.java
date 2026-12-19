package com.google.gson.internal.bind;

import com.google.gson.a0;
import com.google.gson.b0;
import com.google.gson.j;
import com.google.gson.n;
import com.google.gson.reflect.TypeToken;
import java.io.IOException;
import java.text.DateFormat;
import java.text.ParseException;
import java.text.ParsePosition;
import java.util.ArrayList;
import java.util.Date;
import java.util.Iterator;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class DateTypeAdapter extends a0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final b0 f5621b = new b0() { // from class: com.google.gson.internal.bind.DateTypeAdapter.1
        @Override // com.google.gson.b0
        public final a0 a(j jVar, TypeToken typeToken) {
            if (typeToken.getRawType() == Date.class) {
                return new DateTypeAdapter();
            }
            return null;
        }
    };

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f5622a;

    public DateTypeAdapter() {
        ArrayList arrayList = new ArrayList();
        this.f5622a = arrayList;
        Locale locale = Locale.US;
        arrayList.add(DateFormat.getDateTimeInstance(2, 2, locale));
        if (!Locale.getDefault().equals(locale)) {
            arrayList.add(DateFormat.getDateTimeInstance(2, 2));
        }
        if (com.google.gson.internal.f.f5720a >= 9) {
            arrayList.add(k9.a.T(2, 2));
        }
    }

    @Override // com.google.gson.a0
    public final Object b(c8.a aVar) throws IOException {
        Date dateB;
        if (aVar.r0() == 9) {
            aVar.n0();
            return null;
        }
        String strP0 = aVar.p0();
        synchronized (this.f5622a) {
            Iterator it = this.f5622a.iterator();
            while (it.hasNext()) {
                try {
                    dateB = ((DateFormat) it.next()).parse(strP0);
                } catch (ParseException unused) {
                }
            }
            try {
                dateB = a8.a.b(strP0, new ParsePosition(0));
            } catch (ParseException e3) {
                StringBuilder sbT = android.support.v4.media.e.t("Failed parsing '", strP0, "' as Date; at path ");
                sbT.append(aVar.d0(true));
                throw new n(sbT.toString(), e3);
            }
        }
        return dateB;
    }

    @Override // com.google.gson.a0
    public final void c(c8.b bVar, Object obj) throws IOException {
        String str;
        Date date = (Date) obj;
        if (date == null) {
            bVar.e0();
            return;
        }
        DateFormat dateFormat = (DateFormat) this.f5622a.get(0);
        synchronized (this.f5622a) {
            str = dateFormat.format(date);
        }
        bVar.l0(str);
    }
}
