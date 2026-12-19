package com.android.wm.shell.pip;

import android.os.IBinder;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public final class e implements g {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IBinder f4914e;

    public e(IBinder iBinder) {
        this.f4914e = iBinder;
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f4914e;
    }

    @Override // com.android.wm.shell.pip.g
    public final void onExpandPip() {
        IBinder iBinder = this.f4914e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.pip.IPipAnimationListener");
            iBinder.transact(3, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.pip.g
    public final void onPipAnimationStarted() {
        IBinder iBinder = this.f4914e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.pip.IPipAnimationListener");
            iBinder.transact(1, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.pip.g
    public final void onPipResourceDimensionsChanged(int i6, int i10) {
        IBinder iBinder = this.f4914e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.pip.IPipAnimationListener");
            parcelObtain.writeInt(i6);
            parcelObtain.writeInt(i10);
            iBinder.transact(2, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }
}
