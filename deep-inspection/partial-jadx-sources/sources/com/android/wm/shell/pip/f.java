package com.android.wm.shell.pip;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public abstract class f extends Binder implements g {
    static final int TRANSACTION_onExpandPip = 3;
    static final int TRANSACTION_onPipAnimationStarted = 1;
    static final int TRANSACTION_onPipResourceDimensionsChanged = 2;

    public f() {
        attachInterface(this, "com.android.wm.shell.pip.IPipAnimationListener");
    }

    public static g asInterface(IBinder iBinder) {
        if (iBinder == null) {
            return null;
        }
        IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.android.wm.shell.pip.IPipAnimationListener");
        return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof g)) ? new e(iBinder) : (g) iInterfaceQueryLocalInterface;
    }

    @Override // android.os.IInterface
    public IBinder asBinder() {
        return this;
    }

    @Override // android.os.Binder
    public boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
        if (i6 >= 1 && i6 <= 16777215) {
            parcel.enforceInterface("com.android.wm.shell.pip.IPipAnimationListener");
        }
        if (i6 == 1598968902) {
            parcel2.writeString("com.android.wm.shell.pip.IPipAnimationListener");
            return true;
        }
        if (i6 == 1) {
            onPipAnimationStarted();
        } else if (i6 == 2) {
            int i11 = parcel.readInt();
            int i12 = parcel.readInt();
            parcel.enforceNoDataAvail();
            onPipResourceDimensionsChanged(i11, i12);
        } else {
            if (i6 != 3) {
                return super.onTransact(i6, parcel, parcel2, i10);
            }
            onExpandPip();
        }
        return true;
    }
}
