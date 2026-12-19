package com.android.vending.appdiscoveryservice;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public interface IAppDiscoveryService extends IInterface {
    public static final String DESCRIPTOR = "com.android.vending.appdiscoveryservice.IAppDiscoveryService";

    public static class Default implements IAppDiscoveryService {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.android.vending.appdiscoveryservice.IAppDiscoveryService
        public void cancel(int i6) {
        }

        @Override // com.android.vending.appdiscoveryservice.IAppDiscoveryService
        public void findApps(int i6, int i10, int i11, boolean z2, String str, IAppDiscoveryReceiver iAppDiscoveryReceiver) {
        }
    }

    public static abstract class Stub extends Binder implements IAppDiscoveryService {
        static final int TRANSACTION_cancel = 2;
        static final int TRANSACTION_findApps = 1;

        public static class Proxy implements IAppDiscoveryService {
            private IBinder mRemote;

            public Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            @Override // com.android.vending.appdiscoveryservice.IAppDiscoveryService
            public void cancel(int i6) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IAppDiscoveryService.DESCRIPTOR);
                    parcelObtain.writeInt(i6);
                    this.mRemote.transact(2, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.vending.appdiscoveryservice.IAppDiscoveryService
            public void findApps(int i6, int i10, int i11, boolean z2, String str, IAppDiscoveryReceiver iAppDiscoveryReceiver) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IAppDiscoveryService.DESCRIPTOR);
                    parcelObtain.writeInt(i6);
                    parcelObtain.writeInt(i10);
                    parcelObtain.writeInt(i11);
                    parcelObtain.writeInt(z2 ? 1 : 0);
                    parcelObtain.writeString(str);
                    parcelObtain.writeStrongInterface(iAppDiscoveryReceiver);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            public String getInterfaceDescriptor() {
                return IAppDiscoveryService.DESCRIPTOR;
            }
        }

        public Stub() {
            attachInterface(this, IAppDiscoveryService.DESCRIPTOR);
        }

        public static IAppDiscoveryService asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(IAppDiscoveryService.DESCRIPTOR);
            return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof IAppDiscoveryService)) ? new Proxy(iBinder) : (IAppDiscoveryService) iInterfaceQueryLocalInterface;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        @Override // android.os.Binder
        public boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
            if (i6 >= 1 && i6 <= 16777215) {
                parcel.enforceInterface(IAppDiscoveryService.DESCRIPTOR);
            }
            if (i6 == 1598968902) {
                parcel2.writeString(IAppDiscoveryService.DESCRIPTOR);
                return true;
            }
            if (i6 == 1) {
                findApps(parcel.readInt(), parcel.readInt(), parcel.readInt(), parcel.readInt() != 0, parcel.readString(), IAppDiscoveryReceiver.Stub.asInterface(parcel.readStrongBinder()));
                parcel2.writeNoException();
            } else {
                if (i6 != 2) {
                    return super.onTransact(i6, parcel, parcel2, i10);
                }
                cancel(parcel.readInt());
                parcel2.writeNoException();
            }
            return true;
        }
    }

    void cancel(int i6);

    void findApps(int i6, int i10, int i11, boolean z2, String str, IAppDiscoveryReceiver iAppDiscoveryReceiver);
}
