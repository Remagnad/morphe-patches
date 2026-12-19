package android.support.v4.media;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public final class RatingCompat implements Parcelable {
    public static final Parcelable.Creator<RatingCompat> CREATOR = new m(3);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f560e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final float f561h;

    public RatingCompat(int i6, float f10) {
        this.f560e = i6;
        this.f561h = f10;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return this.f560e;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("Rating:style=");
        sb2.append(this.f560e);
        sb2.append(" rating=");
        float f10 = this.f561h;
        sb2.append(f10 < 0.0f ? "unrated" : String.valueOf(f10));
        return sb2.toString();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeInt(this.f560e);
        parcel.writeFloat(this.f561h);
    }
}
