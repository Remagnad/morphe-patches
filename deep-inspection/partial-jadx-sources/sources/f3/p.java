package f3;

import android.os.IBinder;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public final class p implements q {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IBinder f10261e;

    public p(IBinder iBinder) {
        this.f10261e = iBinder;
    }

    @Override // f3.q
    public final int E(o oVar, String str) {
        Parcel parcelObtain = Parcel.obtain();
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("androidx.room.IMultiInstanceInvalidationService");
            parcelObtain.writeStrongInterface(oVar);
            parcelObtain.writeString(str);
            this.f10261e.transact(1, parcelObtain, parcelObtain2, 0);
            parcelObtain2.readException();
            return parcelObtain2.readInt();
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }

    @Override // f3.q
    public final void R(String[] strArr, int i6) {
        Parcel parcelObtain = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("androidx.room.IMultiInstanceInvalidationService");
            parcelObtain.writeInt(i6);
            parcelObtain.writeStringArray(strArr);
            this.f10261e.transact(3, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f10261e;
    }

    @Override // f3.q
    public final void c(o oVar, int i6) {
        Parcel parcelObtain = Parcel.obtain();
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("androidx.room.IMultiInstanceInvalidationService");
            parcelObtain.writeStrongInterface(oVar);
            parcelObtain.writeInt(i6);
            this.f10261e.transact(2, parcelObtain, parcelObtain2, 0);
            parcelObtain2.readException();
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }
}
