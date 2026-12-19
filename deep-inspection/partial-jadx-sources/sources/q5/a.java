package q5;

import android.os.Binder;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Message;
import android.os.Parcel;
import android.os.Parcelable;
import b6.d;
import c6.f;

/* JADX INFO: loaded from: classes.dex */
public abstract class a extends Binder implements IInterface {
    public a() {
        attachInterface(this, "com.google.android.libraries.launcherclient.ILauncherOverlayCallback");
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this;
    }

    @Override // android.os.Binder
    public final boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
        if (i6 <= 16777215) {
            parcel.enforceInterface(getInterfaceDescriptor());
        } else if (super.onTransact(i6, parcel, parcel2, i10)) {
            return true;
        }
        d dVar = (d) this;
        if (i6 == 1) {
            float f10 = parcel.readFloat();
            Handler handler = ((f) dVar).f4133e;
            handler.removeMessages(2);
            Message.obtain(handler, 2, Float.valueOf(f10)).sendToTarget();
            return true;
        }
        if (i6 == 2) {
            int i11 = parcel.readInt();
            Bundle bundle = new Bundle();
            bundle.putInt("service_status", i11);
            Message.obtain(((f) dVar).f4133e, 5, 0, 0, bundle).sendToTarget();
            return true;
        }
        if (i6 != 3) {
            return false;
        }
        Parcelable.Creator creator = Bundle.CREATOR;
        int i12 = b.f20623a;
        Message.obtain(((f) dVar).f4133e, 5, 0, 0, (Bundle) (parcel.readInt() == 0 ? null : (Parcelable) creator.createFromParcel(parcel))).sendToTarget();
        return true;
    }
}
