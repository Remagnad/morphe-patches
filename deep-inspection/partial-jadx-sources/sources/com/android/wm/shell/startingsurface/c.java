package com.android.wm.shell.startingsurface;

import android.os.Binder;
import android.os.Parcel;
import s8.q;

/* JADX INFO: loaded from: classes.dex */
public abstract class c extends Binder implements d {
    public c() {
        attachInterface(this, "com.android.wm.shell.startingsurface.IStartingWindow");
    }

    @Override // android.os.Binder
    public final boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
        if (i6 >= 1 && i6 <= 16777215) {
            parcel.enforceInterface("com.android.wm.shell.startingsurface.IStartingWindow");
        }
        if (i6 == 1598968902) {
            parcel2.writeString("com.android.wm.shell.startingsurface.IStartingWindow");
            return true;
        }
        if (i6 != 44) {
            return super.onTransact(i6, parcel, parcel2, i10);
        }
        g gVarAsInterface = f.asInterface(parcel.readStrongBinder());
        parcel.enforceNoDataAvail();
        ((q) this).A(gVarAsInterface);
        return true;
    }
}
