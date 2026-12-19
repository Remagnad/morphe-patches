package l6;

import android.os.Parcel;
import android.os.Parcelable;
import android.view.View;
import p3.l;

/* JADX INFO: loaded from: classes.dex */
public final class b extends View.BaseSavedState {
    public static final Parcelable.Creator<b> CREATOR = new l(6);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f16727e;

    public b(Parcelable parcelable) {
        super(parcelable);
    }

    public final String toString() {
        String str;
        StringBuilder sb2 = new StringBuilder("MaterialCheckBox.SavedState{");
        sb2.append(Integer.toHexString(System.identityHashCode(this)));
        sb2.append(" CheckedState=");
        int i6 = this.f16727e;
        if (i6 != 1) {
            str = i6 != 2 ? "unchecked" : "indeterminate";
        } else {
            str = "checked";
        }
        return com.honeyspace.ui.common.parser.a.m(sb2, str, "}");
    }

    @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        super.writeToParcel(parcel, i6);
        parcel.writeValue(Integer.valueOf(this.f16727e));
    }

    public b(Parcel parcel) {
        super(parcel);
        this.f16727e = ((Integer) parcel.readValue(b.class.getClassLoader())).intValue();
    }
}
