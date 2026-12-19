package com.netflix.partner;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes2.dex */
public interface INetflixPartnerCallback extends IInterface {
    public static final String DESCRIPTOR = "com.netflix.partner.INetflixPartnerCallback";

    public static class Default implements INetflixPartnerCallback {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.netflix.partner.INetflixPartnerCallback
        public void onRecommendationComplete(NetflixPartnerRecoResults netflixPartnerRecoResults) {
        }

        @Override // com.netflix.partner.INetflixPartnerCallback
        public void onSearchComplete(NetflixPartnerSearchResults netflixPartnerSearchResults) {
        }
    }

    public static abstract class Stub extends Binder implements INetflixPartnerCallback {
        static final int TRANSACTION_onRecommendationComplete = 2;
        static final int TRANSACTION_onSearchComplete = 1;

        public static class Proxy implements INetflixPartnerCallback {
            private IBinder mRemote;

            public Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return INetflixPartnerCallback.DESCRIPTOR;
            }

            @Override // com.netflix.partner.INetflixPartnerCallback
            public void onRecommendationComplete(NetflixPartnerRecoResults netflixPartnerRecoResults) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(INetflixPartnerCallback.DESCRIPTOR);
                    _Parcel.writeTypedObject(parcelObtain, netflixPartnerRecoResults, 0);
                    this.mRemote.transact(2, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.netflix.partner.INetflixPartnerCallback
            public void onSearchComplete(NetflixPartnerSearchResults netflixPartnerSearchResults) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(INetflixPartnerCallback.DESCRIPTOR);
                    _Parcel.writeTypedObject(parcelObtain, netflixPartnerSearchResults, 0);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }
        }

        public Stub() {
            attachInterface(this, INetflixPartnerCallback.DESCRIPTOR);
        }

        public static INetflixPartnerCallback asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(INetflixPartnerCallback.DESCRIPTOR);
            return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof INetflixPartnerCallback)) ? new Proxy(iBinder) : (INetflixPartnerCallback) iInterfaceQueryLocalInterface;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        @Override // android.os.Binder
        public boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
            if (i6 >= 1 && i6 <= 16777215) {
                parcel.enforceInterface(INetflixPartnerCallback.DESCRIPTOR);
            }
            if (i6 == 1598968902) {
                parcel2.writeString(INetflixPartnerCallback.DESCRIPTOR);
                return true;
            }
            if (i6 == 1) {
                onSearchComplete((NetflixPartnerSearchResults) _Parcel.readTypedObject(parcel, NetflixPartnerSearchResults.CREATOR));
                parcel2.writeNoException();
            } else {
                if (i6 != 2) {
                    return super.onTransact(i6, parcel, parcel2, i10);
                }
                onRecommendationComplete((NetflixPartnerRecoResults) _Parcel.readTypedObject(parcel, NetflixPartnerRecoResults.CREATOR));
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

    void onRecommendationComplete(NetflixPartnerRecoResults netflixPartnerRecoResults);

    void onSearchComplete(NetflixPartnerSearchResults netflixPartnerSearchResults);
}
