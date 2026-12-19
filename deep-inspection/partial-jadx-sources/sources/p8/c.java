package p8;

import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.apptray.ExpandableAppsGrid;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class c extends y implements LogTag {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f19761j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final com.android.systemui.shared.condition.d f19762k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public c(HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager) {
        super(honeyGeneratedComponentManager);
        gi.k.m(honeyGeneratedComponentManager, "generatedComponentManager");
        this.f19761j = "HPluginAppScreenController";
        this.f19762k = new com.android.systemui.shared.condition.d(3, this);
    }

    @Override // p8.y
    public final void d(Plugin plugin) {
        gi.k.m(plugin, "plugin");
        super.d(plugin);
        if (plugin instanceof ExpandableAppsGrid) {
            this.f19902i.put(1, new x(plugin));
            ((ExpandableAppsGrid) plugin).setup(this.f19762k);
            CoroutineScope coroutineScope = this.f19901h;
            if (coroutineScope != null) {
                PreferenceDataSource preferenceDataSourceC = c();
                FlowKt.launchIn(FlowKt.flowCombine(FlowKt.drop(preferenceDataSourceC.getApplistCellX(), 1), preferenceDataSourceC.getApplistCellY(), new b(this, null, 0)), coroutineScope);
            }
        }
    }

    @Override // p8.y
    public final void e(Plugin plugin) {
        gi.k.m(plugin, "plugin");
        if (plugin instanceof ExpandableAppsGrid) {
            this.f19902i.remove(1);
        }
        super.e(plugin);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f19761j;
    }
}
