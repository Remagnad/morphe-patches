package com.google.android.material.datepicker;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.Arrays;
import java.util.GregorianCalendar;

/* JADX INFO: loaded from: classes.dex */
public final class c implements Parcelable {
    public static final Parcelable.Creator<c> CREATOR = new p3.l(7);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final l f5158e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final l f5159h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final b f5160i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final l f5161j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f5162k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f5163l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f5164m;

    public c(l lVar, l lVar2, b bVar, l lVar3, int i6) {
        this.f5158e = lVar;
        this.f5159h = lVar2;
        this.f5161j = lVar3;
        this.f5162k = i6;
        this.f5160i = bVar;
        if (lVar3 != null && lVar.f5178e.compareTo(lVar3.f5178e) > 0) {
            throw new IllegalArgumentException("start Month cannot be after current Month");
        }
        if (lVar3 != null && lVar3.f5178e.compareTo(lVar2.f5178e) > 0) {
            throw new IllegalArgumentException("current Month cannot be after end Month");
        }
        if (i6 < 0 || i6 > r.c(null).getMaximum(7)) {
            throw new IllegalArgumentException("firstDayOfWeek is not valid");
        }
        if (!(lVar.f5178e instanceof GregorianCalendar)) {
            throw new IllegalArgumentException("Only Gregorian calendars are supported.");
        }
        int i10 = lVar2.f5180i;
        int i11 = lVar.f5180i;
        this.f5164m = (lVar2.f5179h - lVar.f5179h) + ((i10 - i11) * 12) + 1;
        this.f5163l = (i10 - i11) + 1;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        return this.f5158e.equals(cVar.f5158e) && this.f5159h.equals(cVar.f5159h) && x0.c.a(this.f5161j, cVar.f5161j) && this.f5162k == cVar.f5162k && this.f5160i.equals(cVar.f5160i);
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f5158e, this.f5159h, this.f5161j, Integer.valueOf(this.f5162k), this.f5160i});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeParcelable(this.f5158e, 0);
        parcel.writeParcelable(this.f5159h, 0);
        parcel.writeParcelable(this.f5161j, 0);
        parcel.writeParcelable(this.f5160i, 0);
        parcel.writeInt(this.f5162k);
    }
}
