package k0;

import android.os.Parcel;
import android.os.Parcelable;
import android.util.SparseArray;
import androidx.appcompat.widget.y2;

/* JADX INFO: loaded from: classes.dex */
public final class h extends f1.b {
    public static final Parcelable.Creator<h> CREATOR = new y2(3);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public SparseArray f16017i;

    public h(Parcel parcel, ClassLoader classLoader) {
        super(parcel, classLoader);
        int i6 = parcel.readInt();
        int[] iArr = new int[i6];
        parcel.readIntArray(iArr);
        Parcelable[] parcelableArray = parcel.readParcelableArray(classLoader);
        this.f16017i = new SparseArray(i6);
        for (int i10 = 0; i10 < i6; i10++) {
            this.f16017i.append(iArr[i10], parcelableArray[i10]);
        }
    }

    @Override // f1.b, android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        parcel.writeParcelable(this.f10140e, i6);
        SparseArray sparseArray = this.f16017i;
        int size = sparseArray != null ? sparseArray.size() : 0;
        parcel.writeInt(size);
        int[] iArr = new int[size];
        Parcelable[] parcelableArr = new Parcelable[size];
        for (int i10 = 0; i10 < size; i10++) {
            iArr[i10] = this.f16017i.keyAt(i10);
            parcelableArr[i10] = (Parcelable) this.f16017i.valueAt(i10);
        }
        parcel.writeIntArray(iArr);
        parcel.writeParcelableArray(parcelableArr, i6);
    }

    public h(Parcelable parcelable) {
        super(parcelable);
    }
}
