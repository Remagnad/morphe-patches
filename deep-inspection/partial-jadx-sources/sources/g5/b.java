package g5;

import android.app.ActivityManager;
import android.app.IApplicationThread;
import android.app.PendingIntent;
import android.content.Intent;
import android.os.Bundle;
import android.os.IBinder;
import android.os.Parcel;
import android.view.IRecentsAnimationRunner;
import com.android.wm.shell.util.GroupedRecentTaskInfo;

/* JADX INFO: loaded from: classes.dex */
public final class b implements d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IBinder f11593e;

    public b(IBinder iBinder) {
        this.f11593e = iBinder;
    }

    @Override // g5.d
    public final void F(g gVar) {
        IBinder iBinder = this.f11593e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.recents.IRecentTasks");
            parcelObtain.writeStrongInterface(gVar);
            iBinder.transact(3, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // g5.d
    public final GroupedRecentTaskInfo[] J(int i6, int i10, int i11) {
        IBinder iBinder = this.f11593e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.recents.IRecentTasks");
            parcelObtain.writeInt(i6);
            parcelObtain.writeInt(i10);
            parcelObtain.writeInt(i11);
            iBinder.transact(4, parcelObtain, parcelObtain2, 0);
            parcelObtain2.readException();
            return (GroupedRecentTaskInfo[]) parcelObtain2.createTypedArray(GroupedRecentTaskInfo.CREATOR);
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }

    @Override // g5.d
    public final ActivityManager.RunningTaskInfo[] P(int i6) {
        IBinder iBinder = this.f11593e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.recents.IRecentTasks");
            parcelObtain.writeInt(i6);
            iBinder.transact(5, parcelObtain, parcelObtain2, 0);
            parcelObtain2.readException();
            return (ActivityManager.RunningTaskInfo[]) parcelObtain2.createTypedArray(ActivityManager.RunningTaskInfo.CREATOR);
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }

    @Override // g5.d
    public final void S(PendingIntent pendingIntent, Intent intent, Bundle bundle, IApplicationThread iApplicationThread, IRecentsAnimationRunner iRecentsAnimationRunner) {
        IBinder iBinder = this.f11593e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.recents.IRecentTasks");
            parcelObtain.writeTypedObject(pendingIntent, 0);
            parcelObtain.writeTypedObject(intent, 0);
            parcelObtain.writeTypedObject(bundle, 0);
            parcelObtain.writeStrongInterface(iApplicationThread);
            parcelObtain.writeStrongInterface(iRecentsAnimationRunner);
            iBinder.transact(6, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f11593e;
    }

    @Override // g5.d
    public final void d(j jVar) {
        IBinder iBinder = this.f11593e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.recents.IRecentTasks");
            parcelObtain.writeStrongInterface(jVar);
            iBinder.transact(7, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // g5.d
    public final void y(g gVar) {
        IBinder iBinder = this.f11593e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.recents.IRecentTasks");
            parcelObtain.writeStrongInterface(gVar);
            iBinder.transact(2, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }
}
