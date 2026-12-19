package com.msc.sa.aidl;

import android.os.IBinder;

/* JADX INFO: loaded from: classes2.dex */
public final class d implements f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IBinder f7644e;

    public d(IBinder iBinder) {
        this.f7644e = iBinder;
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f7644e;
    }
}
