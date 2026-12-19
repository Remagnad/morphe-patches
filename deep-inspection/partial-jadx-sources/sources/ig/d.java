package ig;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import com.honeyspace.common.log.LogTagBuildersKt;
import vb.f;

/* JADX INFO: loaded from: classes2.dex */
public abstract class d extends Binder implements IInterface {
    public d() {
        attachInterface(this, "com.samsung.android.app.spage.service.IPageOverlayCallback");
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this;
    }

    @Override // android.os.Binder
    public final boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
        if (i6 == 1) {
            parcel.enforceInterface("com.samsung.android.app.spage.service.IPageOverlayCallback");
            int i11 = parcel.readInt();
            um.c cVar = (um.c) ((f) this).f24421h.get();
            if (cVar != null) {
                cVar.invoke(Integer.valueOf(i11));
            }
            return true;
        }
        if (i6 != 2) {
            if (i6 != 1598968902) {
                return super.onTransact(i6, parcel, parcel2, i10);
            }
            parcel2.writeString("com.samsung.android.app.spage.service.IPageOverlayCallback");
            return true;
        }
        parcel.enforceInterface("com.samsung.android.app.spage.service.IPageOverlayCallback");
        int i12 = parcel.readInt();
        f fVar = (f) this;
        LogTagBuildersKt.info(fVar, "onOverlayStateChanged state = " + i12);
        um.c cVar2 = (um.c) fVar.f24422i.get();
        if (cVar2 != null) {
            cVar2.invoke(Integer.valueOf(i12));
        }
        return true;
    }
}
