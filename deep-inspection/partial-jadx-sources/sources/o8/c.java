package o8;

import android.content.Context;
import android.os.HandlerThread;
import android.os.Looper;
import com.honeyspace.common.R;
import com.sec.android.app.launcher.plugins.PluginEnabler;
import com.sec.android.app.launcher.plugins.PluginInitializer;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class c implements PluginInitializer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Looper f18612a;

    @Inject
    public c() {
    }

    @Override // com.sec.android.app.launcher.plugins.PluginInitializer
    public final String[] getAllowlistedPlugins(Context context) {
        return context.getResources().getStringArray(R.array.config_pluginAllowlist);
    }

    @Override // com.sec.android.app.launcher.plugins.PluginInitializer
    public final Looper getBgLooper() {
        Looper looper = this.f18612a;
        if (looper != null) {
            return looper;
        }
        HandlerThread handlerThread = new HandlerThread("HPluginInitializerImpl");
        handlerThread.start();
        Looper looper2 = handlerThread.getLooper();
        this.f18612a = looper2;
        return looper2;
    }

    @Override // com.sec.android.app.launcher.plugins.PluginInitializer
    public final String[] getPermissionAllowlistedPlugins(Context context) {
        return context.getResources().getStringArray(R.array.config_pluginPermissionAllowlist);
    }

    @Override // com.sec.android.app.launcher.plugins.PluginInitializer
    public final PluginEnabler getPluginEnabler(Context context) {
        return new s5.d(context, 1);
    }

    @Override // com.sec.android.app.launcher.plugins.PluginInitializer
    public final void handleWtfs() {
    }

    @Override // com.sec.android.app.launcher.plugins.PluginInitializer
    public final void onPluginManagerInit() {
    }
}
