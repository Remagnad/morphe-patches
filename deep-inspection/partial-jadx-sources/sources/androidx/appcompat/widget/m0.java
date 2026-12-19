package androidx.appcompat.widget;

import android.os.Parcel;
import android.os.Parcelable;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class m0 extends View.BaseSavedState {
    public static final Parcelable.Creator<m0> CREATOR = new android.support.v4.media.m(7);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f1163e;

    public m0(Parcelable parcelable) {
        super(parcelable);
    }

    @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        super.writeToParcel(parcel, i6);
        parcel.writeByte(this.f1163e ? (byte) 1 : (byte) 0);
    }

    public m0(Parcel parcel) {
        super(parcel);
        this.f1163e = parcel.readByte() != 0;
    }
}
