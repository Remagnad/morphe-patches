package s2;

import android.os.Parcel;
import android.os.Parcelable;
import android.view.AbsSavedState;

/* JADX INFO: loaded from: classes.dex */
public final class f0 extends h {
    public static final Parcelable.Creator<f0> CREATOR = new android.support.v4.media.m(25);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21889e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f21890h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f21891i;

    public f0(Parcel parcel) {
        super(parcel);
        this.f21889e = parcel.readInt();
        this.f21890h = parcel.readInt();
        this.f21891i = parcel.readInt();
    }

    @Override // android.view.AbsSavedState, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        super.writeToParcel(parcel, i6);
        parcel.writeInt(this.f21889e);
        parcel.writeInt(this.f21890h);
        parcel.writeInt(this.f21891i);
    }

    public f0(AbsSavedState absSavedState) {
        super(absSavedState);
    }
}
