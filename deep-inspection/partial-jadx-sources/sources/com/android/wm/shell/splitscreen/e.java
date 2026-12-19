package com.android.wm.shell.splitscreen;

import android.os.IBinder;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public final class e implements g {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IBinder f4922e;

    public e(IBinder iBinder) {
        this.f4922e = iBinder;
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f4922e;
    }

    @Override // com.android.wm.shell.splitscreen.g
    public final void onStagePositionChanged(int i6, int i10) {
        IBinder iBinder = this.f4922e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreenListener");
            parcelObtain.writeInt(i6);
            parcelObtain.writeInt(i10);
            iBinder.transact(1, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.splitscreen.g
    public final void onTaskStageChanged(int i6, int i10, boolean z2) {
        IBinder iBinder = this.f4922e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreenListener");
            parcelObtain.writeInt(i6);
            parcelObtain.writeInt(i10);
            parcelObtain.writeBoolean(z2);
            iBinder.transact(2, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }
}
