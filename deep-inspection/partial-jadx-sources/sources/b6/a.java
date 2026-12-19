package b6;

import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public final class a implements c, IInterface {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IBinder f3636e;

    public a(IBinder iBinder) {
        this.f3636e = iBinder;
    }

    public final Parcel Y() {
        Parcel parcelObtain = Parcel.obtain();
        parcelObtain.writeInterfaceToken("com.google.android.libraries.launcherclient.ILauncherOverlay");
        return parcelObtain;
    }

    public final void Z(Parcel parcel, int i6) {
        try {
            this.f3636e.transact(i6, parcel, null, 1);
        } finally {
            parcel.recycle();
        }
    }

    public final void a0(int i6) {
        Parcel parcelY = Y();
        parcelY.writeInt(i6);
        Z(parcelY, 16);
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f3636e;
    }
}
