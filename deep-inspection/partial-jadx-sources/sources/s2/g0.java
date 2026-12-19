package s2;

import android.os.Parcel;
import android.os.Parcelable;
import android.view.AbsSavedState;

/* JADX INFO: loaded from: classes.dex */
public final class g0 extends h {
    public static final Parcelable.Creator<g0> CREATOR = new android.support.v4.media.m(26);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f21894e;

    public g0(Parcel parcel) {
        super(parcel);
        this.f21894e = parcel.readInt() == 1;
    }

    @Override // android.view.AbsSavedState, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        super.writeToParcel(parcel, i6);
        parcel.writeInt(this.f21894e ? 1 : 0);
    }

    public g0(AbsSavedState absSavedState) {
        super(absSavedState);
    }
}
