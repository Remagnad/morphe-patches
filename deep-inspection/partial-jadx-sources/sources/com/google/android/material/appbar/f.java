package com.google.android.material.appbar;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public final class f extends f1.b {
    public static final Parcelable.Creator<f> CREATOR = new e();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f5012i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f5013j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f5014k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f5015l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f5016m;

    public f(Parcel parcel, ClassLoader classLoader) {
        super(parcel, classLoader);
        this.f5012i = parcel.readByte() != 0;
        this.f5013j = parcel.readByte() != 0;
        this.f5014k = parcel.readInt();
        this.f5015l = parcel.readFloat();
        this.f5016m = parcel.readByte() != 0;
    }

    @Override // f1.b, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeParcelable(this.f10140e, i6);
        parcel.writeByte(this.f5012i ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f5013j ? (byte) 1 : (byte) 0);
        parcel.writeInt(this.f5014k);
        parcel.writeFloat(this.f5015l);
        parcel.writeByte(this.f5016m ? (byte) 1 : (byte) 0);
    }

    public f(Parcelable parcelable) {
        super(parcelable);
    }
}
