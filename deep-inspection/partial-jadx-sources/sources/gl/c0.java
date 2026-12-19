package gl;

import android.app.Application;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.sec.android.app.launcher.LauncherApplication;
import dagger.hilt.android.internal.managers.ApplicationComponentManager;
import dagger.hilt.internal.GeneratedComponentManager;
import dagger.hilt.internal.GeneratedComponentManagerHolder;
import dagger.hilt.internal.UnsafeCasts;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c0 extends Application implements GeneratedComponentManagerHolder {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f12270e = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ApplicationComponentManager f12271h = new ApplicationComponentManager(new r6.c(11, this));

    @Override // dagger.hilt.internal.GeneratedComponentManagerHolder
    public final GeneratedComponentManager componentManager() {
        return this.f12271h;
    }

    @Override // dagger.hilt.internal.GeneratedComponentManager
    public final Object generatedComponent() {
        return this.f12271h.generatedComponent();
    }

    @Override // android.app.Application
    public void onCreate() {
        if (!this.f12270e) {
            this.f12270e = true;
            i0 i0Var = (i0) generatedComponent();
            LauncherApplication launcherApplication = (LauncherApplication) UnsafeCasts.unsafeCast(this);
            t tVar = (t) i0Var;
            launcherApplication.deviceStatusSource = (DeviceStatusSource) tVar.w.get();
            launcherApplication.scope = (CoroutineScope) tVar.f12498l.get();
            launcherApplication.userUnlockSource = tVar.q0();
        }
        super.onCreate();
    }
}
