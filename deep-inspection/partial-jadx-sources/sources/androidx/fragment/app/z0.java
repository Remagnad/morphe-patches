package androidx.fragment.app;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class z0 implements Parcelable {
    public static final Parcelable.Creator<z0> CREATOR = new android.support.v4.media.m(15);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ArrayList f2274e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ArrayList f2275h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public b[] f2276i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f2277j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public String f2278k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList f2279l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ArrayList f2280m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ArrayList f2281n;

    public z0() {
        this.f2278k = null;
        this.f2279l = new ArrayList();
        this.f2280m = new ArrayList();
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeStringList(this.f2274e);
        parcel.writeStringList(this.f2275h);
        parcel.writeTypedArray(this.f2276i, i6);
        parcel.writeInt(this.f2277j);
        parcel.writeString(this.f2278k);
        parcel.writeStringList(this.f2279l);
        parcel.writeTypedList(this.f2280m);
        parcel.writeTypedList(this.f2281n);
    }

    public z0(Parcel parcel) {
        this.f2278k = null;
        this.f2279l = new ArrayList();
        this.f2280m = new ArrayList();
        this.f2274e = parcel.createStringArrayList();
        this.f2275h = parcel.createStringArrayList();
        this.f2276i = (b[]) parcel.createTypedArray(b.CREATOR);
        this.f2277j = parcel.readInt();
        this.f2278k = parcel.readString();
        this.f2279l = parcel.createStringArrayList();
        this.f2280m = parcel.createTypedArrayList(c.CREATOR);
        this.f2281n = parcel.createTypedArrayList(u0.CREATOR);
    }
}
