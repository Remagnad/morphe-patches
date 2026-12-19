package com.samsung.android.gtscell;

import android.os.Bundle;
import android.os.Handler;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class RemoteCallback implements Parcelable {
    public static final CREATOR CREATOR = new CREATOR(null);
    private final IRemoteCallback callback;
    private final Handler handler;
    private final OnResultListener listener;

    public static final class CREATOR implements Parcelable.Creator<RemoteCallback> {
        private CREATOR() {
        }

        public /* synthetic */ CREATOR(f fVar) {
            this();
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public RemoteCallback createFromParcel(Parcel parcel) {
            k.n(parcel, "parcel");
            return new RemoteCallback(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public RemoteCallback[] newArray(int i6) {
            return new RemoteCallback[i6];
        }
    }

    public interface OnResultListener {
        void onResult(Bundle bundle);
    }

    public /* synthetic */ RemoteCallback(OnResultListener onResultListener, Handler handler, int i6, f fVar) {
        this(onResultListener, (i6 & 2) != 0 ? null : handler);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public final void sendResult(final Bundle bundle) {
        k.n(bundle, "result");
        OnResultListener onResultListener = this.listener;
        if (onResultListener == null) {
            try {
                this.callback.sendResult(bundle);
                return;
            } catch (RemoteException unused) {
                return;
            }
        }
        Handler handler = this.handler;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.samsung.android.gtscell.RemoteCallback.sendResult.1
                @Override // java.lang.Runnable
                public final void run() {
                    RemoteCallback.this.listener.onResult(bundle);
                }
            });
        } else {
            onResultListener.onResult(bundle);
        }
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i6) {
        k.n(parcel, "parcel");
        parcel.writeStrongBinder(this.callback.asBinder());
    }

    public RemoteCallback(OnResultListener onResultListener, Handler handler) {
        k.n(onResultListener, "listener");
        this.listener = onResultListener;
        this.handler = handler;
        this.callback = new IRemoteCallback.Stub() { // from class: com.samsung.android.gtscell.RemoteCallback.1
            @Override // com.samsung.android.gtscell.IRemoteCallback
            public void sendResult(Bundle bundle) {
                k.n(bundle, "data");
                RemoteCallback.this.sendResult(bundle);
            }
        };
    }

    public RemoteCallback(Parcel parcel) {
        k.n(parcel, "parcel");
        this.listener = null;
        this.handler = null;
        IRemoteCallback iRemoteCallbackAsInterface = IRemoteCallback.Stub.asInterface(parcel.readStrongBinder());
        k.i(iRemoteCallbackAsInterface, "IRemoteCallback.Stub.asI…arcel.readStrongBinder())");
        this.callback = iRemoteCallbackAsInterface;
    }
}
