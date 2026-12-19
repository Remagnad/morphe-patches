package u0;

import android.os.Binder;
import android.os.Bundle;
import android.os.IBinder;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public abstract class f extends Binder implements g {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ int f23484e = 0;

    public f() {
        attachInterface(this, "androidx.core.os.IResultReceiver");
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this;
    }

    @Override // android.os.Binder
    public final boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
        if (i6 >= 1 && i6 <= 16777215) {
            parcel.enforceInterface("androidx.core.os.IResultReceiver");
        }
        if (i6 == 1598968902) {
            parcel2.writeString("androidx.core.os.IResultReceiver");
            return true;
        }
        if (i6 != 1) {
            return super.onTransact(i6, parcel, parcel2, i10);
        }
        int i11 = parcel.readInt();
        Object objCreateFromParcel = parcel.readInt() != 0 ? Bundle.CREATOR.createFromParcel(parcel) : null;
        a.c cVar = ((a.a) this).f11h;
        cVar.getClass();
        cVar.a(i11, (Bundle) objCreateFromParcel);
        return true;
    }
}
