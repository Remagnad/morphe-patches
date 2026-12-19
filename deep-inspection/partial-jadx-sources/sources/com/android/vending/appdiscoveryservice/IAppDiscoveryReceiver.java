package com.android.vending.appdiscoveryservice;

import android.os.Binder;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public interface IAppDiscoveryReceiver extends IInterface {
    public static final String DESCRIPTOR = "com.android.vending.appdiscoveryservice.IAppDiscoveryReceiver";

    public static class Default implements IAppDiscoveryReceiver {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.android.vending.appdiscoveryservice.IAppDiscoveryReceiver
        public void onReceiveResult(int i6, Bundle bundle) {
        }

        @Override // com.android.vending.appdiscoveryservice.IAppDiscoveryReceiver
        public void onRequestComplete(int i6, int i10) {
        }
    }

    public static abstract class Stub extends Binder implements IAppDiscoveryReceiver {
        static final int TRANSACTION_onReceiveResult = 1;
        static final int TRANSACTION_onRequestComplete = 2;

        public static class Proxy implements IAppDiscoveryReceiver {
            private IBinder mRemote;

            public Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return IAppDiscoveryReceiver.DESCRIPTOR;
            }

            @Override // com.android.vending.appdiscoveryservice.IAppDiscoveryReceiver
            public void onReceiveResult(int i6, Bundle bundle) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IAppDiscoveryReceiver.DESCRIPTOR);
                    parcelObtain.writeInt(i6);
                    _Parcel.writeTypedObject(parcelObtain, bundle, 0);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.vending.appdiscoveryservice.IAppDiscoveryReceiver
            public void onRequestComplete(int i6, int i10) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IAppDiscoveryReceiver.DESCRIPTOR);
                    parcelObtain.writeInt(i6);
                    parcelObtain.writeInt(i10);
                    this.mRemote.transact(2, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }
        }

        public Stub() {
            attachInterface(this, IAppDiscoveryReceiver.DESCRIPTOR);
        }

        public static IAppDiscoveryReceiver asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(IAppDiscoveryReceiver.DESCRIPTOR);
            return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof IAppDiscoveryReceiver)) ? new Proxy(iBinder) : (IAppDiscoveryReceiver) iInterfaceQueryLocalInterface;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        @Override // android.os.Binder
        public boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
            if (i6 >= 1 && i6 <= 16777215) {
                parcel.enforceInterface(IAppDiscoveryReceiver.DESCRIPTOR);
            }
            if (i6 == 1598968902) {
                parcel2.writeString(IAppDiscoveryReceiver.DESCRIPTOR);
                return true;
            }
            if (i6 == 1) {
                onReceiveResult(parcel.readInt(), (Bundle) _Parcel.readTypedObject(parcel, Bundle.CREATOR));
                parcel2.writeNoException();
            } else {
                if (i6 != 2) {
                    return super.onTransact(i6, parcel, parcel2, i10);
                }
                onRequestComplete(parcel.readInt(), parcel.readInt());
                parcel2.writeNoException();
            }
            return true;
        }
    }

    public static class _Parcel {
        /* JADX INFO: Access modifiers changed from: private */
        public static <T> T readTypedObject(Parcel parcel, Parcelable.Creator<T> creator) {
            if (parcel.readInt() != 0) {
                return creator.createFromParcel(parcel);
            }
            return null;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static <T extends Parcelable> void writeTypedObject(Parcel parcel, T t10, int i6) {
            if (t10 == null) {
                parcel.writeInt(0);
            } else {
                parcel.writeInt(1);
                t10.writeToParcel(parcel, i6);
            }
        }
    }

    void onReceiveResult(int i6, Bundle bundle);

    void onRequestComplete(int i6, int i10);
}
