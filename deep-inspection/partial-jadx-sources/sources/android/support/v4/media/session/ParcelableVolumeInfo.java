package android.support.v4.media.session;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class ParcelableVolumeInfo implements Parcelable {
    public static final Parcelable.Creator<ParcelableVolumeInfo> CREATOR = new d(3);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f601e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f602h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f603i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f604j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f605k;

    public ParcelableVolumeInfo(Parcel parcel) {
        this.f601e = parcel.readInt();
        this.f603i = parcel.readInt();
        this.f604j = parcel.readInt();
        this.f605k = parcel.readInt();
        this.f602h = parcel.readInt();
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeInt(this.f601e);
        parcel.writeInt(this.f603i);
        parcel.writeInt(this.f604j);
        parcel.writeInt(this.f605k);
        parcel.writeInt(this.f602h);
    }
}
