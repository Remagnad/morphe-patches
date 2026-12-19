package a4;

import android.os.Parcel;
import android.os.Parcelable;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class h extends View.BaseSavedState {
    public static final Parcelable.Creator<h> CREATOR = new p3.l(2);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f70e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f71h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f72i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f73j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public String f74k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f75l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f76m;

    public h(Parcelable parcelable) {
        super(parcelable);
    }

    @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        super.writeToParcel(parcel, i6);
        parcel.writeString(this.f70e);
        parcel.writeFloat(this.f72i);
        parcel.writeInt(this.f73j ? 1 : 0);
        parcel.writeString(this.f74k);
        parcel.writeInt(this.f75l);
        parcel.writeInt(this.f76m);
    }

    public h(Parcel parcel) {
        super(parcel);
        this.f70e = parcel.readString();
        this.f72i = parcel.readFloat();
        this.f73j = parcel.readInt() == 1;
        this.f74k = parcel.readString();
        this.f75l = parcel.readInt();
        this.f76m = parcel.readInt();
    }
}
