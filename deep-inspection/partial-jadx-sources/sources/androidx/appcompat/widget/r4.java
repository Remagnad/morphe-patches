package androidx.appcompat.widget;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public final class r4 extends f1.b {
    public static final Parcelable.Creator<r4> CREATOR = new y2(1);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f1274i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f1275j;

    public r4(Parcel parcel, ClassLoader classLoader) {
        super(parcel, classLoader);
        this.f1274i = parcel.readInt();
        this.f1275j = parcel.readInt() != 0;
    }

    @Override // f1.b, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeParcelable(this.f10140e, i6);
        parcel.writeInt(this.f1274i);
        parcel.writeInt(this.f1275j ? 1 : 0);
    }

    public r4(Parcelable parcelable) {
        super(parcelable);
    }
}
