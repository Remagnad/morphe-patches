package s2;

import android.os.Parcel;
import android.os.Parcelable;
import android.view.AbsSavedState;

/* JADX INFO: loaded from: classes.dex */
public final class c extends h {
    public static final Parcelable.Creator<c> CREATOR = new android.support.v4.media.m(20);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f21859e;

    public c(Parcel parcel) {
        super(parcel);
        this.f21859e = parcel.readString();
    }

    @Override // android.view.AbsSavedState, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        super.writeToParcel(parcel, i6);
        parcel.writeString(this.f21859e);
    }

    public c(AbsSavedState absSavedState) {
        super(absSavedState);
    }
}
