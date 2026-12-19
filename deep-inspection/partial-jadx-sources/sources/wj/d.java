package wj;

import android.os.Parcel;
import android.os.Parcelable;
import android.view.AbsSavedState;
import p3.l;
import s2.h;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends h {
    public static final Parcelable.Creator<d> CREATOR = new l(13);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25066e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f25067h;

    public d(Parcel parcel) {
        super(parcel);
        this.f25066e = parcel.readInt();
        this.f25067h = parcel.readInt();
    }

    @Override // android.view.AbsSavedState, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        super.writeToParcel(parcel, i6);
        parcel.writeInt(this.f25066e);
        parcel.writeInt(this.f25067h);
    }

    public d(AbsSavedState absSavedState) {
        super(absSavedState);
    }
}
