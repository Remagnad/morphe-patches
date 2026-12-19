package b5;

import android.os.Binder;
import android.os.Parcel;
import android.view.IRemoteAnimationRunner;
import android.window.IOnBackInvokedCallback;
import com.android.internal.view.AppearanceRegion;

/* JADX INFO: loaded from: classes.dex */
public abstract class c extends Binder implements d {
    public c() {
        attachInterface(this, "com.android.wm.shell.back.IBackAnimation");
    }

    @Override // android.os.Binder
    public final boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
        if (i6 >= 1 && i6 <= 16777215) {
            parcel.enforceInterface("com.android.wm.shell.back.IBackAnimation");
        }
        if (i6 == 1598968902) {
            parcel2.writeString("com.android.wm.shell.back.IBackAnimation");
            return true;
        }
        if (i6 == 1) {
            IOnBackInvokedCallback iOnBackInvokedCallbackAsInterface = IOnBackInvokedCallback.Stub.asInterface(parcel.readStrongBinder());
            IRemoteAnimationRunner iRemoteAnimationRunnerAsInterface = IRemoteAnimationRunner.Stub.asInterface(parcel.readStrongBinder());
            parcel.enforceNoDataAvail();
            ((s8.a) this).D(iOnBackInvokedCallbackAsInterface, iRemoteAnimationRunnerAsInterface);
            parcel2.writeNoException();
        } else if (i6 == 2) {
            ((s8.a) this).e();
            parcel2.writeNoException();
        } else {
            if (i6 != 3) {
                return super.onTransact(i6, parcel, parcel2, i10);
            }
            AppearanceRegion appearanceRegion = (AppearanceRegion) parcel.readTypedObject(AppearanceRegion.CREATOR);
            parcel.enforceNoDataAvail();
            ((s8.a) this).g(appearanceRegion);
            parcel2.writeNoException();
        }
        return true;
    }
}
