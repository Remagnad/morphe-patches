package android.support.v4.media.session;

import android.os.IBinder;

/* JADX INFO: loaded from: classes.dex */
public final class a implements c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IBinder f621e;

    public a(IBinder iBinder) {
        this.f621e = iBinder;
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f621e;
    }
}
