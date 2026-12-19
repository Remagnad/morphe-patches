package k6;

import android.os.Parcel;
import android.os.Parcelable;
import androidx.appcompat.widget.y2;

/* JADX INFO: loaded from: classes.dex */
public final class b extends f1.b {
    public static final Parcelable.Creator<b> CREATOR = new y2(11);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f16138i;

    public b(Parcelable parcelable) {
        super(parcelable);
    }

    @Override // f1.b, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeParcelable(this.f10140e, i6);
        parcel.writeInt(this.f16138i ? 1 : 0);
    }

    public b(Parcel parcel, ClassLoader classLoader) {
        super(parcel, classLoader);
        if (classLoader == null) {
            b.class.getClassLoader();
        }
        this.f16138i = parcel.readInt() == 1;
    }
}
