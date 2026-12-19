package r5;

import android.os.Parcel;
import android.os.Parcelable;
import p3.l;

/* JADX INFO: loaded from: classes.dex */
public final class i implements Parcelable {
    public static final Parcelable.Creator<i> CREATOR = new l(4);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21235e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f21236h;

    public i() {
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final String toString() {
        return "SavedState{mAnchorPosition=" + this.f21235e + ", mAnchorOffset=" + this.f21236h + '}';
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeInt(this.f21235e);
        parcel.writeInt(this.f21236h);
    }

    public i(Parcel parcel) {
        this.f21235e = parcel.readInt();
        this.f21236h = parcel.readInt();
    }

    public i(i iVar) {
        this.f21235e = iVar.f21235e;
        this.f21236h = iVar.f21236h;
    }
}
