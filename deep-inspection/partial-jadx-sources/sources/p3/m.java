package p3;

import android.os.Parcel;
import android.os.Parcelable;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class m extends View.BaseSavedState {
    public static final Parcelable.Creator<m> CREATOR = new l(0);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f19631e;

    public m(Parcelable parcelable, boolean z2) {
        super(parcelable);
        this.f19631e = z2;
    }

    @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        super.writeToParcel(parcel, i6);
        parcel.writeByte(this.f19631e ? (byte) 1 : (byte) 0);
    }

    public m(Parcel parcel) {
        super(parcel);
        this.f19631e = parcel.readByte() != 0;
    }
}
