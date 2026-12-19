package androidx.appcompat.widget;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public final class z2 extends f1.b {
    public static final Parcelable.Creator<z2> CREATOR = new y2(0);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f1387i;

    public z2(Parcelable parcelable) {
        super(parcelable);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("SearchView.SavedState{");
        sb2.append(Integer.toHexString(System.identityHashCode(this)));
        sb2.append(" isIconified=");
        return com.honeyspace.ui.common.parser.a.n(sb2, this.f1387i, "}");
    }

    @Override // f1.b, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeParcelable(this.f10140e, i6);
        parcel.writeValue(Boolean.valueOf(this.f1387i));
    }

    public z2(Parcel parcel, ClassLoader classLoader) {
        super(parcel, classLoader);
        this.f1387i = ((Boolean) parcel.readValue(null)).booleanValue();
    }
}
