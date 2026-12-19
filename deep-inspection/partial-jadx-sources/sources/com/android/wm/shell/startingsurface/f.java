package com.android.wm.shell.startingsurface;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public abstract class f extends Binder implements g {
    static final int TRANSACTION_onTaskLaunching = 1;

    public f() {
        attachInterface(this, "com.android.wm.shell.startingsurface.IStartingWindowListener");
    }

    public static g asInterface(IBinder iBinder) {
        if (iBinder == null) {
            return null;
        }
        IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.android.wm.shell.startingsurface.IStartingWindowListener");
        return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof g)) ? new e(iBinder) : (g) iInterfaceQueryLocalInterface;
    }

    @Override // android.os.IInterface
    public IBinder asBinder() {
        return this;
    }

    @Override // android.os.Binder
    public boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
        if (i6 >= 1 && i6 <= 16777215) {
            parcel.enforceInterface("com.android.wm.shell.startingsurface.IStartingWindowListener");
        }
        if (i6 == 1598968902) {
            parcel2.writeString("com.android.wm.shell.startingsurface.IStartingWindowListener");
            return true;
        }
        if (i6 != 1) {
            return super.onTransact(i6, parcel, parcel2, i10);
        }
        int i11 = parcel.readInt();
        int i12 = parcel.readInt();
        int i13 = parcel.readInt();
        parcel.enforceNoDataAvail();
        onTaskLaunching(i11, i12, i13);
        return true;
    }
}
