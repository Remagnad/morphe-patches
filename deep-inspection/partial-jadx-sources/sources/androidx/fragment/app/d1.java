package androidx.fragment.app;

import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public final class d1 implements Parcelable {
    public static final Parcelable.Creator<d1> CREATOR = new android.support.v4.media.m(16);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f2069e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f2070h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f2071i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f2072j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f2073k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f2074l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final boolean f2075m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final boolean f2076n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final boolean f2077o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final Bundle f2078p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final boolean f2079q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f2080r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public Bundle f2081s;

    public d1(Fragment fragment) {
        this.f2069e = fragment.getClass().getName();
        this.f2070h = fragment.mWho;
        this.f2071i = fragment.mFromLayout;
        this.f2072j = fragment.mFragmentId;
        this.f2073k = fragment.mContainerId;
        this.f2074l = fragment.mTag;
        this.f2075m = fragment.mRetainInstance;
        this.f2076n = fragment.mRemoving;
        this.f2077o = fragment.mDetached;
        this.f2078p = fragment.mArguments;
        this.f2079q = fragment.mHidden;
        this.f2080r = fragment.mMaxState.ordinal();
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder(128);
        sb2.append("FragmentState{");
        sb2.append(this.f2069e);
        sb2.append(" (");
        sb2.append(this.f2070h);
        sb2.append(")}:");
        if (this.f2071i) {
            sb2.append(" fromLayout");
        }
        int i6 = this.f2073k;
        if (i6 != 0) {
            sb2.append(" id=0x");
            sb2.append(Integer.toHexString(i6));
        }
        String str = this.f2074l;
        if (str != null && !str.isEmpty()) {
            sb2.append(" tag=");
            sb2.append(str);
        }
        if (this.f2075m) {
            sb2.append(" retainInstance");
        }
        if (this.f2076n) {
            sb2.append(" removing");
        }
        if (this.f2077o) {
            sb2.append(" detached");
        }
        if (this.f2079q) {
            sb2.append(" hidden");
        }
        return sb2.toString();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeString(this.f2069e);
        parcel.writeString(this.f2070h);
        parcel.writeInt(this.f2071i ? 1 : 0);
        parcel.writeInt(this.f2072j);
        parcel.writeInt(this.f2073k);
        parcel.writeString(this.f2074l);
        parcel.writeInt(this.f2075m ? 1 : 0);
        parcel.writeInt(this.f2076n ? 1 : 0);
        parcel.writeInt(this.f2077o ? 1 : 0);
        parcel.writeBundle(this.f2078p);
        parcel.writeInt(this.f2079q ? 1 : 0);
        parcel.writeBundle(this.f2081s);
        parcel.writeInt(this.f2080r);
    }

    public d1(Parcel parcel) {
        this.f2069e = parcel.readString();
        this.f2070h = parcel.readString();
        this.f2071i = parcel.readInt() != 0;
        this.f2072j = parcel.readInt();
        this.f2073k = parcel.readInt();
        this.f2074l = parcel.readString();
        this.f2075m = parcel.readInt() != 0;
        this.f2076n = parcel.readInt() != 0;
        this.f2077o = parcel.readInt() != 0;
        this.f2078p = parcel.readBundle();
        this.f2079q = parcel.readInt() != 0;
        this.f2081s = parcel.readBundle();
        this.f2080r = parcel.readInt();
    }
}
