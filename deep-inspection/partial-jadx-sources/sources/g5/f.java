package g5;

import android.app.ActivityManager;
import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public abstract class f extends Binder implements g {
    public f() {
        attachInterface(this, "com.android.wm.shell.recents.IRecentTasksListener");
    }

    public static g Y(IBinder iBinder) {
        if (iBinder == null) {
            return null;
        }
        IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.android.wm.shell.recents.IRecentTasksListener");
        return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof g)) ? new e(iBinder) : (g) iInterfaceQueryLocalInterface;
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this;
    }

    @Override // android.os.Binder
    public final boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
        if (i6 >= 1 && i6 <= 16777215) {
            parcel.enforceInterface("com.android.wm.shell.recents.IRecentTasksListener");
        }
        if (i6 == 1598968902) {
            parcel2.writeString("com.android.wm.shell.recents.IRecentTasksListener");
            return true;
        }
        if (i6 == 1) {
            M();
        } else if (i6 == 2) {
            ActivityManager.RunningTaskInfo runningTaskInfo = (ActivityManager.RunningTaskInfo) parcel.readTypedObject(ActivityManager.RunningTaskInfo.CREATOR);
            parcel.enforceNoDataAvail();
            x(runningTaskInfo);
        } else {
            if (i6 != 3) {
                return super.onTransact(i6, parcel, parcel2, i10);
            }
            ActivityManager.RunningTaskInfo runningTaskInfo2 = (ActivityManager.RunningTaskInfo) parcel.readTypedObject(ActivityManager.RunningTaskInfo.CREATOR);
            parcel.enforceNoDataAvail();
            f(runningTaskInfo2);
        }
        return true;
    }
}
