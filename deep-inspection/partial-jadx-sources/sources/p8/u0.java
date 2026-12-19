package p8;

import android.content.Context;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.finderaccess.FinderAccessPlugin;
import com.sec.android.app.launcher.plugins.home.ExpandableHomeGrid;
import com.sec.android.app.launcher.plugins.home.ExpandableHotseat;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.HashMap;
import java.util.concurrent.CancellationException;
import java.util.function.Consumer;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class u0 extends y implements LogTag {

    @Inject
    public CommonSettingsDataSource commonSettingsDataSource;

    @Inject
    public DeviceStatusSource deviceStatusSource;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneyGeneratedComponentManager f19876j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Context f19877k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f19878l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Job f19879m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Job f19880n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Job f19881o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Consumer f19882p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final j0 f19883q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final j0 f19884r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final k0 f19885s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public u0(HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager, @ApplicationContext Context context) {
        super(honeyGeneratedComponentManager);
        gi.k.m(honeyGeneratedComponentManager, "generatedComponentManager");
        gi.k.m(context, "context");
        this.f19876j = honeyGeneratedComponentManager;
        this.f19877k = context;
        this.f19878l = "HPluginHomeScreenController";
        int i6 = 0;
        this.f19883q = new j0(this, i6);
        this.f19884r = new j0(this, 1);
        this.f19885s = new k0(i6, this);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v0, types: [kotlin.coroutines.Continuation] */
    /* JADX WARN: Type inference failed for: r2v2, types: [kotlinx.coroutines.Job] */
    /* JADX WARN: Type inference failed for: r2v4 */
    /* JADX WARN: Type inference failed for: r2v5 */
    /* JADX WARN: Type inference failed for: r2v6 */
    @Override // p8.y
    public final void d(Plugin plugin) {
        Flow flowDrop;
        Flow flowOnEach;
        gi.k.m(plugin, "plugin");
        LogTagBuildersKt.info(this, "plugin onPluginConnected = " + plugin);
        super.d(plugin);
        boolean z2 = plugin instanceof ExpandableHomeGrid;
        HashMap map = this.f19902i;
        ?? LaunchIn = 0;
        LaunchIn = 0;
        LaunchIn = 0;
        int i6 = 1;
        if (!z2) {
            if (plugin instanceof ExpandableHotseat) {
                map.put(1, new x(plugin));
                ((ExpandableHotseat) plugin).setup(this.f19884r);
                return;
            } else {
                if (plugin instanceof FinderAccessPlugin) {
                    map.put(2, new x(plugin));
                    FinderAccessPlugin finderAccessPlugin = (FinderAccessPlugin) plugin;
                    finderAccessPlugin.onExpandPanelSettingChanged(f().getShowNotificationPanel().getValue().booleanValue());
                    finderAccessPlugin.setup(this.f19885s, true);
                    CoroutineScope coroutineScope = this.f19901h;
                    if (coroutineScope != null) {
                        this.f19881o = FlowKt.launchIn(FlowKt.onEach(FlowKt.drop(f().getShowNotificationPanel(), 1), new t0(this, null)), coroutineScope);
                        return;
                    }
                    return;
                }
                return;
            }
        }
        boolean z3 = false;
        map.put(0, new x(plugin));
        ExpandableHomeGrid expandableHomeGrid = (ExpandableHomeGrid) plugin;
        expandableHomeGrid.setup(this.f19883q);
        StateFlow<Boolean> coverMainSync = f().getCoverMainSync();
        if (coverMainSync != null && coverMainSync.getValue().booleanValue()) {
            z3 = true;
        }
        if (z3) {
            expandableHomeGrid.disablePreference();
        }
        CoroutineScope coroutineScope2 = this.f19901h;
        if (coroutineScope2 != null) {
            PreferenceDataSource preferenceDataSourceC = c();
            this.f19879m = FlowKt.launchIn(FlowKt.flowCombine(FlowKt.drop(preferenceDataSourceC.getWorkspaceCellX(), 1), preferenceDataSourceC.getWorkspaceCellY(), new b(this, LaunchIn, i6)), coroutineScope2);
            StateFlow<Boolean> coverMainSync2 = f().getCoverMainSync();
            if (coverMainSync2 != null && (flowDrop = FlowKt.drop(coverMainSync2, 1)) != null && (flowOnEach = FlowKt.onEach(flowDrop, new s0(this, null))) != null) {
                LaunchIn = FlowKt.launchIn(flowOnEach, coroutineScope2);
            }
            this.f19880n = LaunchIn;
        }
    }

    @Override // p8.y
    public final void e(Plugin plugin) {
        gi.k.m(plugin, "plugin");
        LogTagBuildersKt.info(this, "plugin onPluginDisconnected = " + plugin);
        boolean z2 = plugin instanceof ExpandableHomeGrid;
        HashMap map = this.f19902i;
        if (z2) {
            map.remove(0);
            Job job = this.f19879m;
            if (job != null) {
                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
            }
            this.f19879m = null;
            Job job2 = this.f19880n;
            if (job2 != null) {
                Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
            }
            this.f19880n = null;
        } else if (plugin instanceof ExpandableHotseat) {
            map.remove(1);
        } else if (plugin instanceof FinderAccessPlugin) {
            map.remove(2);
            Job job3 = this.f19881o;
            if (job3 != null) {
                Job.DefaultImpls.cancel$default(job3, (CancellationException) null, 1, (Object) null);
            }
            this.f19881o = null;
        }
        super.e(plugin);
    }

    public final CommonSettingsDataSource f() {
        CommonSettingsDataSource commonSettingsDataSource = this.commonSettingsDataSource;
        if (commonSettingsDataSource != null) {
            return commonSettingsDataSource;
        }
        gi.k.Z("commonSettingsDataSource");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f19878l;
    }
}
