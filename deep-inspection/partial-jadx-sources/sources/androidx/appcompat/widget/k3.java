package androidx.appcompat.widget;

import android.os.Parcel;
import android.os.Parcelable;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class k3 extends View.BaseSavedState {
    public static final Parcelable.Creator<k3> CREATOR = new android.support.v4.media.m(8);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f1126e;

    public k3(Parcelable parcelable) {
        super(parcelable);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("SeslCheckedTextView.SavedState{");
        sb2.append(Integer.toHexString(System.identityHashCode(this)));
        sb2.append(" checked=");
        return com.honeyspace.ui.common.parser.a.n(sb2, this.f1126e, "}");
    }

    @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        super.writeToParcel(parcel, i6);
        parcel.writeValue(Boolean.valueOf(this.f1126e));
    }

    public k3(Parcel parcel) {
        super(parcel);
        this.f1126e = ((Boolean) parcel.readValue(null)).booleanValue();
    }
}
