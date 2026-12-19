package g5;

import android.app.ActivityManager;
import android.os.IBinder;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public final class e implements g {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IBinder f11594e;

    public e(IBinder iBinder) {
        this.f11594e = iBinder;
    }

    @Override // g5.g
    public final void M() {
        IBinder iBinder = this.f11594e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.recents.IRecentTasksListener");
            iBinder.transact(1, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f11594e;
    }

    @Override // g5.g
    public final void f(ActivityManager.RunningTaskInfo runningTaskInfo) {
        IBinder iBinder = this.f11594e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.recents.IRecentTasksListener");
            parcelObtain.writeTypedObject(runningTaskInfo, 0);
            iBinder.transact(3, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // g5.g
    public final void x(ActivityManager.RunningTaskInfo runningTaskInfo) {
        IBinder iBinder = this.f11594e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.recents.IRecentTasksListener");
            parcelObtain.writeTypedObject(runningTaskInfo, 0);
            iBinder.transact(2, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }
}
