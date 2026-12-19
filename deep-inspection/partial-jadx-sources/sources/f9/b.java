package f9;

import android.content.ComponentName;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.os.RemoteException;
import com.android.systemui.flags.FlagManager;
import com.android.vending.appdiscoveryservice.IAppDiscoveryService;
import com.honeyspace.common.log.LogTagBuildersKt;

/* JADX INFO: loaded from: classes.dex */
public final class b implements ServiceConnection {
    @Override // android.content.ServiceConnection
    public final void onServiceConnected(ComponentName componentName, IBinder iBinder) {
        gi.k.m(componentName, FlagManager.EXTRA_NAME);
        gi.k.m(iBinder, "service");
        try {
            c cVar = c.f10450e;
            IAppDiscoveryService iAppDiscoveryServiceAsInterface = IAppDiscoveryService.Stub.asInterface(iBinder);
            c.f10451h = iAppDiscoveryServiceAsInterface;
            if (iAppDiscoveryServiceAsInterface != null) {
                iAppDiscoveryServiceAsInterface.findApps(0, (int) c.f10453j, 20, false, c.f10454k, c.f10456m);
            }
        } catch (RemoteException e3) {
            LogTagBuildersKt.info(c.f10450e, "onServiceConnected RemoteException : " + e3.getMessage());
            g9.i0 i0Var = c.f10452i;
            if (i0Var != null) {
                c cVar2 = c.f10450e;
                i0Var.a(-1);
            }
        } catch (SecurityException e10) {
            c cVar3 = c.f10450e;
            LogTagBuildersKt.debug(cVar3, "unsupported feature - app discovery service");
            LogTagBuildersKt.info(cVar3, "onServiceConnected SecurityException : " + e10.getMessage());
            g9.i0 i0Var2 = c.f10452i;
            if (i0Var2 != null) {
                c cVar4 = c.f10450e;
                i0Var2.a(-1);
            }
        }
        LogTagBuildersKt.debug(c.f10450e, "service connected - app discovery service");
    }

    @Override // android.content.ServiceConnection
    public final void onServiceDisconnected(ComponentName componentName) {
        gi.k.m(componentName, FlagManager.EXTRA_NAME);
        LogTagBuildersKt.debug(c.f10450e, "service disconnected - app discovery service");
    }
}
