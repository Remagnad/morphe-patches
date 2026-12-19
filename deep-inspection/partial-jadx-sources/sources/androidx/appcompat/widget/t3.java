package androidx.appcompat.widget;

import android.os.Parcel;
import android.os.Parcelable;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class t3 extends View.BaseSavedState {
    public static final Parcelable.Creator<t3> CREATOR = new android.support.v4.media.m(9);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f1310e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f1311h;

    public t3(Parcelable parcelable) {
        super(parcelable);
    }

    @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        super.writeToParcel(parcel, i6);
        parcel.writeInt(this.f1310e);
        parcel.writeInt(this.f1311h);
    }

    public t3(Parcel parcel) {
        super(parcel);
        this.f1310e = parcel.readInt();
        this.f1311h = parcel.readInt();
    }
}
