package com.google.gson.internal.bind;

import com.google.gson.a0;
import com.google.gson.n;
import java.io.IOException;
import java.text.DateFormat;
import java.text.ParseException;
import java.text.ParsePosition;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.Iterator;
import java.util.Locale;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public final class DefaultDateTypeAdapter<T extends Date> extends a0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f5623a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList f5624b;

    public DefaultDateTypeAdapter(b bVar, int i6, int i10) {
        ArrayList arrayList = new ArrayList();
        this.f5624b = arrayList;
        Objects.requireNonNull(bVar);
        this.f5623a = bVar;
        Locale locale = Locale.US;
        arrayList.add(DateFormat.getDateTimeInstance(i6, i10, locale));
        if (!Locale.getDefault().equals(locale)) {
            arrayList.add(DateFormat.getDateTimeInstance(i6, i10));
        }
        if (com.google.gson.internal.f.f5720a >= 9) {
            arrayList.add(k9.a.T(i6, i10));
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
        synchronized (this.f5624b) {
            Iterator it = this.f5624b.iterator();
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
        return this.f5623a.b(dateB);
    }

    @Override // com.google.gson.a0
    public final void c(c8.b bVar, Object obj) throws IOException {
        String str;
        Date date = (Date) obj;
        if (date == null) {
            bVar.e0();
            return;
        }
        DateFormat dateFormat = (DateFormat) this.f5624b.get(0);
        synchronized (this.f5624b) {
            str = dateFormat.format(date);
        }
        bVar.l0(str);
    }

    public final String toString() {
        DateFormat dateFormat = (DateFormat) this.f5624b.get(0);
        if (dateFormat instanceof SimpleDateFormat) {
            return "DefaultDateTypeAdapter(" + ((SimpleDateFormat) dateFormat).toPattern() + ')';
        }
        return "DefaultDateTypeAdapter(" + dateFormat.getClass().getSimpleName() + ')';
    }
}
