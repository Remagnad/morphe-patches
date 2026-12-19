package g5;

import android.app.ActivityManager;
import android.app.IApplicationThread;
import android.app.PendingIntent;
import android.content.Intent;
import android.os.Binder;
import android.os.Bundle;
import android.os.Parcel;
import android.view.IRecentsAnimationRunner;
import com.android.wm.shell.util.GroupedRecentTaskInfo;
import s8.k;

/* JADX INFO: loaded from: classes.dex */
public abstract class c extends Binder implements d {
    public c() {
        attachInterface(this, "com.android.wm.shell.recents.IRecentTasks");
    }

    @Override // android.os.Binder
    public final boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
        if (i6 >= 1 && i6 <= 16777215) {
            parcel.enforceInterface("com.android.wm.shell.recents.IRecentTasks");
        }
        if (i6 == 1598968902) {
            parcel2.writeString("com.android.wm.shell.recents.IRecentTasks");
            return true;
        }
        switch (i6) {
            case 2:
                g gVarY = f.Y(parcel.readStrongBinder());
                parcel.enforceNoDataAvail();
                ((k) this).y(gVarY);
                return true;
            case 3:
                g gVarY2 = f.Y(parcel.readStrongBinder());
                parcel.enforceNoDataAvail();
                ((k) this).F(gVarY2);
                return true;
            case 4:
                int i11 = parcel.readInt();
                int i12 = parcel.readInt();
                int i13 = parcel.readInt();
                parcel.enforceNoDataAvail();
                GroupedRecentTaskInfo[] groupedRecentTaskInfoArrJ = ((k) this).J(i11, i12, i13);
                parcel2.writeNoException();
                parcel2.writeTypedArray(groupedRecentTaskInfoArrJ, 1);
                return true;
            case 5:
                int i14 = parcel.readInt();
                parcel.enforceNoDataAvail();
                ActivityManager.RunningTaskInfo[] runningTaskInfoArrP = ((k) this).P(i14);
                parcel2.writeNoException();
                parcel2.writeTypedArray(runningTaskInfoArrP, 1);
                return true;
            case 6:
                PendingIntent pendingIntent = (PendingIntent) parcel.readTypedObject(PendingIntent.CREATOR);
                Intent intent = (Intent) parcel.readTypedObject(Intent.CREATOR);
                Bundle bundle = (Bundle) parcel.readTypedObject(Bundle.CREATOR);
                IApplicationThread iApplicationThreadAsInterface = IApplicationThread.Stub.asInterface(parcel.readStrongBinder());
                IRecentsAnimationRunner iRecentsAnimationRunnerAsInterface = IRecentsAnimationRunner.Stub.asInterface(parcel.readStrongBinder());
                parcel.enforceNoDataAvail();
                ((k) this).S(pendingIntent, intent, bundle, iApplicationThreadAsInterface, iRecentsAnimationRunnerAsInterface);
                return true;
            case 7:
                j jVarY = i.Y(parcel.readStrongBinder());
                parcel.enforceNoDataAvail();
                ((k) this).d(jVarY);
                return true;
            default:
                return super.onTransact(i6, parcel, parcel2, i10);
        }
    }
}
