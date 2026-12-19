package q;

import android.os.Parcel;
import android.os.Parcelable;
import androidx.appcompat.widget.y2;

/* JADX INFO: loaded from: classes.dex */
public final class g extends j implements Parcelable {
    public static final Parcelable.Creator<g> CREATOR = new y2(2);

    public g(Object obj, k kVar) {
        super(obj, kVar);
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i6) {
        int i10;
        gi.k.m(parcel, "parcel");
        parcel.writeValue(a());
        int i11 = l.f20449a;
        f fVar = f.f20444a;
        k kVar = this.f20447e;
        if (gi.k.d(kVar, fVar)) {
            i10 = 0;
        } else if (gi.k.d(kVar, m.f20450a)) {
            i10 = 1;
        } else {
            if (!gi.k.d(kVar, h.f20445a)) {
                throw new IllegalStateException("Only known types of MutableState's SnapshotMutationPolicy are supported");
            }
            i10 = 2;
        }
        parcel.writeInt(i10);
    }
}
