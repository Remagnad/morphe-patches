package androidx.fragment.app;

import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class b implements Parcelable {
    public static final Parcelable.Creator<b> CREATOR = new android.support.v4.media.m(12);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int[] f2038e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f2039h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int[] f2040i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int[] f2041j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f2042k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f2043l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f2044m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f2045n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final CharSequence f2046o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f2047p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final CharSequence f2048q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final ArrayList f2049r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final ArrayList f2050s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final boolean f2051t;

    public b(a aVar) {
        int size = aVar.f2128a.size();
        this.f2038e = new int[size * 6];
        if (!aVar.f2134g) {
            throw new IllegalStateException("Not on back stack");
        }
        this.f2039h = new ArrayList(size);
        this.f2040i = new int[size];
        this.f2041j = new int[size];
        int i6 = 0;
        int i10 = 0;
        while (i6 < size) {
            h1 h1Var = (h1) aVar.f2128a.get(i6);
            int i11 = i10 + 1;
            this.f2038e[i10] = h1Var.f2112a;
            ArrayList arrayList = this.f2039h;
            Fragment fragment = h1Var.f2113b;
            arrayList.add(fragment != null ? fragment.mWho : null);
            int[] iArr = this.f2038e;
            int i12 = i11 + 1;
            iArr[i11] = h1Var.f2114c ? 1 : 0;
            int i13 = i12 + 1;
            iArr[i12] = h1Var.f2115d;
            int i14 = i13 + 1;
            iArr[i13] = h1Var.f2116e;
            int i15 = i14 + 1;
            iArr[i14] = h1Var.f2117f;
            iArr[i15] = h1Var.f2118g;
            this.f2040i[i6] = h1Var.f2119h.ordinal();
            this.f2041j[i6] = h1Var.f2120i.ordinal();
            i6++;
            i10 = i15 + 1;
        }
        this.f2042k = aVar.f2133f;
        this.f2043l = aVar.f2136i;
        this.f2044m = aVar.f2036s;
        this.f2045n = aVar.f2137j;
        this.f2046o = aVar.f2138k;
        this.f2047p = aVar.f2139l;
        this.f2048q = aVar.f2140m;
        this.f2049r = aVar.f2141n;
        this.f2050s = aVar.f2142o;
        this.f2051t = aVar.f2143p;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeIntArray(this.f2038e);
        parcel.writeStringList(this.f2039h);
        parcel.writeIntArray(this.f2040i);
        parcel.writeIntArray(this.f2041j);
        parcel.writeInt(this.f2042k);
        parcel.writeString(this.f2043l);
        parcel.writeInt(this.f2044m);
        parcel.writeInt(this.f2045n);
        TextUtils.writeToParcel(this.f2046o, parcel, 0);
        parcel.writeInt(this.f2047p);
        TextUtils.writeToParcel(this.f2048q, parcel, 0);
        parcel.writeStringList(this.f2049r);
        parcel.writeStringList(this.f2050s);
        parcel.writeInt(this.f2051t ? 1 : 0);
    }

    public b(Parcel parcel) {
        this.f2038e = parcel.createIntArray();
        this.f2039h = parcel.createStringArrayList();
        this.f2040i = parcel.createIntArray();
        this.f2041j = parcel.createIntArray();
        this.f2042k = parcel.readInt();
        this.f2043l = parcel.readString();
        this.f2044m = parcel.readInt();
        this.f2045n = parcel.readInt();
        this.f2046o = (CharSequence) TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel);
        this.f2047p = parcel.readInt();
        this.f2048q = (CharSequence) TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel);
        this.f2049r = parcel.createStringArrayList();
        this.f2050s = parcel.createStringArrayList();
        this.f2051t = parcel.readInt() != 0;
    }
}
