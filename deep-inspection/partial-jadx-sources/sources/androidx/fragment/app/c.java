package androidx.fragment.app;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class c implements Parcelable {
    public static final Parcelable.Creator<c> CREATOR = new android.support.v4.media.m(13);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f2061e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f2062h;

    public c(Parcel parcel) {
        this.f2061e = parcel.createStringArrayList();
        this.f2062h = parcel.createTypedArrayList(b.CREATOR);
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeStringList(this.f2061e);
        parcel.writeTypedList(this.f2062h);
    }
}
