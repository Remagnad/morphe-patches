package f9;

import android.content.ComponentName;
import android.content.Context;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.os.IInterface;
import android.os.RemoteException;
import android.util.Log;
import com.android.systemui.flags.FlagManager;
import java.util.concurrent.CountDownLatch;

/* JADX INFO: loaded from: classes.dex */
public final class f2 implements ServiceConnection {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ g2 f10528a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Context f10529b;

    public f2(g2 g2Var, Context context) {
        this.f10528a = g2Var;
        this.f10529b = context;
    }

    @Override // android.content.ServiceConnection
    public final void onServiceConnected(ComponentName componentName, IBinder iBinder) {
        gi.k.m(componentName, FlagManager.EXTRA_NAME);
        gi.k.m(iBinder, "service");
        int i6 = jg.b.f15639e;
        IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.samsung.android.deviceidservice.IDeviceIdService");
        jg.c aVar = (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof jg.c)) ? new jg.a(iBinder) : (jg.c) iInterfaceQueryLocalInterface;
        g2 g2Var = this.f10528a;
        g2Var.f10542e = aVar;
        Log.d("TargetInfo", "mDeviceIdServiceConnection.onServiceConnected mDeviceIdService: " + aVar);
        jg.c cVar = g2Var.f10542e;
        if (cVar != null) {
            try {
                g2Var.f10540c = ((jg.a) cVar).Y();
                g2Var.f10541d = true;
            } catch (RemoteException e3) {
                Log.d("TargetInfo", "Failed to get mDeviceIdService.getOAID. RemoteException: " + e3);
            }
        }
        CountDownLatch countDownLatch = g2Var.f10544g;
        if (countDownLatch != null) {
            countDownLatch.countDown();
        }
        ServiceConnection serviceConnection = g2Var.f10543f;
        if (serviceConnection != null) {
            try {
                this.f10529b.unbindService(serviceConnection);
            } catch (IllegalArgumentException e10) {
                Log.d("TargetInfo", "Binder died: " + e10);
            }
        }
    }

    @Override // android.content.ServiceConnection
    public final void onServiceDisconnected(ComponentName componentName) {
        gi.k.m(componentName, FlagManager.EXTRA_NAME);
        g2 g2Var = this.f10528a;
        g2Var.getClass();
        Log.d("TargetInfo", "mDeviceIdServiceConnection.onServiceDisconnected ComponentName: " + componentName);
        g2Var.f10542e = null;
        g2Var.f10543f = null;
    }
}
