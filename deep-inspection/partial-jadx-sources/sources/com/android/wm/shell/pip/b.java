package com.android.wm.shell.pip;

import android.app.PictureInPictureParams;
import android.content.ComponentName;
import android.content.pm.ActivityInfo;
import android.graphics.Rect;
import android.os.IBinder;
import android.os.Parcel;
import android.view.SurfaceControl;

/* JADX INFO: loaded from: classes.dex */
public final class b implements d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IBinder f4913e;

    public b(IBinder iBinder) {
        this.f4913e = iBinder;
    }

    @Override // com.android.wm.shell.pip.d
    public final void B(int i6, ComponentName componentName, Rect rect, SurfaceControl surfaceControl) {
        IBinder iBinder = this.f4913e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.pip.IPip");
            parcelObtain.writeInt(i6);
            parcelObtain.writeTypedObject(componentName, 0);
            parcelObtain.writeTypedObject(rect, 0);
            parcelObtain.writeTypedObject(surfaceControl, 0);
            iBinder.transact(3, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.pip.d
    public final void C() {
        IBinder iBinder = this.f4913e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.pip.IPip");
            iBinder.transact(7, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.pip.d
    public final void H(int i6) {
        IBinder iBinder = this.f4913e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.pip.IPip");
            parcelObtain.writeInt(i6);
            iBinder.transact(9, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.pip.d
    public final void I(int i6, boolean z2) {
        IBinder iBinder = this.f4913e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.pip.IPip");
            parcelObtain.writeBoolean(z2);
            parcelObtain.writeInt(i6);
            iBinder.transact(6, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.pip.d
    public final void Q(int i6, ComponentName componentName) {
        IBinder iBinder = this.f4913e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.pip.IPip");
            parcelObtain.writeInt(i6);
            parcelObtain.writeTypedObject(componentName, 0);
            iBinder.transact(4, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.pip.d
    public final void a(int i6, boolean z2) {
        IBinder iBinder = this.f4913e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.pip.IPip");
            parcelObtain.writeBoolean(z2);
            parcelObtain.writeInt(i6);
            iBinder.transact(8, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f4913e;
    }

    @Override // com.android.wm.shell.pip.d
    public final void b(g gVar) {
        IBinder iBinder = this.f4913e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.pip.IPip");
            parcelObtain.writeStrongInterface(gVar);
            iBinder.transact(5, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.pip.d
    public final Rect m(ComponentName componentName, ActivityInfo activityInfo, PictureInPictureParams pictureInPictureParams, int i6, Rect rect) {
        IBinder iBinder = this.f4913e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.pip.IPip");
            parcelObtain.writeTypedObject(componentName, 0);
            parcelObtain.writeTypedObject(activityInfo, 0);
            parcelObtain.writeTypedObject(pictureInPictureParams, 0);
            parcelObtain.writeInt(i6);
            parcelObtain.writeTypedObject(rect, 0);
            iBinder.transact(2, parcelObtain, parcelObtain2, 0);
            parcelObtain2.readException();
            return (Rect) parcelObtain2.readTypedObject(Rect.CREATOR);
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }
}
