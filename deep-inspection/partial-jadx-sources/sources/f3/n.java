package f3;

import android.os.IBinder;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public final class n implements o {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IBinder f10256e;

    public n(IBinder iBinder) {
        this.f10256e = iBinder;
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f10256e;
    }

    @Override // f3.o
    public final void i(String[] strArr) {
        Parcel parcelObtain = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("androidx.room.IMultiInstanceInvalidationCallback");
            parcelObtain.writeStringArray(strArr);
            this.f10256e.transact(1, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }
}
