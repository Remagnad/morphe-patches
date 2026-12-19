package com.netflix.partner;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;

/* JADX INFO: loaded from: classes2.dex */
public interface INetflixPartner extends IInterface {
    public static final String DESCRIPTOR = "com.netflix.partner.INetflixPartner";

    public static class Default implements INetflixPartner {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.netflix.partner.INetflixPartner
        public int getApiVersion() {
            return 0;
        }

        @Override // com.netflix.partner.INetflixPartner
        public void getRecommendations(String str, int i6, int i10, INetflixPartnerCallback iNetflixPartnerCallback) {
        }

        @Override // com.netflix.partner.INetflixPartner
        public boolean isUserSignedIn() {
            return false;
        }

        @Override // com.netflix.partner.INetflixPartner
        public void search(String str, int i6, INetflixPartnerCallback iNetflixPartnerCallback) {
        }

        @Override // com.netflix.partner.INetflixPartner
        public void searchInApp(String str) {
        }
    }

    public static abstract class Stub extends Binder implements INetflixPartner {
        static final int TRANSACTION_getApiVersion = 5;
        static final int TRANSACTION_getRecommendations = 4;
        static final int TRANSACTION_isUserSignedIn = 1;
        static final int TRANSACTION_search = 3;
        static final int TRANSACTION_searchInApp = 2;

        public static class Proxy implements INetflixPartner {
            private IBinder mRemote;

            public Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            @Override // com.netflix.partner.INetflixPartner
            public int getApiVersion() {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(INetflixPartner.DESCRIPTOR);
                    this.mRemote.transact(5, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            public String getInterfaceDescriptor() {
                return INetflixPartner.DESCRIPTOR;
            }

            @Override // com.netflix.partner.INetflixPartner
            public void getRecommendations(String str, int i6, int i10, INetflixPartnerCallback iNetflixPartnerCallback) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(INetflixPartner.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    parcelObtain.writeInt(i6);
                    parcelObtain.writeInt(i10);
                    parcelObtain.writeStrongInterface(iNetflixPartnerCallback);
                    this.mRemote.transact(4, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.netflix.partner.INetflixPartner
            public boolean isUserSignedIn() {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(INetflixPartner.DESCRIPTOR);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.netflix.partner.INetflixPartner
            public void search(String str, int i6, INetflixPartnerCallback iNetflixPartnerCallback) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(INetflixPartner.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    parcelObtain.writeInt(i6);
                    parcelObtain.writeStrongInterface(iNetflixPartnerCallback);
                    this.mRemote.transact(3, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.netflix.partner.INetflixPartner
            public void searchInApp(String str) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(INetflixPartner.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    this.mRemote.transact(2, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }
        }

        public Stub() {
            attachInterface(this, INetflixPartner.DESCRIPTOR);
        }

        public static INetflixPartner asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(INetflixPartner.DESCRIPTOR);
            return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof INetflixPartner)) ? new Proxy(iBinder) : (INetflixPartner) iInterfaceQueryLocalInterface;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        @Override // android.os.Binder
        public boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
            if (i6 >= 1 && i6 <= 16777215) {
                parcel.enforceInterface(INetflixPartner.DESCRIPTOR);
            }
            if (i6 == 1598968902) {
                parcel2.writeString(INetflixPartner.DESCRIPTOR);
                return true;
            }
            if (i6 == 1) {
                boolean zIsUserSignedIn = isUserSignedIn();
                parcel2.writeNoException();
                parcel2.writeInt(zIsUserSignedIn ? 1 : 0);
            } else if (i6 == 2) {
                searchInApp(parcel.readString());
                parcel2.writeNoException();
            } else if (i6 == 3) {
                search(parcel.readString(), parcel.readInt(), INetflixPartnerCallback.Stub.asInterface(parcel.readStrongBinder()));
                parcel2.writeNoException();
            } else if (i6 == 4) {
                getRecommendations(parcel.readString(), parcel.readInt(), parcel.readInt(), INetflixPartnerCallback.Stub.asInterface(parcel.readStrongBinder()));
                parcel2.writeNoException();
            } else {
                if (i6 != 5) {
                    return super.onTransact(i6, parcel, parcel2, i10);
                }
                int apiVersion = getApiVersion();
                parcel2.writeNoException();
                parcel2.writeInt(apiVersion);
            }
            return true;
        }
    }

    int getApiVersion();

    void getRecommendations(String str, int i6, int i10, INetflixPartnerCallback iNetflixPartnerCallback);

    boolean isUserSignedIn();

    void search(String str, int i6, INetflixPartnerCallback iNetflixPartnerCallback);

    void searchInApp(String str);
}
