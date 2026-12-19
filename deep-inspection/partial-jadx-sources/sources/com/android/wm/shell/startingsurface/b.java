package com.android.wm.shell.startingsurface;

import android.os.IBinder;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public final class b implements d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IBinder f4930e;

    public b(IBinder iBinder) {
        this.f4930e = iBinder;
    }

    @Override // com.android.wm.shell.startingsurface.d
    public final void A(g gVar) {
        IBinder iBinder = this.f4930e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.startingsurface.IStartingWindow");
            parcelObtain.writeStrongInterface(gVar);
            iBinder.transact(44, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f4930e;
    }
}
