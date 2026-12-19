package androidx.recyclerview.widget;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public final class s0 implements Parcelable {
    public static final Parcelable.Creator<s0> CREATOR = new android.support.v4.media.m(27);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f3434e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f3435h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f3436i;

    public s0() {
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeInt(this.f3434e);
        parcel.writeInt(this.f3435h);
        parcel.writeInt(this.f3436i ? 1 : 0);
    }

    public s0(Parcel parcel) {
        this.f3434e = parcel.readInt();
        this.f3435h = parcel.readInt();
        this.f3436i = parcel.readInt() == 1;
    }

    public s0(s0 s0Var) {
        this.f3434e = s0Var.f3434e;
        this.f3435h = s0Var.f3435h;
        this.f3436i = s0Var.f3436i;
    }
}
