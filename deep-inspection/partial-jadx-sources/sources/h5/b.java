package h5;

import android.os.IBinder;
import android.os.Parcel;
import android.window.RemoteTransition;
import android.window.TransitionFilter;

/* JADX INFO: loaded from: classes.dex */
public final class b implements c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IBinder f12734e;

    public b(IBinder iBinder) {
        this.f12734e = iBinder;
    }

    @Override // h5.c
    public final void N(RemoteTransition remoteTransition) {
        IBinder iBinder = this.f12734e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.transition.IShellTransitions");
            parcelObtain.writeTypedObject(remoteTransition, 0);
            iBinder.transact(3, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f12734e;
    }

    @Override // h5.c
    public final IBinder u() {
        IBinder iBinder = this.f12734e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.transition.IShellTransitions");
            iBinder.transact(4, parcelObtain, parcelObtain2, 0);
            parcelObtain2.readException();
            return parcelObtain2.readStrongBinder();
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }

    @Override // h5.c
    public final void w(RemoteTransition remoteTransition, TransitionFilter transitionFilter) {
        IBinder iBinder = this.f12734e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.transition.IShellTransitions");
            parcelObtain.writeTypedObject(transitionFilter, 0);
            parcelObtain.writeTypedObject(remoteTransition, 0);
            iBinder.transact(2, parcelObtain, null, 1);
        } finally {
            parcelObtain.recycle();
        }
    }
}
