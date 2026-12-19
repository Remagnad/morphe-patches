package com.msc.sa.aidl;

import android.os.Bundle;
import android.os.IBinder;
import android.os.Parcel;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements c {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static c f7642h;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IBinder f7643e;

    public a(IBinder iBinder) {
        this.f7643e = iBinder;
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f7643e;
    }

    @Override // com.msc.sa.aidl.c
    public final void onReceiveAccessToken(int i6, boolean z2, Bundle bundle) {
        Parcel parcelObtain = Parcel.obtain();
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("com.msc.sa.aidl.ISACallback");
            parcelObtain.writeInt(i6);
            parcelObtain.writeInt(z2 ? 1 : 0);
            if (bundle != null) {
                parcelObtain.writeInt(1);
                bundle.writeToParcel(parcelObtain, 0);
            } else {
                parcelObtain.writeInt(0);
            }
            if (this.f7643e.transact(1, parcelObtain, parcelObtain2, 0) || b.getDefaultImpl() == null) {
                parcelObtain2.readException();
            } else {
                b.getDefaultImpl().onReceiveAccessToken(i6, z2, bundle);
            }
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }

    @Override // com.msc.sa.aidl.c
    public final void onReceiveAuthCode(int i6, boolean z2, Bundle bundle) {
        Parcel parcelObtain = Parcel.obtain();
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("com.msc.sa.aidl.ISACallback");
            parcelObtain.writeInt(i6);
            parcelObtain.writeInt(z2 ? 1 : 0);
            if (bundle != null) {
                parcelObtain.writeInt(1);
                bundle.writeToParcel(parcelObtain, 0);
            } else {
                parcelObtain.writeInt(0);
            }
            if (this.f7643e.transact(4, parcelObtain, parcelObtain2, 0) || b.getDefaultImpl() == null) {
                parcelObtain2.readException();
            } else {
                b.getDefaultImpl().onReceiveAuthCode(i6, z2, bundle);
            }
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }

    @Override // com.msc.sa.aidl.c
    public final void onReceiveChecklistValidation(int i6, boolean z2, Bundle bundle) {
        Parcel parcelObtain = Parcel.obtain();
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("com.msc.sa.aidl.ISACallback");
            parcelObtain.writeInt(i6);
            parcelObtain.writeInt(z2 ? 1 : 0);
            if (bundle != null) {
                parcelObtain.writeInt(1);
                bundle.writeToParcel(parcelObtain, 0);
            } else {
                parcelObtain.writeInt(0);
            }
            if (this.f7643e.transact(2, parcelObtain, parcelObtain2, 0) || b.getDefaultImpl() == null) {
                parcelObtain2.readException();
            } else {
                b.getDefaultImpl().onReceiveChecklistValidation(i6, z2, bundle);
            }
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }

    @Override // com.msc.sa.aidl.c
    public final void onReceiveDisclaimerAgreement(int i6, boolean z2, Bundle bundle) {
        Parcel parcelObtain = Parcel.obtain();
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("com.msc.sa.aidl.ISACallback");
            parcelObtain.writeInt(i6);
            parcelObtain.writeInt(z2 ? 1 : 0);
            if (bundle != null) {
                parcelObtain.writeInt(1);
                bundle.writeToParcel(parcelObtain, 0);
            } else {
                parcelObtain.writeInt(0);
            }
            if (this.f7643e.transact(3, parcelObtain, parcelObtain2, 0) || b.getDefaultImpl() == null) {
                parcelObtain2.readException();
            } else {
                b.getDefaultImpl().onReceiveDisclaimerAgreement(i6, z2, bundle);
            }
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }

    @Override // com.msc.sa.aidl.c
    public final void onReceivePasswordConfirmation(int i6, boolean z2, Bundle bundle) {
        Parcel parcelObtain = Parcel.obtain();
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("com.msc.sa.aidl.ISACallback");
            parcelObtain.writeInt(i6);
            parcelObtain.writeInt(z2 ? 1 : 0);
            if (bundle != null) {
                parcelObtain.writeInt(1);
                bundle.writeToParcel(parcelObtain, 0);
            } else {
                parcelObtain.writeInt(0);
            }
            if (this.f7643e.transact(6, parcelObtain, parcelObtain2, 0) || b.getDefaultImpl() == null) {
                parcelObtain2.readException();
            } else {
                b.getDefaultImpl().onReceivePasswordConfirmation(i6, z2, bundle);
            }
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }

    @Override // com.msc.sa.aidl.c
    public final void onReceiveRLControlFMM(int i6, boolean z2, Bundle bundle) {
        Parcel parcelObtain = Parcel.obtain();
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("com.msc.sa.aidl.ISACallback");
            parcelObtain.writeInt(i6);
            parcelObtain.writeInt(z2 ? 1 : 0);
            if (bundle != null) {
                parcelObtain.writeInt(1);
                bundle.writeToParcel(parcelObtain, 0);
            } else {
                parcelObtain.writeInt(0);
            }
            if (this.f7643e.transact(7, parcelObtain, parcelObtain2, 0) || b.getDefaultImpl() == null) {
                parcelObtain2.readException();
            } else {
                b.getDefaultImpl().onReceiveRLControlFMM(i6, z2, bundle);
            }
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }

    @Override // com.msc.sa.aidl.c
    public final void onReceiveRubinRequest(int i6, boolean z2, Bundle bundle) {
        Parcel parcelObtain = Parcel.obtain();
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("com.msc.sa.aidl.ISACallback");
            parcelObtain.writeInt(i6);
            parcelObtain.writeInt(z2 ? 1 : 0);
            if (bundle != null) {
                parcelObtain.writeInt(1);
                bundle.writeToParcel(parcelObtain, 0);
            } else {
                parcelObtain.writeInt(0);
            }
            if (this.f7643e.transact(8, parcelObtain, parcelObtain2, 0) || b.getDefaultImpl() == null) {
                parcelObtain2.readException();
            } else {
                b.getDefaultImpl().onReceiveRubinRequest(i6, z2, bundle);
            }
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }

    @Override // com.msc.sa.aidl.c
    public final void onReceiveSCloudAccessToken(int i6, boolean z2, Bundle bundle) {
        Parcel parcelObtain = Parcel.obtain();
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken("com.msc.sa.aidl.ISACallback");
            parcelObtain.writeInt(i6);
            parcelObtain.writeInt(z2 ? 1 : 0);
            if (bundle != null) {
                parcelObtain.writeInt(1);
                bundle.writeToParcel(parcelObtain, 0);
            } else {
                parcelObtain.writeInt(0);
            }
            if (this.f7643e.transact(5, parcelObtain, parcelObtain2, 0) || b.getDefaultImpl() == null) {
                parcelObtain2.readException();
            } else {
                b.getDefaultImpl().onReceiveSCloudAccessToken(i6, z2, bundle);
            }
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }
}
