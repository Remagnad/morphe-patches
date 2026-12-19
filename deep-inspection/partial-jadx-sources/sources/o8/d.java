package o8;

import android.content.Context;
import com.honeyspace.common.plugin.HPluginManager;
import com.sec.android.app.launcher.plugins.PluginListener;
import com.sec.android.app.launcher.plugins.PluginManagerImpl;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class d implements HPluginManager {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final PluginManagerImpl f18613a;

    @Inject
    public d(@ApplicationContext Context context, c cVar) {
        k.m(context, "context");
        k.m(cVar, "pluginInitializer");
        this.f18613a = new PluginManagerImpl(context, cVar);
        new s5.d(context, 1);
    }

    @Override // com.honeyspace.common.plugin.HPluginManager
    public final void addPluginListener(PluginListener pluginListener, Class cls, boolean z2) {
        PluginManagerImpl pluginManagerImpl = this.f18613a;
        if (pluginManagerImpl != null) {
            pluginManagerImpl.addPluginListener(pluginListener, (Class<?>) cls, z2);
        }
    }

    @Override // com.honeyspace.common.plugin.HPluginManager
    public final void removePluginListener(Class cls) {
        PluginManagerImpl pluginManagerImpl = this.f18613a;
        if (pluginManagerImpl != null) {
            pluginManagerImpl.removePluginListener(cls);
        }
    }
}
