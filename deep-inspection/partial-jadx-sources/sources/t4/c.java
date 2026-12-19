package t4;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import com.android.launcher3.ForceLauncherRefreshReceiver;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.samsung.app.honeyspace.edge.appsedge.app.addpair.AppsEdgeAddPairReceiver;
import com.samsung.app.honeyspace.edge.appsedge.app.bnr.AppsEdgeBRReceiver;
import com.samsung.app.honeyspace.edge.appsedge.app.retail.AppsEdgeRetailResetReceiver;
import dagger.hilt.android.internal.managers.BroadcastReceiverComponentManager;
import dagger.hilt.internal.UnsafeCasts;
import gl.t;

/* JADX INFO: loaded from: classes.dex */
public abstract class c extends BroadcastReceiver {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22744e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public volatile boolean f22745h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Object f22746i;

    public c(int i6) {
        this.f22744e = i6;
        if (i6 == 1) {
            this.f22745h = false;
            this.f22746i = new Object();
        } else if (i6 == 2) {
            this.f22745h = false;
            this.f22746i = new Object();
        } else if (i6 != 3) {
            this.f22745h = false;
            this.f22746i = new Object();
        } else {
            this.f22745h = false;
            this.f22746i = new Object();
        }
    }

    public final void a(Context context) {
        switch (this.f22744e) {
            case 0:
                if (this.f22745h) {
                    return;
                }
                synchronized (this.f22746i) {
                    if (!this.f22745h) {
                        b bVar = (b) BroadcastReceiverComponentManager.generatedComponent(context);
                        ((ForceLauncherRefreshReceiver) UnsafeCasts.unsafeCast(this)).honeySpaceComponentManager = (q8.g) ((t) bVar).f12537v.get();
                        this.f22745h = true;
                    }
                    break;
                }
                return;
            case 1:
                if (this.f22745h) {
                    return;
                }
                synchronized (this.f22746i) {
                    if (!this.f22745h) {
                        ((t) ((ci.h) BroadcastReceiverComponentManager.generatedComponent(context))).o0((AppsEdgeAddPairReceiver) UnsafeCasts.unsafeCast(this));
                        this.f22745h = true;
                    }
                    break;
                }
                return;
            case 2:
                if (this.f22745h) {
                    return;
                }
                synchronized (this.f22746i) {
                    if (!this.f22745h) {
                        ((t) ((di.e) BroadcastReceiverComponentManager.generatedComponent(context))).p0((AppsEdgeBRReceiver) UnsafeCasts.unsafeCast(this));
                        this.f22745h = true;
                    }
                    break;
                }
                return;
            default:
                if (this.f22745h) {
                    return;
                }
                synchronized (this.f22746i) {
                    if (!this.f22745h) {
                        fi.b bVar2 = (fi.b) BroadcastReceiverComponentManager.generatedComponent(context);
                        AppsEdgeRetailResetReceiver appsEdgeRetailResetReceiver = (AppsEdgeRetailResetReceiver) UnsafeCasts.unsafeCast(this);
                        t tVar = (t) bVar2;
                        appsEdgeRetailResetReceiver.globalSettingsDataSource = (GlobalSettingsDataSource) tVar.f12522r.get();
                        appsEdgeRetailResetReceiver.preferencesHelper = (wi.a) tVar.W0.get();
                        this.f22745h = true;
                    }
                    break;
                }
                return;
        }
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        switch (this.f22744e) {
            case 0:
                a(context);
                break;
            case 1:
                a(context);
                break;
            case 2:
                a(context);
                break;
            default:
                a(context);
                break;
        }
    }
}
