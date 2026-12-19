package b5;

import android.os.IBinder;
import android.os.Parcel;
import android.view.IRemoteAnimationRunner;
import android.window.IOnBackInvokedCallback;
import com.android.internal.view.AppearanceRegion;

/* JADX INFO: loaded from: classes.dex */
public final class b implements d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IBinder f3635e;

    public b(IBinder iBinder) {
        this.f3635e = iBinder;
    }

    @Override // b5.d
    public final void D(IOnBackInvokedCallback iOnBackInvokedCallback, IRemoteAnimationRunner iRemoteAnimationRunner) {
        IBinder iBinder = this.f3635e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.back.IBackAnimation");
            parcelObtain.writeStrongInterface(iOnBackInvokedCallback);
            parcelObtain.writeStrongInterface(iRemoteAnimationRunner);
            iBinder.transact(1, parcelObtain, parcelObtain2, 0);
            parcelObtain2.readException();
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f3635e;
    }

    @Override // b5.d
    public final void e() {
        IBinder iBinder = this.f3635e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.back.IBackAnimation");
            iBinder.transact(2, parcelObtain, parcelObtain2, 0);
            parcelObtain2.readException();
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }

    @Override // b5.d
    public final void g(AppearanceRegion appearanceRegion) {
        IBinder iBinder = this.f3635e;
        Parcel parcelObtain = Parcel.obtain(iBinder);
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("com.android.wm.shell.back.IBackAnimation");
            parcelObtain.writeTypedObject(appearanceRegion, 0);
            iBinder.transact(3, parcelObtain, parcelObtain2, 0);
            parcelObtain2.readException();
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }
}
