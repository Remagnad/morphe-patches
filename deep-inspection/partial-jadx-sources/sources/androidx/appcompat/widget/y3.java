package androidx.appcompat.widget;

import android.os.Parcel;
import android.os.Parcelable;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class y3 extends View.BaseSavedState {
    public static final Parcelable.Creator<y3> CREATOR = new android.support.v4.media.m(10);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f1381e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f1382h;

    public y3(Parcelable parcelable) {
        super(parcelable);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("SeslSwitchBar.SavedState{");
        sb2.append(Integer.toHexString(System.identityHashCode(this)));
        sb2.append(" checked=");
        sb2.append(this.f1381e);
        sb2.append(" visible=");
        return com.honeyspace.ui.common.parser.a.n(sb2, this.f1382h, "}");
    }

    @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        super.writeToParcel(parcel, i6);
        parcel.writeValue(Boolean.valueOf(this.f1381e));
        parcel.writeValue(Boolean.valueOf(this.f1382h));
    }

    public y3(Parcel parcel) {
        super(parcel);
        this.f1381e = ((Boolean) parcel.readValue(null)).booleanValue();
        this.f1382h = ((Boolean) parcel.readValue(null)).booleanValue();
    }
}
