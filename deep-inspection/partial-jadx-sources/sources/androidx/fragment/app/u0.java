package androidx.fragment.app;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public final class u0 implements Parcelable {
    public static final Parcelable.Creator<u0> CREATOR = new android.support.v4.media.m(14);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f2206e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f2207h;

    public u0(String str, int i6) {
        this.f2206e = str;
        this.f2207h = i6;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeString(this.f2206e);
        parcel.writeInt(this.f2207h);
    }

    public u0(Parcel parcel) {
        this.f2206e = parcel.readString();
        this.f2207h = parcel.readInt();
    }
}
