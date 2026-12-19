package androidx.versionedparcelable;

import android.os.Parcel;
import android.os.Parcelable;
import p3.l;
import t3.b;
import t3.c;

/* JADX INFO: loaded from: classes.dex */
public class ParcelImpl implements Parcelable {
    public static final Parcelable.Creator<ParcelImpl> CREATOR = new l(1);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final c f3567e;

    public ParcelImpl(Parcel parcel) {
        this.f3567e = new b(parcel).g();
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        new b(parcel).j(this.f3567e);
    }
}
