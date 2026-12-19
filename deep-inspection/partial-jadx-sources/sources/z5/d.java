package z5;

import android.os.IBinder;
import android.os.IInterface;

/* JADX INFO: loaded from: classes.dex */
public final class d implements b, IInterface {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IBinder f26213e;

    public d(IBinder iBinder) {
        this.f26213e = iBinder;
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f26213e;
    }
}
