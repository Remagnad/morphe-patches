package androidx.recyclerview.widget;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public final class i2 extends f1.b {
    public static final Parcelable.Creator<i2> CREATOR = new androidx.appcompat.widget.y2(6);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Parcelable f3255i;

    public i2(Parcel parcel, ClassLoader classLoader) {
        super(parcel, classLoader);
        this.f3255i = parcel.readParcelable(classLoader == null ? x1.class.getClassLoader() : classLoader);
    }

    @Override // f1.b, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeParcelable(this.f10140e, i6);
        parcel.writeParcelable(this.f3255i, 0);
    }

    public i2(Parcelable parcelable) {
        super(parcelable);
    }
}
