package androidx.recyclerview.widget;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class c3 implements Parcelable {
    public static final Parcelable.Creator<c3> CREATOR = new android.support.v4.media.m(28);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f3158e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f3159h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int[] f3160i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f3161j;

    public c3(Parcel parcel) {
        this.f3158e = parcel.readInt();
        this.f3159h = parcel.readInt();
        this.f3161j = parcel.readInt() == 1;
        int i6 = parcel.readInt();
        if (i6 > 0) {
            int[] iArr = new int[i6];
            this.f3160i = iArr;
            parcel.readIntArray(iArr);
        }
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final String toString() {
        return "FullSpanItem{mPosition=" + this.f3158e + ", mGapDir=" + this.f3159h + ", mHasUnwantedGapAfter=" + this.f3161j + ", mGapPerSpan=" + Arrays.toString(this.f3160i) + '}';
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeInt(this.f3158e);
        parcel.writeInt(this.f3159h);
        parcel.writeInt(this.f3161j ? 1 : 0);
        int[] iArr = this.f3160i;
        if (iArr == null || iArr.length <= 0) {
            parcel.writeInt(0);
        } else {
            parcel.writeInt(iArr.length);
            parcel.writeIntArray(this.f3160i);
        }
    }
}
