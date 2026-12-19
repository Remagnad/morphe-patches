package com.msc.sa.aidl;

import android.os.Binder;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b extends Binder implements c {
    private static final String DESCRIPTOR = "com.msc.sa.aidl.ISACallback";
    static final int TRANSACTION_onReceiveAccessToken = 1;
    static final int TRANSACTION_onReceiveAuthCode = 4;
    static final int TRANSACTION_onReceiveChecklistValidation = 2;
    static final int TRANSACTION_onReceiveDisclaimerAgreement = 3;
    static final int TRANSACTION_onReceivePasswordConfirmation = 6;
    static final int TRANSACTION_onReceiveRLControlFMM = 7;
    static final int TRANSACTION_onReceiveRubinRequest = 8;
    static final int TRANSACTION_onReceiveSCloudAccessToken = 5;

    public b() {
        attachInterface(this, DESCRIPTOR);
    }

    public static c asInterface(IBinder iBinder) {
        if (iBinder == null) {
            return null;
        }
        IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(DESCRIPTOR);
        return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof c)) ? new a(iBinder) : (c) iInterfaceQueryLocalInterface;
    }

    public static c getDefaultImpl() {
        return a.f7642h;
    }

    public static boolean setDefaultImpl(c cVar) {
        if (a.f7642h != null || cVar == null) {
            return false;
        }
        a.f7642h = cVar;
        return true;
    }

    @Override // android.os.IInterface
    public IBinder asBinder() {
        return this;
    }

    @Override // android.os.Binder
    public boolean onTransact(int i6, Parcel parcel, Parcel parcel2, int i10) {
        if (i6 == 1598968902) {
            parcel2.writeString(DESCRIPTOR);
            return true;
        }
        switch (i6) {
            case 1:
                parcel.enforceInterface(DESCRIPTOR);
                onReceiveAccessToken(parcel.readInt(), parcel.readInt() != 0, parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null);
                parcel2.writeNoException();
                return true;
            case 2:
                parcel.enforceInterface(DESCRIPTOR);
                onReceiveChecklistValidation(parcel.readInt(), parcel.readInt() != 0, parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null);
                parcel2.writeNoException();
                return true;
            case 3:
                parcel.enforceInterface(DESCRIPTOR);
                onReceiveDisclaimerAgreement(parcel.readInt(), parcel.readInt() != 0, parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null);
                parcel2.writeNoException();
                return true;
            case 4:
                parcel.enforceInterface(DESCRIPTOR);
                onReceiveAuthCode(parcel.readInt(), parcel.readInt() != 0, parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null);
                parcel2.writeNoException();
                return true;
            case 5:
                parcel.enforceInterface(DESCRIPTOR);
                onReceiveSCloudAccessToken(parcel.readInt(), parcel.readInt() != 0, parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null);
                parcel2.writeNoException();
                return true;
            case 6:
                parcel.enforceInterface(DESCRIPTOR);
                onReceivePasswordConfirmation(parcel.readInt(), parcel.readInt() != 0, parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null);
                parcel2.writeNoException();
                return true;
            case 7:
                parcel.enforceInterface(DESCRIPTOR);
                onReceiveRLControlFMM(parcel.readInt(), parcel.readInt() != 0, parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null);
                parcel2.writeNoException();
                return true;
            case 8:
                parcel.enforceInterface(DESCRIPTOR);
                onReceiveRubinRequest(parcel.readInt(), parcel.readInt() != 0, parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null);
                parcel2.writeNoException();
                return true;
            default:
                return super.onTransact(i6, parcel, parcel2, i10);
        }
    }
}
