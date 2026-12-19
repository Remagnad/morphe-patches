package com.android.wm.shell.splitscreen;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public abstract class f extends Binder implements g {
    static final int TRANSACTION_onStagePositionChanged = 1;
    static final int TRANSACTION_onTaskStageChanged = 2;

    public f() {
        attachInterface(this, "com.android.wm.shell.splitscreen.ISplitScreenListener");
    }

    public static g asInterface(IBinder iBinder) {
        if (iBinder == null) {
            return null;
        }
        IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.android.wm.shell.splitscreen.ISplitScreenListener");
        return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof g)) ? new e(iBinder) : (g) iInterfaceQueryLocalInterface;
    }

    @Override // android.os.IInterface
    public IBinder asBinder() {
        return this;
    }

    @Override // android.os.Binder
    public boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
        if (i6 >= 1 && i6 <= 16777215) {
            parcel.enforceInterface("com.android.wm.shell.splitscreen.ISplitScreenListener");
        }
        if (i6 == 1598968902) {
            parcel2.writeString("com.android.wm.shell.splitscreen.ISplitScreenListener");
            return true;
        }
        if (i6 == 1) {
            int i11 = parcel.readInt();
            int i12 = parcel.readInt();
            parcel.enforceNoDataAvail();
            onStagePositionChanged(i11, i12);
        } else {
            if (i6 != 2) {
                return super.onTransact(i6, parcel, parcel2, i10);
            }
            int i13 = parcel.readInt();
            int i14 = parcel.readInt();
            boolean z2 = parcel.readBoolean();
            parcel.enforceNoDataAvail();
            onTaskStageChanged(i13, i14, z2);
        }
        return true;
    }
}
