package androidx.picker.widget;

import android.os.Parcel;
import android.os.Parcelable;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class m0 extends View.BaseSavedState {
    public static final Parcelable.Creator<m0> CREATOR = new android.support.v4.media.m(18);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f2668e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f2669h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f2670i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final long f2671j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final long f2672k;

    public m0(Parcelable parcelable, int i6, int i10, int i11, long j10, long j11) {
        super(parcelable);
        this.f2668e = i6;
        this.f2669h = i10;
        this.f2670i = i11;
        this.f2671j = j10;
        this.f2672k = j11;
    }

    @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        super.writeToParcel(parcel, i6);
        parcel.writeInt(this.f2668e);
        parcel.writeInt(this.f2669h);
        parcel.writeInt(this.f2670i);
        parcel.writeLong(this.f2671j);
        parcel.writeLong(this.f2672k);
    }

    public m0(Parcel parcel) {
        super(parcel);
        this.f2668e = parcel.readInt();
        this.f2669h = parcel.readInt();
        this.f2670i = parcel.readInt();
        this.f2671j = parcel.readLong();
        this.f2672k = parcel.readLong();
    }
}
