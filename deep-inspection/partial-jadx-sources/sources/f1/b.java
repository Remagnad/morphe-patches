package f1;

import android.os.Parcel;
import android.os.Parcelable;
import androidx.appcompat.widget.y2;

/* JADX INFO: loaded from: classes.dex */
public abstract class b implements Parcelable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Parcelable f10140e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final a f10139h = new a();
    public static final Parcelable.Creator<b> CREATOR = new y2(4);

    public b() {
        this.f10140e = null;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i6) {
        parcel.writeParcelable(this.f10140e, i6);
    }

    public b(Parcelable parcelable) {
        if (parcelable != null) {
            this.f10140e = parcelable == f10139h ? null : parcelable;
            return;
        }
        throw new IllegalArgumentException("superState must not be null");
    }

    public b(Parcel parcel, ClassLoader classLoader) {
        Parcelable parcelable = parcel.readParcelable(classLoader);
        this.f10140e = parcelable == null ? f10139h : parcelable;
    }
}
