package r6;

import android.os.Parcel;
import android.os.Parcelable;
import androidx.appcompat.widget.y2;

/* JADX INFO: loaded from: classes.dex */
public final class b extends f1.b {
    public static final Parcelable.Creator<b> CREATOR = new y2(12);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f21242i;

    public b(Parcelable parcelable) {
        super(parcelable);
    }

    @Override // f1.b, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeParcelable(this.f10140e, i6);
        parcel.writeInt(this.f21242i ? 1 : 0);
    }

    public b(Parcel parcel, ClassLoader classLoader) {
        super(parcel, classLoader);
        this.f21242i = parcel.readInt() == 1;
    }
}
