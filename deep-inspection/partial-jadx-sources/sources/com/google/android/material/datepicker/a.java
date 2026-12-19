package com.google.android.material.datepicker;

import java.util.Calendar;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final long f5151f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final long f5152g;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f5153a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f5154b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Long f5155c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f5156d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final b f5157e;

    static {
        l lVarA = l.a(1900, 0);
        Calendar calendarC = r.c(null);
        calendarC.setTimeInMillis(lVarA.f5183l);
        f5151f = r.a(calendarC).getTimeInMillis();
        l lVarA2 = l.a(2100, 11);
        Calendar calendarC2 = r.c(null);
        calendarC2.setTimeInMillis(lVarA2.f5183l);
        f5152g = r.a(calendarC2).getTimeInMillis();
    }

    public a(c cVar) {
        this.f5153a = f5151f;
        this.f5154b = f5152g;
        this.f5157e = new e(Long.MIN_VALUE);
        this.f5153a = cVar.f5158e.f5183l;
        this.f5154b = cVar.f5159h.f5183l;
        this.f5155c = Long.valueOf(cVar.f5161j.f5183l);
        this.f5156d = cVar.f5162k;
        this.f5157e = cVar.f5160i;
    }
}
