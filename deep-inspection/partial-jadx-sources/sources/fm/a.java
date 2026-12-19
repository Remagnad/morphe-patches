package fm;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements Parcelable {
    public static final Parcelable.Creator<a> CREATOR = new p3.l(16);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f11242e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f11243h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f11244i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f11245j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final float f11246k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final List f11247l;

    public a(String str, String str2, String str3, String str4, float f10, List list) {
        this.f11242e = str;
        this.f11243h = str2;
        this.f11244i = str3;
        this.f11245j = str4;
        this.f11247l = list;
        this.f11246k = f10;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeString(this.f11242e);
        parcel.writeString(this.f11243h);
        parcel.writeString(this.f11244i);
        parcel.writeString(this.f11245j);
        parcel.writeFloat(this.f11246k);
        parcel.writeTypedList(this.f11247l);
    }

    public a(Parcel parcel) {
        this.f11242e = parcel.readString();
        this.f11243h = parcel.readString();
        this.f11244i = parcel.readString();
        this.f11245j = parcel.readString();
        this.f11246k = parcel.readFloat();
        this.f11247l = parcel.createTypedArrayList(j.CREATOR);
    }
}
