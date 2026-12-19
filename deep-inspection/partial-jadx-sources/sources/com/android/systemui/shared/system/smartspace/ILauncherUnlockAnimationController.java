package com.android.systemui.shared.system.smartspace;

import android.graphics.Rect;
import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public interface ILauncherUnlockAnimationController extends IInterface {
    public static final String DESCRIPTOR = "com.android.systemui.shared.system.smartspace.ILauncherUnlockAnimationController";

    public static class Default implements ILauncherUnlockAnimationController {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.android.systemui.shared.system.smartspace.ILauncherUnlockAnimationController
        public void dispatchSmartspaceStateToSysui() {
        }

        @Override // com.android.systemui.shared.system.smartspace.ILauncherUnlockAnimationController
        public void playUnlockAnimation(boolean z2, long j10, long j11) {
        }

        @Override // com.android.systemui.shared.system.smartspace.ILauncherUnlockAnimationController
        public void prepareForUnlock(boolean z2, Rect rect, int i6) {
        }

        @Override // com.android.systemui.shared.system.smartspace.ILauncherUnlockAnimationController
        public void setSmartspaceSelectedPage(int i6) {
        }

        @Override // com.android.systemui.shared.system.smartspace.ILauncherUnlockAnimationController
        public void setSmartspaceVisibility(int i6) {
        }

        @Override // com.android.systemui.shared.system.smartspace.ILauncherUnlockAnimationController
        public void setUnlockAmount(float f10, boolean z2) {
        }
    }

    public static abstract class Stub extends Binder implements ILauncherUnlockAnimationController {
        static final int TRANSACTION_dispatchSmartspaceStateToSysui = 6;
        static final int TRANSACTION_playUnlockAnimation = 3;
        static final int TRANSACTION_prepareForUnlock = 1;
        static final int TRANSACTION_setSmartspaceSelectedPage = 4;
        static final int TRANSACTION_setSmartspaceVisibility = 5;
        static final int TRANSACTION_setUnlockAmount = 2;

        public static class Proxy implements ILauncherUnlockAnimationController {
            private IBinder mRemote;

            public Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            @Override // com.android.systemui.shared.system.smartspace.ILauncherUnlockAnimationController
            public void dispatchSmartspaceStateToSysui() {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(ILauncherUnlockAnimationController.DESCRIPTOR);
                    this.mRemote.transact(6, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            public String getInterfaceDescriptor() {
                return ILauncherUnlockAnimationController.DESCRIPTOR;
            }

            @Override // com.android.systemui.shared.system.smartspace.ILauncherUnlockAnimationController
            public void playUnlockAnimation(boolean z2, long j10, long j11) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(ILauncherUnlockAnimationController.DESCRIPTOR);
                    parcelObtain.writeBoolean(z2);
                    parcelObtain.writeLong(j10);
                    parcelObtain.writeLong(j11);
                    this.mRemote.transact(3, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.system.smartspace.ILauncherUnlockAnimationController
            public void prepareForUnlock(boolean z2, Rect rect, int i6) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ILauncherUnlockAnimationController.DESCRIPTOR);
                    parcelObtain.writeBoolean(z2);
                    parcelObtain.writeTypedObject(rect, 0);
                    parcelObtain.writeInt(i6);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.system.smartspace.ILauncherUnlockAnimationController
            public void setSmartspaceSelectedPage(int i6) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(ILauncherUnlockAnimationController.DESCRIPTOR);
                    parcelObtain.writeInt(i6);
                    this.mRemote.transact(4, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.system.smartspace.ILauncherUnlockAnimationController
            public void setSmartspaceVisibility(int i6) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ILauncherUnlockAnimationController.DESCRIPTOR);
                    parcelObtain.writeInt(i6);
                    this.mRemote.transact(5, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.shared.system.smartspace.ILauncherUnlockAnimationController
            public void setUnlockAmount(float f10, boolean z2) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(ILauncherUnlockAnimationController.DESCRIPTOR);
                    parcelObtain.writeFloat(f10);
                    parcelObtain.writeBoolean(z2);
                    this.mRemote.transact(2, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }
        }

        public Stub() {
            attachInterface(this, ILauncherUnlockAnimationController.DESCRIPTOR);
        }

        public static ILauncherUnlockAnimationController asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(ILauncherUnlockAnimationController.DESCRIPTOR);
            return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof ILauncherUnlockAnimationController)) ? new Proxy(iBinder) : (ILauncherUnlockAnimationController) iInterfaceQueryLocalInterface;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        @Override // android.os.Binder
        public boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
            if (i6 >= 1 && i6 <= 16777215) {
                parcel.enforceInterface(ILauncherUnlockAnimationController.DESCRIPTOR);
            }
            if (i6 == 1598968902) {
                parcel2.writeString(ILauncherUnlockAnimationController.DESCRIPTOR);
                return true;
            }
            switch (i6) {
                case 1:
                    boolean z2 = parcel.readBoolean();
                    Rect rect = (Rect) parcel.readTypedObject(Rect.CREATOR);
                    int i11 = parcel.readInt();
                    parcel.enforceNoDataAvail();
                    prepareForUnlock(z2, rect, i11);
                    parcel2.writeNoException();
                    return true;
                case 2:
                    float f10 = parcel.readFloat();
                    boolean z3 = parcel.readBoolean();
                    parcel.enforceNoDataAvail();
                    setUnlockAmount(f10, z3);
                    return true;
                case 3:
                    boolean z9 = parcel.readBoolean();
                    long j10 = parcel.readLong();
                    long j11 = parcel.readLong();
                    parcel.enforceNoDataAvail();
                    playUnlockAnimation(z9, j10, j11);
                    return true;
                case 4:
                    int i12 = parcel.readInt();
                    parcel.enforceNoDataAvail();
                    setSmartspaceSelectedPage(i12);
                    return true;
                case 5:
                    int i13 = parcel.readInt();
                    parcel.enforceNoDataAvail();
                    setSmartspaceVisibility(i13);
                    parcel2.writeNoException();
                    return true;
                case 6:
                    dispatchSmartspaceStateToSysui();
                    return true;
                default:
                    return super.onTransact(i6, parcel, parcel2, i10);
            }
        }
    }

    void dispatchSmartspaceStateToSysui();

    void playUnlockAnimation(boolean z2, long j10, long j11);

    void prepareForUnlock(boolean z2, Rect rect, int i6);

    void setSmartspaceSelectedPage(int i6);

    void setSmartspaceVisibility(int i6);

    void setUnlockAmount(float f10, boolean z2);
}
