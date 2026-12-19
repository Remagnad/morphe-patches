package s2;

import android.os.Parcel;
import android.os.Parcelable;
import android.view.AbsSavedState;

/* JADX INFO: loaded from: classes.dex */
public final class q extends h {
    public static final Parcelable.Creator<q> CREATOR = new android.support.v4.media.m(24);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f21901e;

    public q(Parcel parcel) {
        super(parcel);
        this.f21901e = parcel.readInt();
    }

    @Override // android.view.AbsSavedState, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        super.writeToParcel(parcel, i6);
        parcel.writeInt(this.f21901e);
    }

    public q(AbsSavedState absSavedState, int i6) {
        super(absSavedState);
        this.f21901e = i6;
    }
}
