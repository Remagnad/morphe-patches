package com.android.systemui.unfold.progress;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public interface IUnfoldTransitionListener extends IInterface {
    public static final String DESCRIPTOR = "com.android.systemui.unfold.progress.IUnfoldTransitionListener";

    public static class Default implements IUnfoldTransitionListener {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.android.systemui.unfold.progress.IUnfoldTransitionListener
        public void onTransitionFinished() {
        }

        @Override // com.android.systemui.unfold.progress.IUnfoldTransitionListener
        public void onTransitionProgress(float f10) {
        }

        @Override // com.android.systemui.unfold.progress.IUnfoldTransitionListener
        public void onTransitionStarted() {
        }
    }

    public static abstract class Stub extends Binder implements IUnfoldTransitionListener {
        static final int TRANSACTION_onTransitionFinished = 4;
        static final int TRANSACTION_onTransitionProgress = 3;
        static final int TRANSACTION_onTransitionStarted = 2;

        public static class Proxy implements IUnfoldTransitionListener {
            private IBinder mRemote;

            public Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return IUnfoldTransitionListener.DESCRIPTOR;
            }

            @Override // com.android.systemui.unfold.progress.IUnfoldTransitionListener
            public void onTransitionFinished() {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IUnfoldTransitionListener.DESCRIPTOR);
                    this.mRemote.transact(4, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.unfold.progress.IUnfoldTransitionListener
            public void onTransitionProgress(float f10) {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IUnfoldTransitionListener.DESCRIPTOR);
                    parcelObtain.writeFloat(f10);
                    this.mRemote.transact(3, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }

            @Override // com.android.systemui.unfold.progress.IUnfoldTransitionListener
            public void onTransitionStarted() {
                Parcel parcelObtain = Parcel.obtain(asBinder());
                try {
                    parcelObtain.writeInterfaceToken(IUnfoldTransitionListener.DESCRIPTOR);
                    this.mRemote.transact(2, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }
        }

        public Stub() {
            attachInterface(this, IUnfoldTransitionListener.DESCRIPTOR);
        }

        public static IUnfoldTransitionListener asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(IUnfoldTransitionListener.DESCRIPTOR);
            return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof IUnfoldTransitionListener)) ? new Proxy(iBinder) : (IUnfoldTransitionListener) iInterfaceQueryLocalInterface;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        @Override // android.os.Binder
        public boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
            if (i6 >= 1 && i6 <= 16777215) {
                parcel.enforceInterface(IUnfoldTransitionListener.DESCRIPTOR);
            }
            if (i6 == 1598968902) {
                parcel2.writeString(IUnfoldTransitionListener.DESCRIPTOR);
                return true;
            }
            if (i6 == 2) {
                onTransitionStarted();
            } else if (i6 == 3) {
                float f10 = parcel.readFloat();
                parcel.enforceNoDataAvail();
                onTransitionProgress(f10);
            } else {
                if (i6 != 4) {
                    return super.onTransact(i6, parcel, parcel2, i10);
                }
                onTransitionFinished();
            }
            return true;
        }
    }

    void onTransitionFinished();

    void onTransitionProgress(float f10);

    void onTransitionStarted();
}
