package p8;

import android.content.Context;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceComponentEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.plugin.HPlugInAutoBackup;
import com.honeyspace.sdk.IconStyleCreator;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.apptray.AppsListPlugin;
import com.sec.android.app.launcher.plugins.apptray.AppsPageLoopingPlugin;
import com.sec.android.app.launcher.plugins.apptray.BackgroundDimControlPlugin;
import com.sec.android.app.launcher.plugins.home.BlurSettingPlugin;
import com.sec.android.app.launcher.plugins.icon.IconSettingProviderPlugin;
import com.sec.android.app.launcher.plugins.model.BackupLayout;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.HashMap;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class w extends y implements LogTag {

    @Inject
    public q8.g honeySpaceComponentManager;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HPlugInAutoBackup f19889j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final IconStyleCreator f19890k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f19891l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final d f19892m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final e f19893n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final d f19894o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final d f19895p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final mm.j f19896q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final mm.j f19897r;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public w(@ApplicationContext Context context, HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager, HPlugInAutoBackup hPlugInAutoBackup, IconStyleCreator iconStyleCreator) {
        super(honeyGeneratedComponentManager);
        gi.k.m(context, "context");
        gi.k.m(honeyGeneratedComponentManager, "generatedComponentManager");
        gi.k.m(hPlugInAutoBackup, "autoBackup");
        gi.k.m(iconStyleCreator, "iconStyleCreator");
        this.f19889j = hPlugInAutoBackup;
        this.f19890k = iconStyleCreator;
        this.f19891l = "HPluginCommonController";
        int i6 = 0;
        this.f19892m = new d(this, i6);
        this.f19893n = new e(i6, this, context);
        this.f19894o = new d(this, 1);
        this.f19895p = new d(this, 2);
        this.f19896q = gi.k.G(new t(context, this, i6, honeyGeneratedComponentManager));
        this.f19897r = gi.k.G(new g1.y(20, this));
    }

    public static final HoneyDataSource f(w wVar) {
        return ((HoneySpaceComponentEntryPoint) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(wVar.g(), 0, 1, null), HoneySpaceComponentEntryPoint.class)).getHoneyDataSource();
    }

    @Override // p8.y
    public final void d(Plugin plugin) {
        Object objN;
        gi.k.m(plugin, "plugin");
        super.d(plugin);
        boolean z2 = plugin instanceof AppsPageLoopingPlugin;
        HashMap map = this.f19902i;
        if (z2) {
            map.put(0, new x(plugin));
            ((AppsPageLoopingPlugin) plugin).setup(this.f19892m);
            return;
        }
        if (plugin instanceof AppsListPlugin) {
            map.put(5, new x(plugin));
            ((AppsListPlugin) plugin).setupCustomAppList(this.f19893n);
            return;
        }
        int i6 = 1;
        if (plugin instanceof IconSettingProviderPlugin) {
            map.put(1, new x(plugin));
            m mVar = (m) this.f19897r.getValue();
            try {
                ((IconSettingProviderPlugin) plugin).setUpLabelSettingCallback(mVar.f19821o);
                objN = Integer.valueOf(((IconSettingProviderPlugin) plugin).setup(mVar.f19823q, mVar.f19824r, mVar.f19822p, new z4.a(i6, this)));
            } catch (Throwable th2) {
                objN = uh.a.n(th2);
            }
            if (mm.h.a(objN) != null) {
                LogTagBuildersKt.warn(mVar, "icon plugin version mismatching");
                return;
            }
            return;
        }
        if (plugin instanceof BackgroundDimControlPlugin) {
            map.put(2, new x(plugin));
            ((BackgroundDimControlPlugin) plugin).setup(this.f19894o);
            return;
        }
        if (plugin instanceof BlurSettingPlugin) {
            map.put(3, new x(plugin));
            BlurSettingPlugin blurSettingPlugin = (BlurSettingPlugin) plugin;
            Rune.Companion companion = Rune.Companion;
            blurSettingPlugin.setup(this.f19895p, companion.getSUPPORT_REALTIME_BLUR() || companion.getSUPPORT_CAPTURED_BLUR());
            return;
        }
        if (plugin instanceof BackupLayout) {
            map.put(4, new x(plugin));
            j jVar = (j) this.f19896q.getValue();
            ((BackupLayout) plugin).setup(jVar.f19798l, jVar.f19799m, jVar.f19801o, false);
        }
    }

    @Override // p8.y
    public final void e(Plugin plugin) {
        gi.k.m(plugin, "plugin");
        boolean z2 = plugin instanceof AppsPageLoopingPlugin;
        HashMap map = this.f19902i;
        if (z2) {
            map.remove(0);
        } else if (plugin instanceof AppsListPlugin) {
            map.remove(5);
        } else if (plugin instanceof IconSettingProviderPlugin) {
            map.remove(1);
        } else if (plugin instanceof BackgroundDimControlPlugin) {
            map.remove(2);
        } else if (plugin instanceof BackupLayout) {
            map.remove(4);
        }
        super.e(plugin);
    }

    public final q8.g g() {
        q8.g gVar = this.honeySpaceComponentManager;
        if (gVar != null) {
            return gVar;
        }
        gi.k.Z("honeySpaceComponentManager");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f19891l;
    }
}
