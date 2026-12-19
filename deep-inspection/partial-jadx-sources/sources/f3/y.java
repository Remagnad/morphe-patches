package f3;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;
import android.util.Log;
import androidx.room.MultiInstanceInvalidationService;

/* JADX INFO: loaded from: classes.dex */
public final class y extends Binder implements q {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final /* synthetic */ int f10302h = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ MultiInstanceInvalidationService f10303e;

    public y(MultiInstanceInvalidationService multiInstanceInvalidationService) {
        this.f10303e = multiInstanceInvalidationService;
        attachInterface(this, "androidx.room.IMultiInstanceInvalidationService");
    }

    @Override // f3.q
    public final int E(o oVar, String str) {
        gi.k.m(oVar, "callback");
        int i6 = 0;
        if (str == null) {
            return 0;
        }
        MultiInstanceInvalidationService multiInstanceInvalidationService = this.f10303e;
        synchronized (multiInstanceInvalidationService.f3564i) {
            int i10 = multiInstanceInvalidationService.f3562e + 1;
            multiInstanceInvalidationService.f3562e = i10;
            if (multiInstanceInvalidationService.f3564i.register(oVar, Integer.valueOf(i10))) {
                multiInstanceInvalidationService.f3563h.put(Integer.valueOf(i10), str);
                i6 = i10;
            } else {
                multiInstanceInvalidationService.f3562e--;
            }
        }
        return i6;
    }

    @Override // f3.q
    public final void R(String[] strArr, int i6) {
        gi.k.m(strArr, "tables");
        MultiInstanceInvalidationService multiInstanceInvalidationService = this.f10303e;
        synchronized (multiInstanceInvalidationService.f3564i) {
            String str = (String) multiInstanceInvalidationService.f3563h.get(Integer.valueOf(i6));
            if (str == null) {
                Log.w("ROOM", "Remote invalidation client ID not registered");
                return;
            }
            int iBeginBroadcast = multiInstanceInvalidationService.f3564i.beginBroadcast();
            for (int i10 = 0; i10 < iBeginBroadcast; i10++) {
                try {
                    Object broadcastCookie = multiInstanceInvalidationService.f3564i.getBroadcastCookie(i10);
                    gi.k.k(broadcastCookie, "null cannot be cast to non-null type kotlin.Int");
                    int iIntValue = ((Integer) broadcastCookie).intValue();
                    String str2 = (String) multiInstanceInvalidationService.f3563h.get(Integer.valueOf(iIntValue));
                    if (i6 != iIntValue && gi.k.d(str, str2)) {
                        try {
                            ((o) multiInstanceInvalidationService.f3564i.getBroadcastItem(i10)).i(strArr);
                        } catch (RemoteException e3) {
                            Log.w("ROOM", "Error invoking a remote callback", e3);
                        }
                    }
                } catch (Throwable th2) {
                    multiInstanceInvalidationService.f3564i.finishBroadcast();
                    throw th2;
                }
            }
            multiInstanceInvalidationService.f3564i.finishBroadcast();
        }
    }

    @Override // android.os.Binder
    /* JADX INFO: renamed from: Y, reason: merged with bridge method [inline-methods] */
    public final boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
        if (i6 >= 1 && i6 <= 16777215) {
            parcel.enforceInterface("androidx.room.IMultiInstanceInvalidationService");
        }
        if (i6 == 1598968902) {
            parcel2.writeString("androidx.room.IMultiInstanceInvalidationService");
            return true;
        }
        o nVar = null;
        if (i6 == 1) {
            IBinder strongBinder = parcel.readStrongBinder();
            if (strongBinder != null) {
                IInterface iInterfaceQueryLocalInterface = strongBinder.queryLocalInterface("androidx.room.IMultiInstanceInvalidationCallback");
                nVar = (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof o)) ? new n(strongBinder) : (o) iInterfaceQueryLocalInterface;
            }
            int iE = E(nVar, parcel.readString());
            parcel2.writeNoException();
            parcel2.writeInt(iE);
        } else if (i6 == 2) {
            IBinder strongBinder2 = parcel.readStrongBinder();
            if (strongBinder2 != null) {
                IInterface iInterfaceQueryLocalInterface2 = strongBinder2.queryLocalInterface("androidx.room.IMultiInstanceInvalidationCallback");
                nVar = (iInterfaceQueryLocalInterface2 == null || !(iInterfaceQueryLocalInterface2 instanceof o)) ? new n(strongBinder2) : (o) iInterfaceQueryLocalInterface2;
            }
            c(nVar, parcel.readInt());
            parcel2.writeNoException();
        } else {
            if (i6 != 3) {
                return super.onTransact(i6, parcel, parcel2, i10);
            }
            R(parcel.createStringArray(), parcel.readInt());
        }
        return true;
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this;
    }

    @Override // f3.q
    public final void c(o oVar, int i6) {
        gi.k.m(oVar, "callback");
        MultiInstanceInvalidationService multiInstanceInvalidationService = this.f10303e;
        synchronized (multiInstanceInvalidationService.f3564i) {
            multiInstanceInvalidationService.f3564i.unregister(oVar);
        }
    }
}
