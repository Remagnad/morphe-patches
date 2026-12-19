package j3;

import android.os.Parcel;
import android.os.Parcelable;
import androidx.appcompat.widget.y2;

/* JADX INFO: loaded from: classes.dex */
public final class f extends f1.b {
    public static final Parcelable.Creator<f> CREATOR = new y2(7);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f14729i;

    public f(Parcelable parcelable) {
        super(parcelable);
    }

    @Override // f1.b, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeParcelable(this.f10140e, i6);
        parcel.writeInt(this.f14729i ? 1 : 0);
    }

    public f(Parcel parcel) {
        super(parcel, null);
        this.f14729i = parcel.readInt() != 0;
    }
}
