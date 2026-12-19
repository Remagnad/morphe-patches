package com.google.android.material.timepicker;

import android.content.res.Resources;
import android.os.Parcel;
import android.os.Parcelable;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class l implements Parcelable {
    public static final Parcelable.Creator<l> CREATOR = new p3.l(10);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final i f5399e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final i f5400h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f5401i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f5402j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f5403k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f5404l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f5405m;

    public l(int i6, int i10, int i11, int i12) {
        this.f5402j = i6;
        this.f5403k = i10;
        this.f5404l = i11;
        this.f5401i = i12;
        this.f5405m = i6 >= 12 ? 1 : 0;
        this.f5399e = new i(59);
        this.f5400h = new i(i12 == 1 ? 24 : 12);
    }

    public static String a(Resources resources, CharSequence charSequence, String str) {
        return String.format(resources.getConfiguration().locale, str, Integer.valueOf(Integer.parseInt(String.valueOf(charSequence))));
    }

    public final int b() {
        if (this.f5401i == 1) {
            return this.f5402j % 24;
        }
        int i6 = this.f5402j;
        if (i6 % 12 == 0) {
            return 12;
        }
        return this.f5405m == 1 ? i6 - 12 : i6;
    }

    public final void c(int i6) {
        if (this.f5401i == 1) {
            this.f5402j = i6;
        } else {
            this.f5402j = (i6 % 12) + (this.f5405m != 1 ? 0 : 12);
        }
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
        return this.f5402j == lVar.f5402j && this.f5403k == lVar.f5403k && this.f5401i == lVar.f5401i && this.f5404l == lVar.f5404l;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Integer.valueOf(this.f5401i), Integer.valueOf(this.f5402j), Integer.valueOf(this.f5403k), Integer.valueOf(this.f5404l)});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeInt(this.f5402j);
        parcel.writeInt(this.f5403k);
        parcel.writeInt(this.f5404l);
        parcel.writeInt(this.f5401i);
    }
}
