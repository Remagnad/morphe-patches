package androidx.picker.widget;

import android.os.Parcel;
import android.os.Parcelable;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class y1 extends View.BaseSavedState {
    public static final Parcelable.Creator<y1> CREATOR = new android.support.v4.media.m(19);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f2807e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f2808h;

    public y1(Parcelable parcelable, int i6, int i10) {
        super(parcelable);
        this.f2807e = i6;
        this.f2808h = i10;
    }

    @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        super.writeToParcel(parcel, i6);
        parcel.writeInt(this.f2807e);
        parcel.writeInt(this.f2808h);
    }

    public y1(Parcel parcel) {
        super(parcel);
        this.f2807e = parcel.readInt();
        this.f2808h = parcel.readInt();
    }
}
