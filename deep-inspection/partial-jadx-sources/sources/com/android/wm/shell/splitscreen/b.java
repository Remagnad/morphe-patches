package com.android.wm.shell.splitscreen;

import android.app.PendingIntent;
import android.content.Intent;
import android.content.pm.ShortcutInfo;
import android.os.Bundle;
import android.os.IBinder;
import android.os.Parcel;
import android.os.UserHandle;
import android.view.RemoteAnimationAdapter;
import android.view.RemoteAnimationTarget;
import android.window.RemoteTransition;
import com.android.internal.logging.InstanceId;

/* JADX INFO: loaded from: classes.dex */
public final class b implements d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IBinder f4921e;

    public b(IBinder iBinder) {
        this.f4921e = iBinder;
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void G(PendingIntent pendingIntent, int i6, Intent intent, int i10, Bundle bundle, InstanceId instanceId) {
        IBinder iBinder = this.f4921e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreen");
            parcelObtain.writeTypedObject(pendingIntent, 0);
            parcelObtain.writeInt(i6);
            parcelObtain.writeTypedObject(intent, 0);
            parcelObtain.writeInt(i10);
            parcelObtain.writeTypedObject(bundle, 0);
            parcelObtain.writeTypedObject(instanceId, 0);
            iBinder.transact(10, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void K(PendingIntent pendingIntent, int i6, Bundle bundle, int i10, Bundle bundle2, int i11, float f10, RemoteTransition remoteTransition, InstanceId instanceId) {
        IBinder iBinder = this.f4921e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreen");
            parcelObtain.writeTypedObject(pendingIntent, 0);
            parcelObtain.writeInt(i6);
            parcelObtain.writeTypedObject(bundle, 0);
            parcelObtain.writeInt(i10);
            parcelObtain.writeTypedObject(bundle2, 0);
            parcelObtain.writeInt(i11);
            parcelObtain.writeFloat(f10);
            parcelObtain.writeTypedObject(remoteTransition, 0);
            parcelObtain.writeTypedObject(instanceId, 0);
            iBinder.transact(17, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void L(boolean z2) {
        IBinder iBinder = this.f4921e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreen");
            parcelObtain.writeBoolean(z2);
            iBinder.transact(7, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void O(PendingIntent pendingIntent, int i6, ShortcutInfo shortcutInfo, Bundle bundle, PendingIntent pendingIntent2, int i10, ShortcutInfo shortcutInfo2, Bundle bundle2, int i11, float f10, RemoteAnimationAdapter remoteAnimationAdapter, InstanceId instanceId) {
        IBinder iBinder = this.f4921e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreen");
            parcelObtain.writeTypedObject(pendingIntent, 0);
            parcelObtain.writeInt(i6);
            parcelObtain.writeTypedObject(shortcutInfo, 0);
            parcelObtain.writeTypedObject(bundle, 0);
            parcelObtain.writeTypedObject(pendingIntent2, 0);
            parcelObtain.writeInt(i10);
            parcelObtain.writeTypedObject(shortcutInfo2, 0);
            parcelObtain.writeTypedObject(bundle2, 0);
            parcelObtain.writeInt(i11);
            parcelObtain.writeFloat(f10);
            parcelObtain.writeTypedObject(remoteAnimationAdapter, 0);
            parcelObtain.writeTypedObject(instanceId, 0);
            iBinder.transact(19, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void T(int i6) {
        IBinder iBinder = this.f4921e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreen");
            parcelObtain.writeInt(i6);
            iBinder.transact(6, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void U(ShortcutInfo shortcutInfo, Bundle bundle, int i6, Bundle bundle2, int i10, float f10, RemoteAnimationAdapter remoteAnimationAdapter, InstanceId instanceId) {
        IBinder iBinder = this.f4921e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreen");
            parcelObtain.writeTypedObject(shortcutInfo, 0);
            parcelObtain.writeTypedObject(bundle, 0);
            parcelObtain.writeInt(i6);
            parcelObtain.writeTypedObject(bundle2, 0);
            parcelObtain.writeInt(i10);
            parcelObtain.writeFloat(f10);
            parcelObtain.writeTypedObject(remoteAnimationAdapter, 0);
            parcelObtain.writeTypedObject(instanceId, 0);
            iBinder.transact(16, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void W(PendingIntent pendingIntent, int i6, Bundle bundle, int i10, Bundle bundle2, int i11, float f10, RemoteAnimationAdapter remoteAnimationAdapter, InstanceId instanceId) {
        IBinder iBinder = this.f4921e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreen");
            parcelObtain.writeTypedObject(pendingIntent, 0);
            parcelObtain.writeInt(i6);
            parcelObtain.writeTypedObject(bundle, 0);
            parcelObtain.writeInt(i10);
            parcelObtain.writeTypedObject(bundle2, 0);
            parcelObtain.writeInt(i11);
            parcelObtain.writeFloat(f10);
            parcelObtain.writeTypedObject(remoteAnimationAdapter, 0);
            parcelObtain.writeTypedObject(instanceId, 0);
            iBinder.transact(13, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void X(int i6) {
        IBinder iBinder = this.f4921e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreen");
            parcelObtain.writeInt(i6);
            iBinder.transact(5, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f4921e;
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final RemoteAnimationTarget[] h(RemoteAnimationTarget[] remoteAnimationTargetArr) {
        Parcel parcelObtain = Parcel.obtain(this.f4921e);
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreen");
            parcelObtain.writeTypedArray(remoteAnimationTargetArr, 0);
            this.f4921e.transact(15, parcelObtain, parcelObtain2, 0);
            parcelObtain2.readException();
            return (RemoteAnimationTarget[]) parcelObtain2.createTypedArray(RemoteAnimationTarget.CREATOR);
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void j(int i6) {
        IBinder iBinder = this.f4921e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreen");
            parcelObtain.writeInt(i6);
            iBinder.transact(102, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void k(int i6, Bundle bundle, int i10, Bundle bundle2, int i11, float f10, RemoteTransition remoteTransition, InstanceId instanceId) {
        IBinder iBinder = this.f4921e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreen");
            parcelObtain.writeInt(i6);
            parcelObtain.writeTypedObject(bundle, 0);
            parcelObtain.writeInt(i10);
            parcelObtain.writeTypedObject(bundle2, 0);
            parcelObtain.writeInt(i11);
            parcelObtain.writeFloat(f10);
            parcelObtain.writeTypedObject(remoteTransition, 0);
            parcelObtain.writeTypedObject(instanceId, 0);
            iBinder.transact(11, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void l(int i6, Bundle bundle, int i10, Bundle bundle2, int i11, float f10, RemoteAnimationAdapter remoteAnimationAdapter, InstanceId instanceId) {
        IBinder iBinder = this.f4921e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreen");
            parcelObtain.writeInt(i6);
            parcelObtain.writeTypedObject(bundle, 0);
            parcelObtain.writeInt(i10);
            parcelObtain.writeTypedObject(bundle2, 0);
            parcelObtain.writeInt(i11);
            parcelObtain.writeFloat(f10);
            parcelObtain.writeTypedObject(remoteAnimationAdapter, 0);
            parcelObtain.writeTypedObject(instanceId, 0);
            iBinder.transact(12, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void n(PendingIntent pendingIntent, int i6, ShortcutInfo shortcutInfo, Bundle bundle, PendingIntent pendingIntent2, int i10, ShortcutInfo shortcutInfo2, Bundle bundle2, int i11, float f10, RemoteTransition remoteTransition, InstanceId instanceId) {
        IBinder iBinder = this.f4921e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreen");
            parcelObtain.writeTypedObject(pendingIntent, 0);
            parcelObtain.writeInt(i6);
            parcelObtain.writeTypedObject(shortcutInfo, 0);
            parcelObtain.writeTypedObject(bundle, 0);
            parcelObtain.writeTypedObject(pendingIntent2, 0);
            parcelObtain.writeInt(i10);
            parcelObtain.writeTypedObject(shortcutInfo2, 0);
            parcelObtain.writeTypedObject(bundle2, 0);
            parcelObtain.writeInt(i11);
            parcelObtain.writeFloat(f10);
            parcelObtain.writeTypedObject(remoteTransition, 0);
            parcelObtain.writeTypedObject(instanceId, 0);
            iBinder.transact(20, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final RemoteAnimationTarget[] o(RemoteAnimationTarget[] remoteAnimationTargetArr) {
        Parcel parcelObtain = Parcel.obtain(this.f4921e);
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreen");
            parcelObtain.writeTypedArray(remoteAnimationTargetArr, 0);
            this.f4921e.transact(14, parcelObtain, parcelObtain2, 0);
            parcelObtain2.readException();
            return (RemoteAnimationTarget[]) parcelObtain2.createTypedArray(RemoteAnimationTarget.CREATOR);
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void p(String str, String str2, int i6, Bundle bundle, UserHandle userHandle, InstanceId instanceId) {
        IBinder iBinder = this.f4921e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreen");
            parcelObtain.writeString(str);
            parcelObtain.writeString(str2);
            parcelObtain.writeInt(i6);
            parcelObtain.writeTypedObject(bundle, 0);
            parcelObtain.writeTypedObject(userHandle, 0);
            parcelObtain.writeTypedObject(instanceId, 0);
            iBinder.transact(9, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void q(int i6, Bundle bundle, int i10, Bundle bundle2, int i11, Bundle bundle3, int i12, float f10, int i13, float f11, boolean z2, RemoteTransition remoteTransition, InstanceId instanceId) {
        IBinder iBinder = this.f4921e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreen");
            parcelObtain.writeInt(i6);
            parcelObtain.writeTypedObject(bundle, 0);
            parcelObtain.writeInt(i10);
            parcelObtain.writeTypedObject(bundle2, 0);
            parcelObtain.writeInt(i11);
            parcelObtain.writeTypedObject(bundle3, 0);
            parcelObtain.writeInt(i12);
            parcelObtain.writeFloat(f10);
            parcelObtain.writeInt(i13);
            parcelObtain.writeFloat(f11);
            parcelObtain.writeBoolean(z2);
            parcelObtain.writeTypedObject(remoteTransition, 0);
            parcelObtain.writeTypedObject(instanceId, 0);
            iBinder.transact(103, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void r(ShortcutInfo shortcutInfo, Bundle bundle, int i6, Bundle bundle2, int i10, float f10, RemoteTransition remoteTransition, InstanceId instanceId) {
        IBinder iBinder = this.f4921e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreen");
            parcelObtain.writeTypedObject(shortcutInfo, 0);
            parcelObtain.writeTypedObject(bundle, 0);
            parcelObtain.writeInt(i6);
            parcelObtain.writeTypedObject(bundle2, 0);
            parcelObtain.writeInt(i10);
            parcelObtain.writeFloat(f10);
            parcelObtain.writeTypedObject(remoteTransition, 0);
            parcelObtain.writeTypedObject(instanceId, 0);
            iBinder.transact(18, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void s(g gVar) {
        IBinder iBinder = this.f4921e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreen");
            parcelObtain.writeStrongInterface(gVar);
            iBinder.transact(3, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void t(int i6, int i10, Bundle bundle) {
        IBinder iBinder = this.f4921e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreen");
            parcelObtain.writeInt(i6);
            parcelObtain.writeInt(i10);
            parcelObtain.writeTypedObject(bundle, 0);
            iBinder.transact(8, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void z(g gVar) {
        IBinder iBinder = this.f4921e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.splitscreen.ISplitScreen");
            parcelObtain.writeStrongInterface(gVar);
            iBinder.transact(2, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }
}
