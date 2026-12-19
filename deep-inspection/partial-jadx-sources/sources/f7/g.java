package f7;

import android.content.ComponentName;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.os.IInterface;
import android.support.v4.media.n;

/* JADX INFO: loaded from: classes.dex */
public final class g implements ServiceConnection {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ i f10400a;

    public g(i iVar) {
        this.f10400a = iVar;
    }

    @Override // android.content.ServiceConnection
    public final void onBindingDied(ComponentName componentName) {
        this.f10400a.c(new n(h.REBIND_REQUIRED));
    }

    @Override // android.content.ServiceConnection
    public final void onNullBinding(ComponentName componentName) {
        this.f10400a.c(new n(h.SERVICE_NOT_USABLE));
    }

    @Override // android.content.ServiceConnection
    public final void onServiceConnected(ComponentName componentName, IBinder iBinder) {
        e7.c aVar;
        h hVar = h.CONNECTED;
        if (iBinder == null) {
            hVar = h.DISCONNECTED;
            i.f10409e.c("Binder is null when onServiceConnected was called!");
        }
        int i6 = e7.b.f9233e;
        if (iBinder == null) {
            aVar = null;
        } else {
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.setupcompat.ISetupCompatService");
            aVar = (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof e7.c)) ? new e7.a(iBinder) : (e7.c) iInterfaceQueryLocalInterface;
        }
        this.f10400a.c(new n(hVar, aVar, 0));
    }

    @Override // android.content.ServiceConnection
    public final void onServiceDisconnected(ComponentName componentName) {
        this.f10400a.c(new n(h.DISCONNECTED));
    }
}
