package com.honeyspace.common.stub;

import android.accounts.AccountManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.Bundle;
import android.os.Debug;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import android.os.Parcel;
import android.os.RemoteException;
import android.util.Log;
import com.msc.sa.aidl.b;
import com.msc.sa.aidl.c;
import com.msc.sa.aidl.d;
import com.msc.sa.aidl.e;
import com.msc.sa.aidl.f;

/* JADX INFO: loaded from: classes.dex */
public class SamsungAccountManager {
    private static final String ACCESS_TOKEN = "access_token";
    private static final String AUTH_SERVER_URL = "auth_server_url";
    public static final String CLIENT_ID = "k467xkhq6a";
    private static final String COUNTRY_CODE = "cc";
    private static final boolean DEBUG = Debug.semIsProductDev();
    private static final String EDGE_COUNTRYCODE_HANDLER = "edge_countrycode";
    private static final String SERVICE_KEY = "4A38B44CEDAD46F658B3C7766D3B4559";
    private static final String TAG = "Edge.SamsungAccountManager";
    private Handler mBgHandler;
    private c mCallback;
    private Handler mHandler;
    private HandlerThread mHandlerThread;
    private f mISaService;
    private SamsungAccountListener mListener;
    private String mRegisterCode;
    private ServiceConnection mServiceConnection;
    private String mCountryCode = "NONE";
    private String mAccessToken = "";
    private String mAuthServerUrl = "";

    public interface SamsungAccountListener {
        void onResult();
    }

    private void initSaCallback() {
        this.mCallback = new b() { // from class: com.honeyspace.common.stub.SamsungAccountManager.2
            @Override // com.msc.sa.aidl.c
            public void onReceiveAccessToken(int i6, boolean z2, Bundle bundle) {
                if (z2) {
                    SamsungAccountManager.this.mCountryCode = bundle.getString("cc");
                    if (StubUtils.isPDEnabled()) {
                        SamsungAccountManager.this.mAccessToken = bundle.getString(SamsungAccountManager.ACCESS_TOKEN);
                        SamsungAccountManager.this.mAuthServerUrl = bundle.getString(SamsungAccountManager.AUTH_SERVER_URL);
                    }
                }
                StringBuilder sb2 = new StringBuilder("onReceiveAccessToken() requestID : ");
                sb2.append(i6);
                sb2.append(", isSuccess : ");
                sb2.append(z2);
                sb2.append(", cc : ");
                sb2.append(SamsungAccountManager.this.mCountryCode);
                if (SamsungAccountManager.DEBUG) {
                    sb2.append(", accessToken : ");
                    sb2.append(SamsungAccountManager.this.mAccessToken);
                    sb2.append(", authServerUrl : ");
                    sb2.append(SamsungAccountManager.this.mAuthServerUrl);
                }
                Log.i(SamsungAccountManager.TAG, sb2.toString());
                SamsungAccountManager.this.sendResultToMainThread();
            }

            @Override // com.msc.sa.aidl.c
            public void onReceiveAuthCode(int i6, boolean z2, Bundle bundle) {
            }

            @Override // com.msc.sa.aidl.c
            public void onReceiveChecklistValidation(int i6, boolean z2, Bundle bundle) {
            }

            @Override // com.msc.sa.aidl.c
            public void onReceiveDisclaimerAgreement(int i6, boolean z2, Bundle bundle) {
            }

            @Override // com.msc.sa.aidl.c
            public void onReceivePasswordConfirmation(int i6, boolean z2, Bundle bundle) {
            }

            @Override // com.msc.sa.aidl.c
            public void onReceiveRLControlFMM(int i6, boolean z2, Bundle bundle) {
            }

            @Override // com.msc.sa.aidl.c
            public void onReceiveRubinRequest(int i6, boolean z2, Bundle bundle) {
            }

            @Override // com.msc.sa.aidl.c
            public void onReceiveSCloudAccessToken(int i6, boolean z2, Bundle bundle) {
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$sendResultToMainThread$1() {
        SamsungAccountListener samsungAccountListener = this.mListener;
        if (samsungAccountListener != null) {
            samsungAccountListener.onResult();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$updateCountryCodeByProvider$0(Context context) {
        this.mCountryCode = SamsungAccountProviderHelper.getCountryCode(context, CLIENT_ID);
        sendResultToMainThread();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void requestAccessToken(Context context) {
        Log.i(TAG, "requestAccessToken()");
        if (this.mISaService == null) {
            Log.i(TAG, "ISaService is null");
            this.mCountryCode = "FAIL";
            SamsungAccountListener samsungAccountListener = this.mListener;
            if (samsungAccountListener != null) {
                samsungAccountListener.onResult();
                return;
            }
            return;
        }
        try {
            if (this.mCallback == null) {
                initSaCallback();
            }
            f fVar = this.mISaService;
            String packageName = context.getPackageName();
            c cVar = this.mCallback;
            d dVar = (d) fVar;
            dVar.getClass();
            Parcel parcelObtain = Parcel.obtain();
            Parcel parcelObtain2 = Parcel.obtain();
            try {
                parcelObtain.writeInterfaceToken("com.msc.sa.aidl.ISAService");
                parcelObtain.writeString(CLIENT_ID);
                parcelObtain.writeString(SERVICE_KEY);
                parcelObtain.writeString(packageName);
                parcelObtain.writeStrongBinder(cVar != null ? cVar.asBinder() : null);
                if (!dVar.f7644e.transact(1, parcelObtain, parcelObtain2, 0)) {
                    int i6 = e.f7645e;
                }
                parcelObtain2.readException();
                String string = parcelObtain2.readString();
                parcelObtain2.recycle();
                parcelObtain.recycle();
                this.mRegisterCode = string;
                if (AccountManager.get(context).getAccountsByType("com.osp.app.signin").length <= 0) {
                    SamsungAccountListener samsungAccountListener2 = this.mListener;
                    if (samsungAccountListener2 != null) {
                        samsungAccountListener2.onResult();
                        return;
                    }
                    return;
                }
                Bundle bundle = new Bundle();
                bundle.putStringArray("additional", StubUtils.isPDEnabled() ? new String[]{"cc", ACCESS_TOKEN, AUTH_SERVER_URL} : new String[]{"cc"});
                f fVar2 = this.mISaService;
                String str = this.mRegisterCode;
                d dVar2 = (d) fVar2;
                dVar2.getClass();
                Parcel parcelObtain3 = Parcel.obtain();
                Parcel parcelObtain4 = Parcel.obtain();
                try {
                    parcelObtain3.writeInterfaceToken("com.msc.sa.aidl.ISAService");
                    parcelObtain3.writeInt(1);
                    parcelObtain3.writeString(str);
                    parcelObtain3.writeInt(1);
                    bundle.writeToParcel(parcelObtain3, 0);
                    if (!dVar2.f7644e.transact(3, parcelObtain3, parcelObtain4, 0)) {
                        int i10 = e.f7645e;
                    }
                    parcelObtain4.readException();
                    parcelObtain4.readInt();
                } finally {
                    parcelObtain4.recycle();
                    parcelObtain3.recycle();
                }
            } catch (Throwable th2) {
                parcelObtain2.recycle();
                parcelObtain.recycle();
                throw th2;
            }
        } catch (RemoteException e3) {
            Log.e(TAG, "requestAccessToken() RemoteException : " + e3);
            this.mCountryCode = "FAIL";
            SamsungAccountListener samsungAccountListener3 = this.mListener;
            if (samsungAccountListener3 != null) {
                samsungAccountListener3.onResult();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sendResultToMainThread() {
        if (this.mHandler == null) {
            this.mHandler = new Handler(Looper.getMainLooper());
        }
        this.mHandler.removeCallbacksAndMessages(null);
        this.mHandler.post(new a(1, this));
    }

    private void startServiceConnection(final Context context) {
        this.mServiceConnection = new ServiceConnection() { // from class: com.honeyspace.common.stub.SamsungAccountManager.1
            @Override // android.content.ServiceConnection
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                f dVar;
                Log.i(SamsungAccountManager.TAG, "onServiceConnected()");
                SamsungAccountManager samsungAccountManager = SamsungAccountManager.this;
                int i6 = e.f7645e;
                if (iBinder == null) {
                    dVar = null;
                } else {
                    IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.msc.sa.aidl.ISAService");
                    dVar = (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof f)) ? new d(iBinder) : (f) iInterfaceQueryLocalInterface;
                }
                samsungAccountManager.mISaService = dVar;
                SamsungAccountManager.this.requestAccessToken(context);
            }

            @Override // android.content.ServiceConnection
            public void onServiceDisconnected(ComponentName componentName) {
                Log.d(SamsungAccountManager.TAG, "onServiceDisconnected()");
                SamsungAccountManager.this.mISaService = null;
            }
        };
        Intent intent = new Intent("com.msc.action.samsungaccount.REQUEST_SERVICE");
        intent.setClassName("com.osp.app.signin", "com.msc.sa.service.RequestService");
        context.bindService(intent, this.mServiceConnection, 1);
    }

    private void updateCountryCodeByProvider(Context context) {
        HandlerThread handlerThread = new HandlerThread(EDGE_COUNTRYCODE_HANDLER, 10);
        this.mHandlerThread = handlerThread;
        handlerThread.start();
        if (this.mBgHandler == null) {
            this.mBgHandler = new Handler(this.mHandlerThread.getLooper());
        }
        this.mBgHandler.removeCallbacksAndMessages(null);
        this.mBgHandler.post(new f.e(13, this, context));
    }

    public void bindService(Context context) {
        boolean z2 = SamsungAccountProviderHelper.isSupportCountryCode(context) && !StubUtils.isPDEnabled();
        i4.e.t("bindService ", z2, TAG);
        if (z2) {
            updateCountryCodeByProvider(context);
        } else {
            startServiceConnection(context);
        }
    }

    public String getAccessToken() {
        return this.mAccessToken;
    }

    public String getAuthServerUrl() {
        return this.mAuthServerUrl;
    }

    public String getCountryCode() {
        return this.mCountryCode;
    }

    public void setListener(SamsungAccountListener samsungAccountListener) {
        this.mListener = samsungAccountListener;
    }

    public void unbindService(Context context) {
        try {
            Log.i(TAG, "release SamsungAccountManager");
            f fVar = this.mISaService;
            if (fVar != null) {
                String str = this.mRegisterCode;
                d dVar = (d) fVar;
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken("com.msc.sa.aidl.ISAService");
                    parcelObtain.writeString(str);
                    if (!dVar.f7644e.transact(2, parcelObtain, parcelObtain2, 0)) {
                        int i6 = e.f7645e;
                    }
                    parcelObtain2.readException();
                    parcelObtain2.readInt();
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                } catch (Throwable th2) {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                    throw th2;
                }
            }
            ServiceConnection serviceConnection = this.mServiceConnection;
            if (serviceConnection != null) {
                context.unbindService(serviceConnection);
                this.mServiceConnection = null;
            }
            this.mCallback = null;
            this.mListener = null;
            Handler handler = this.mHandler;
            if (handler != null) {
                handler.removeCallbacksAndMessages(null);
                this.mHandler = null;
            }
            Handler handler2 = this.mBgHandler;
            if (handler2 != null) {
                handler2.removeCallbacksAndMessages(null);
                this.mBgHandler = null;
            }
            HandlerThread handlerThread = this.mHandlerThread;
            if (handlerThread != null) {
                handlerThread.quit();
                this.mHandlerThread = null;
            }
        } catch (Exception e3) {
            Log.e(TAG, "release exception : " + e3);
        }
    }
}
