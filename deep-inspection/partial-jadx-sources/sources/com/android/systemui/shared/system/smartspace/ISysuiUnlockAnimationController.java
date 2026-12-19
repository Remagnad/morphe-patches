package com.android.systemui.shared.system.smartspace;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public interface ISysuiUnlockAnimationController extends IInterface {
    public static final String DESCRIPTOR = "com.android.systemui.shared.system.smartspace.ISysuiUnlockAnimationController";

    public static class Default implements ISysuiUnlockAnimationController {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.android.systemui.shared.system.smartspace.ISysuiUnlockAnimationController
        public void onLauncherSmartspaceStateUpdated(SmartspaceState smartspaceState) {
        }

        @Override // com.android.systemui.shared.system.smartspace.ISysuiUnlockAnimationController
        public void setLauncherUnlockController(ILauncherUnlockAnimationController iLauncherUnlockAnimationController) {
        }
    }

    public static abstract class Stub extends Binder implements ISysuiUnlockAnimationController {
        static final int TRANSACTION_onLauncherSmartspaceStateUpdated = 2;
        static final int TRANSACTION_setLauncherUnlockController = 1;

        public static class Proxy implements ISysuiUnlockAnimationController {
            private IBinder mRemote;

            public Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return ISysuiUnlockAnimationController.DESCRIPTOR;
            }

            @Override // com.android.systemui.shared.system.smartspace.ISysuiUnlockAnimationController
            public void onLauncherSmartspaceStateUpdated(SmartspaceState smartspaceState) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(ISysuiUnlockAnimationController.DESCRIPTOR);
                    parcelObtain.writeTypedObject(smartspaceState, 0);
                    this.mRemote.transact(2, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.system.smartspace.ISysuiUnlockAnimationController
            public void setLauncherUnlockController(ILauncherUnlockAnimationController iLauncherUnlockAnimationController) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(ISysuiUnlockAnimationController.DESCRIPTOR);
                    parcelObtain.writeStrongInterface(iLauncherUnlockAnimationController);
                    this.mRemote.transact(1, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }
        }

        public Stub() {
            attachInterface(this, ISysuiUnlockAnimationController.DESCRIPTOR);
        }

        public static ISysuiUnlockAnimationController asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(ISysuiUnlockAnimationController.DESCRIPTOR);
            return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof ISysuiUnlockAnimationController)) ? new Proxy(iBinder) : (ISysuiUnlockAnimationController) iInterfaceQueryLocalInterface;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        @Override // android.os.Binder
        public boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
            if (i6 >= 1 && i6 <= 16777215) {
                parcel.enforceInterface(ISysuiUnlockAnimationController.DESCRIPTOR);
            }
            if (i6 == 1598968902) {
                parcel2.writeString(ISysuiUnlockAnimationController.DESCRIPTOR);
                return true;
            }
            if (i6 == 1) {
                ILauncherUnlockAnimationController iLauncherUnlockAnimationControllerAsInterface = ILauncherUnlockAnimationController.Stub.asInterface(parcel.readStrongBinder());
                parcel.enforceNoDataAvail();
                setLauncherUnlockController(iLauncherUnlockAnimationControllerAsInterface);
            } else {
                if (i6 != 2) {
                    return super.onTransact(i6, parcel, parcel2, i10);
                }
                SmartspaceState smartspaceState = (SmartspaceState) parcel.readTypedObject(SmartspaceState.CREATOR);
                parcel.enforceNoDataAvail();
                onLauncherSmartspaceStateUpdated(smartspaceState);
            }
            return true;
        }
    }

    void onLauncherSmartspaceStateUpdated(SmartspaceState smartspaceState);

    void setLauncherUnlockController(ILauncherUnlockAnimationController iLauncherUnlockAnimationController);
}
