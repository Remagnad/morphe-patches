package com.android.systemui.unfold.progress;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public interface IUnfoldAnimation extends IInterface {
    public static final String DESCRIPTOR = "com.android.systemui.unfold.progress.IUnfoldAnimation";

    public static class Default implements IUnfoldAnimation {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.android.systemui.unfold.progress.IUnfoldAnimation
        public void setListener(IUnfoldTransitionListener iUnfoldTransitionListener) {
        }
    }

    public static abstract class Stub extends Binder implements IUnfoldAnimation {
        static final int TRANSACTION_setListener = 1;

        public static class Proxy implements IUnfoldAnimation {
            private IBinder mRemote;

            public Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return IUnfoldAnimation.DESCRIPTOR;
            }

            @Override // com.android.systemui.unfold.progress.IUnfoldAnimation
            public void setListener(IUnfoldTransitionListener iUnfoldTransitionListener) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IUnfoldAnimation.DESCRIPTOR);
                    parcelObtain.writeStrongInterface(iUnfoldTransitionListener);
                    this.mRemote.transact(1, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }
        }

        public Stub() {
            attachInterface(this, IUnfoldAnimation.DESCRIPTOR);
        }

        public static IUnfoldAnimation asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(IUnfoldAnimation.DESCRIPTOR);
            return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof IUnfoldAnimation)) ? new Proxy(iBinder) : (IUnfoldAnimation) iInterfaceQueryLocalInterface;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        @Override // android.os.Binder
        public boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
            if (i6 >= 1 && i6 <= 16777215) {
                parcel.enforceInterface(IUnfoldAnimation.DESCRIPTOR);
            }
            if (i6 == 1598968902) {
                parcel2.writeString(IUnfoldAnimation.DESCRIPTOR);
                return true;
            }
            if (i6 != 1) {
                return super.onTransact(i6, parcel, parcel2, i10);
            }
            IUnfoldTransitionListener iUnfoldTransitionListenerAsInterface = IUnfoldTransitionListener.Stub.asInterface(parcel.readStrongBinder());
            parcel.enforceNoDataAvail();
            setListener(iUnfoldTransitionListenerAsInterface);
            return true;
        }
    }

    void setListener(IUnfoldTransitionListener iUnfoldTransitionListener);
}
