package androidx.recyclerview.widget;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class d3 implements Parcelable {
    public static final Parcelable.Creator<d3> CREATOR = new android.support.v4.media.m(29);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f3173e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f3174h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f3175i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int[] f3176j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f3177k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int[] f3178l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public List f3179m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f3180n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f3181o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f3182p;

    public d3() {
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeInt(this.f3173e);
        parcel.writeInt(this.f3174h);
        parcel.writeInt(this.f3175i);
        if (this.f3175i > 0) {
            parcel.writeIntArray(this.f3176j);
        }
        parcel.writeInt(this.f3177k);
        if (this.f3177k > 0) {
            parcel.writeIntArray(this.f3178l);
        }
        parcel.writeInt(this.f3180n ? 1 : 0);
        parcel.writeInt(this.f3181o ? 1 : 0);
        parcel.writeInt(this.f3182p ? 1 : 0);
        parcel.writeList(this.f3179m);
    }

    public d3(Parcel parcel) {
        this.f3173e = parcel.readInt();
        this.f3174h = parcel.readInt();
        int i6 = parcel.readInt();
        this.f3175i = i6;
        if (i6 > 0) {
            int[] iArr = new int[i6];
            this.f3176j = iArr;
            parcel.readIntArray(iArr);
        }
        int i10 = parcel.readInt();
        this.f3177k = i10;
        if (i10 > 0) {
            int[] iArr2 = new int[i10];
            this.f3178l = iArr2;
            parcel.readIntArray(iArr2);
        }
        this.f3180n = parcel.readInt() == 1;
        this.f3181o = parcel.readInt() == 1;
        this.f3182p = parcel.readInt() == 1;
        this.f3179m = parcel.readArrayList(c3.class.getClassLoader());
    }

    public d3(d3 d3Var) {
        this.f3175i = d3Var.f3175i;
        this.f3173e = d3Var.f3173e;
        this.f3174h = d3Var.f3174h;
        this.f3176j = d3Var.f3176j;
        this.f3177k = d3Var.f3177k;
        this.f3178l = d3Var.f3178l;
        this.f3180n = d3Var.f3180n;
        this.f3181o = d3Var.f3181o;
        this.f3182p = d3Var.f3182p;
        this.f3179m = d3Var.f3179m;
    }
}
