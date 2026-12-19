package c1;

import android.os.Parcel;
import android.os.Parcelable;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class m extends View.BaseSavedState {
    public static final Parcelable.Creator<m> CREATOR = new android.support.v4.media.m(11);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f3948e;

    public m(Parcelable parcelable) {
        super(parcelable);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("HorizontalScrollView.SavedState{");
        sb2.append(Integer.toHexString(System.identityHashCode(this)));
        sb2.append(" scrollPosition=");
        return com.honeyspace.ui.common.parser.a.l(sb2, this.f3948e, "}");
    }

    @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        super.writeToParcel(parcel, i6);
        parcel.writeInt(this.f3948e);
    }

    public m(Parcel parcel) {
        super(parcel);
        this.f3948e = parcel.readInt();
    }
}
