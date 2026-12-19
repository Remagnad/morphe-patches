package com.honeyspace.common.stub;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.Handler;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import android.os.RemoteException;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.Log;
import jg.b;
import jg.c;

/* JADX INFO: loaded from: classes.dex */
public class ExtukManager {
    private static final String TAG = "Edge.ExtukManager";
    private String mExtuk = "";
    private ExtukListener mExtukListener;
    private ServiceConnection mServiceConnection;

    /* JADX INFO: renamed from: com.honeyspace.common.stub.ExtukManager$1, reason: invalid class name */
    public class AnonymousClass1 implements ServiceConnection {
        final /* synthetic */ Context val$context;

        public AnonymousClass1(Context context) {
            this.val$context = context;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$onServiceConnected$0() {
            if (ExtukManager.this.mExtukListener != null) {
                ExtukManager.this.mExtukListener.onResult();
            }
        }

        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            c aVar;
            try {
                int i6 = b.f15639e;
                if (iBinder == null) {
                    aVar = null;
                } else {
                    IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.samsung.android.deviceidservice.IDeviceIdService");
                    aVar = (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof c)) ? new jg.a(iBinder) : (c) iInterfaceQueryLocalInterface;
                }
                if (aVar != null) {
                    ExtukManager.this.mExtuk = ((jg.a) aVar).Y();
                    Log.i(ExtukManager.TAG, "onServiceConnected extuk : " + ExtukManager.this.mExtuk);
                } else {
                    Log.e(ExtukManager.TAG, "deviceIdService is null");
                    ExtukManager.this.mExtuk = "";
                }
            } catch (RemoteException e3) {
                Log.e(ExtukManager.TAG, "onServiceConnected RemoteException : " + e3);
                ExtukManager.this.mExtuk = "";
            }
            if (TextUtils.isEmpty(ExtukManager.this.mExtuk)) {
                ExtukManager extukManager = ExtukManager.this;
                extukManager.mExtuk = extukManager.getAndroidId(this.val$context);
            }
            new Handler(Looper.getMainLooper()).post(new a(0, this));
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
            Log.i(ExtukManager.TAG, "onServiceDisconnected");
        }
    }

    public interface ExtukListener {
        void onResult();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String getAndroidId(Context context) {
        return Settings.Secure.getString(context.getContentResolver(), "android_id");
    }

    private void initServiceConnection(Context context) {
        this.mServiceConnection = new AnonymousClass1(context);
    }

    public void bindService(Context context) {
        Log.i(TAG, "bindService");
        if (StubUtils.isChina(context) && StubUtils.isInstalled(context, "com.samsung.android.deviceidservice")) {
            Intent intent = new Intent();
            intent.setClassName("com.samsung.android.deviceidservice", "com.samsung.android.deviceidservice.DeviceIdService");
            if (this.mServiceConnection == null) {
                initServiceConnection(context);
            }
            context.bindService(intent, this.mServiceConnection, 1);
            return;
        }
        this.mExtuk = getAndroidId(context);
        ExtukListener extukListener = this.mExtukListener;
        if (extukListener != null) {
            extukListener.onResult();
        }
    }

    public String getExtuk() {
        return this.mExtuk;
    }

    public void setListener(ExtukListener extukListener) {
        this.mExtukListener = extukListener;
    }

    public void unbindService(Context context) {
        try {
            Log.i(TAG, "release ExtukManager");
            ServiceConnection serviceConnection = this.mServiceConnection;
            if (serviceConnection == null) {
                return;
            }
            context.unbindService(serviceConnection);
            this.mServiceConnection = null;
            this.mExtukListener = null;
        } catch (Exception e3) {
            Log.e(TAG, "release exception : " + e3);
        }
    }
}
