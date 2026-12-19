package com.google.android.material.datepicker;

import android.os.Parcel;
import android.os.Parcelable;
import android.text.format.DateUtils;
import java.util.Arrays;
import java.util.Calendar;

/* JADX INFO: loaded from: classes.dex */
public final class l implements Comparable, Parcelable {
    public static final Parcelable.Creator<l> CREATOR = new p3.l(9);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Calendar f5178e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f5179h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f5180i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f5181j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f5182k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final long f5183l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public String f5184m;

    public l(Calendar calendar) {
        calendar.set(5, 1);
        Calendar calendarA = r.a(calendar);
        this.f5178e = calendarA;
        this.f5179h = calendarA.get(2);
        this.f5180i = calendarA.get(1);
        this.f5181j = calendarA.getMaximum(7);
        this.f5182k = calendarA.getActualMaximum(5);
        this.f5183l = calendarA.getTimeInMillis();
    }

    public static l a(int i6, int i10) {
        Calendar calendarC = r.c(null);
        calendarC.set(1, i6);
        calendarC.set(2, i10);
        return new l(calendarC);
    }

    public static l b(long j10) {
        Calendar calendarC = r.c(null);
        calendarC.setTimeInMillis(j10);
        return new l(calendarC);
    }

    public final String c() {
        if (this.f5184m == null) {
            this.f5184m = DateUtils.formatDateTime(null, this.f5178e.getTimeInMillis(), 8228);
        }
        return this.f5184m;
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        return this.f5178e.compareTo(((l) obj).f5178e);
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof l)) {
            return false;
        }
        l lVar = (l) obj;
        return this.f5179h == lVar.f5179h && this.f5180i == lVar.f5180i;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Integer.valueOf(this.f5179h), Integer.valueOf(this.f5180i)});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeInt(this.f5180i);
        parcel.writeInt(this.f5179h);
    }
}
