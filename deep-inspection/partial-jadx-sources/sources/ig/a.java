package ig;

import android.content.res.Configuration;
import android.os.IBinder;
import android.os.Parcel;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IBinder f14537e;

    public a(IBinder iBinder) {
        this.f14537e = iBinder;
    }

    public final void Y(Configuration configuration) {
        Parcel parcelObtain = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("com.samsung.android.app.spage.service.IPageOverlay");
            if (configuration != null) {
                parcelObtain.writeInt(1);
                configuration.writeToParcel(parcelObtain, 0);
            } else {
                parcelObtain.writeInt(0);
            }
            if (!this.f14537e.transact(5, parcelObtain, null, 1)) {
                int i6 = b.f14538e;
            }
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f14537e;
    }
}
