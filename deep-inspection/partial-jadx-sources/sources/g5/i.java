package g5;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import com.honeyspace.common.log.LogTagBuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import s8.k;

/* JADX INFO: loaded from: classes.dex */
public abstract class i extends Binder implements j {
    public i() {
        attachInterface(this, "com.android.wm.shell.recents.IRecentsTransitionStateListener");
    }

    public static j Y(IBinder iBinder) {
        if (iBinder == null) {
            return null;
        }
        IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.android.wm.shell.recents.IRecentsTransitionStateListener");
        return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof j)) ? new h(iBinder) : (j) iInterfaceQueryLocalInterface;
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this;
    }

    @Override // android.os.Binder
    public final boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
        if (i6 >= 1 && i6 <= 16777215) {
            parcel.enforceInterface("com.android.wm.shell.recents.IRecentsTransitionStateListener");
        }
        if (i6 == 1598968902) {
            parcel2.writeString("com.android.wm.shell.recents.IRecentsTransitionStateListener");
            return true;
        }
        if (i6 != 1) {
            return super.onTransact(i6, parcel, parcel2, i10);
        }
        boolean z2 = parcel.readBoolean();
        parcel.enforceNoDataAvail();
        k kVar = ((s8.j) this).f22040e;
        LogTagBuildersKt.info(kVar, "onAnimationStateChanged() called with: running = " + z2);
        BuildersKt__Builders_commonKt.launch$default(kVar.f22041e, kVar.f22045k, null, new s8.i(z2, null), 2, null);
        return true;
    }
}
