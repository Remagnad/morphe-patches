package xk;

import android.os.Parcel;
import android.os.Parcelable;
import p3.l;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements Parcelable {
    public static final Parcelable.Creator<b> CREATOR = new l(15);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f25743e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f25744h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f25745i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f25746j;

    public b(yj.b bVar) {
        this.f25743e = bVar.a();
        this.f25744h = bVar.f();
        this.f25745i = bVar.f26156n;
        this.f25746j = bVar.f26159q;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeString(this.f25743e);
        parcel.writeString(this.f25744h);
        parcel.writeString(this.f25745i);
        parcel.writeByte(this.f25746j ? (byte) 1 : (byte) 0);
    }

    public b(Parcel parcel) {
        this.f25743e = parcel.readString();
        this.f25744h = parcel.readString();
        this.f25745i = parcel.readString();
        this.f25746j = parcel.readByte() != 0;
    }
}
