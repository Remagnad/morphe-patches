package ja;

import android.content.Context;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.plugin.HPluginManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.PluginListener;
import com.sec.android.app.launcher.plugins.Rune;
import com.sec.android.app.launcher.plugins.monetize.Monetize;
import gi.k;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class d implements PluginListener, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySharedData f15159e;

    @Inject
    public GlobalSettingsDataSource globalSettingsDataSource;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineScope f15160h;

    @Inject
    public HPluginManager hPluginManager;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f15161i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Monetize f15162j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final a f15163k;

    @Inject
    public d(Context context, HoneySharedData honeySharedData, CoroutineScope coroutineScope) {
        k.m(context, "context");
        k.m(honeySharedData, "honeySharedData");
        k.m(coroutineScope, "spaceScope");
        this.f15159e = honeySharedData;
        this.f15160h = coroutineScope;
        this.f15161i = "MonetizePluginListener";
        this.f15163k = new a(this);
    }

    public final boolean a() {
        GlobalSettingsDataSource globalSettingsDataSource = this.globalSettingsDataSource;
        if (globalSettingsDataSource != null) {
            Integer num = (Integer) globalSettingsDataSource.get(CommonSettingsDataSource.Constants.INSTANCE.getKEY_DISCOVER_STATUS_SETTING()).getValue();
            return num == null || num.intValue() != 0;
        }
        k.Z("globalSettingsDataSource");
        throw null;
    }

    public final void b(boolean z2) {
        if (this.f15162j == null && Rune.APPS_SUPPORT_DISCOVER_TAB) {
            if (z2) {
                HPluginManager hPluginManager = this.hPluginManager;
                if (hPluginManager != null) {
                    hPluginManager.addPluginListener(this, Monetize.class, true);
                    return;
                } else {
                    k.Z("hPluginManager");
                    throw null;
                }
            }
            HPluginManager hPluginManager2 = this.hPluginManager;
            if (hPluginManager2 != null) {
                hPluginManager2.removePluginListener(Monetize.class);
            } else {
                k.Z("hPluginManager");
                throw null;
            }
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f15161i;
    }

    @Override // com.sec.android.app.launcher.plugins.PluginListener
    public final void onPluginConnected(Plugin plugin, Context context) {
        Monetize monetize = (Monetize) plugin;
        if (Rune.APPS_SUPPORT_DISCOVER_TAB && a()) {
            LogTagBuildersKt.info(this, "onPluginConnected() plugin: " + monetize);
            BuildersKt__Builders_commonKt.launch$default(this.f15160h, null, null, new c(this, true, null), 3, null);
            this.f15162j = monetize;
            if (monetize != null) {
                monetize.setPluginCallback(this.f15163k);
            }
        }
    }

    @Override // com.sec.android.app.launcher.plugins.PluginListener
    public final void onPluginDisconnected(Plugin plugin) {
        Monetize monetize = (Monetize) plugin;
        super.onPluginDisconnected(monetize);
        if (monetize != null) {
            monetize.onListenerDisconnected(a());
        }
        BuildersKt__Builders_commonKt.launch$default(this.f15160h, null, null, new c(this, false, null), 3, null);
        if (monetize != null) {
            monetize.setPluginCallback(null);
        }
        this.f15162j = null;
    }
}
