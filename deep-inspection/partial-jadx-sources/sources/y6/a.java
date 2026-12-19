package y6;

import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.appcompat.widget.y2;
import androidx.collection.k;
import f1.b;

/* JADX INFO: loaded from: classes.dex */
public final class a extends b {
    public static final Parcelable.Creator<a> CREATOR = new y2(13);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final k f25969i;

    public a(Parcelable parcelable) {
        super(parcelable);
        this.f25969i = new k();
    }

    public final String toString() {
        return "ExtendableSavedState{" + Integer.toHexString(System.identityHashCode(this)) + " states=" + this.f25969i + "}";
    }

    @Override // f1.b, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeParcelable(this.f10140e, i6);
        k kVar = this.f25969i;
        int size = kVar.size();
        parcel.writeInt(size);
        String[] strArr = new String[size];
        Bundle[] bundleArr = new Bundle[size];
        for (int i10 = 0; i10 < size; i10++) {
            strArr[i10] = (String) kVar.keyAt(i10);
            bundleArr[i10] = (Bundle) kVar.valueAt(i10);
        }
        parcel.writeStringArray(strArr);
        parcel.writeTypedArray(bundleArr, 0);
    }

    public a(Parcel parcel, ClassLoader classLoader) {
        super(parcel, classLoader);
        int i6 = parcel.readInt();
        String[] strArr = new String[i6];
        parcel.readStringArray(strArr);
        Bundle[] bundleArr = new Bundle[i6];
        parcel.readTypedArray(bundleArr, Bundle.CREATOR);
        this.f25969i = new k(i6);
        for (int i10 = 0; i10 < i6; i10++) {
            this.f25969i.put(strArr[i10], bundleArr[i10]);
        }
    }
}
