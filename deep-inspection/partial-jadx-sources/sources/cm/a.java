package cm;

import android.os.IBinder;
import android.os.Parcel;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IBinder f4689e;

    public a(IBinder iBinder) {
        this.f4689e = iBinder;
    }

    public final int Y(int i6, String str, String str2, String str3) {
        Parcel parcelObtain = Parcel.obtain();
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("com.sec.android.diagmonagent.sa.IDMAInterface");
            parcelObtain.writeInt(i6);
            parcelObtain.writeString(str);
            parcelObtain.writeString(str2);
            parcelObtain.writeString(str3);
            this.f4689e.transact(2, parcelObtain, parcelObtain2, 0);
            parcelObtain2.readException();
            return parcelObtain2.readInt();
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }

    public final int Z(int i6, String str, String str2, long j10, String str3) {
        Parcel parcelObtain = Parcel.obtain();
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("com.sec.android.diagmonagent.sa.IDMAInterface");
            parcelObtain.writeInt(i6);
            parcelObtain.writeString(str);
            parcelObtain.writeString(str2);
            parcelObtain.writeLong(j10);
            parcelObtain.writeString(str3);
            this.f4689e.transact(3, parcelObtain, parcelObtain2, 0);
            parcelObtain2.readException();
            return parcelObtain2.readInt();
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f4689e;
    }
}
