package w3;

import android.os.Parcel;
import android.os.Parcelable;
import android.view.View;
import androidx.appcompat.widget.y2;

/* JADX INFO: loaded from: classes.dex */
public final class p extends View.BaseSavedState {
    public static final Parcelable.Creator<p> CREATOR = new y2(9);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f24660e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f24661h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Parcelable f24662i;

    public p(Parcel parcel, ClassLoader classLoader) {
        super(parcel, classLoader);
        this.f24660e = parcel.readInt();
        this.f24661h = parcel.readInt();
        this.f24662i = parcel.readParcelable(classLoader);
    }

    @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        super.writeToParcel(parcel, i6);
        parcel.writeInt(this.f24660e);
        parcel.writeInt(this.f24661h);
        parcel.writeParcelable(this.f24662i, i6);
    }

    public p(Parcelable parcelable) {
        super(parcelable);
    }
}
