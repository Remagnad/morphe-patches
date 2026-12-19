package j6;

import android.os.Parcel;
import android.os.Parcelable;
import android.view.AbsSavedState;
import androidx.appcompat.widget.y2;
import com.google.android.material.bottomsheet.BottomSheetBehavior;

/* JADX INFO: loaded from: classes.dex */
public final class c extends f1.b {
    public static final Parcelable.Creator<c> CREATOR = new y2(10);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f14859i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f14860j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f14861k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f14862l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final boolean f14863m;

    public c(Parcel parcel, ClassLoader classLoader) {
        super(parcel, classLoader);
        this.f14859i = parcel.readInt();
        this.f14860j = parcel.readInt();
        this.f14861k = parcel.readInt() == 1;
        this.f14862l = parcel.readInt() == 1;
        this.f14863m = parcel.readInt() == 1;
    }

    @Override // f1.b, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeParcelable(this.f10140e, i6);
        parcel.writeInt(this.f14859i);
        parcel.writeInt(this.f14860j);
        parcel.writeInt(this.f14861k ? 1 : 0);
        parcel.writeInt(this.f14862l ? 1 : 0);
        parcel.writeInt(this.f14863m ? 1 : 0);
    }

    public c(AbsSavedState absSavedState, BottomSheetBehavior bottomSheetBehavior) {
        super(absSavedState);
        this.f14859i = bottomSheetBehavior.J;
        this.f14860j = bottomSheetBehavior.f5034d;
        this.f14861k = bottomSheetBehavior.f5031b;
        this.f14862l = bottomSheetBehavior.G;
        this.f14863m = bottomSheetBehavior.H;
    }
}
