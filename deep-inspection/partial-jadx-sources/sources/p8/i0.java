package p8;

import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.folder.FolderFlexibleGrid;
import com.sec.android.app.launcher.plugins.folder.FolderLayoutInfo;
import com.sec.android.app.launcher.plugins.folder.FolderSettingPlugin;
import java.util.HashMap;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class i0 extends y implements LogTag {

    @Inject
    public CommonSettingsDataSource commonSettingsDataSource;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f19789j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final z f19790k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final z f19791l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final z f19792m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public i0(HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager) {
        super(honeyGeneratedComponentManager);
        gi.k.m(honeyGeneratedComponentManager, "generatedComponentManager");
        this.f19789j = "HPluginFolderController";
        this.f19790k = new z(this, 0);
        this.f19791l = new z(this, 1);
        this.f19792m = new z(this, 2);
    }

    @Override // p8.y
    public final void d(Plugin plugin) {
        gi.k.m(plugin, "plugin");
        super.d(plugin);
        LogTagBuildersKt.info(this, "onPluginConnected : " + plugin);
        boolean z2 = plugin instanceof FolderFlexibleGrid;
        HashMap map = this.f19902i;
        if (!z2) {
            if (plugin instanceof FolderLayoutInfo) {
                map.put(1, new x(plugin));
                ((FolderLayoutInfo) plugin).setup(this.f19791l, new f0());
                return;
            } else {
                if (plugin instanceof FolderSettingPlugin) {
                    map.put(2, new x(plugin));
                    ((FolderSettingPlugin) plugin).setup(this.f19792m);
                    return;
                }
                return;
            }
        }
        boolean z3 = false;
        map.put(0, new x(plugin));
        FolderFlexibleGrid folderFlexibleGrid = (FolderFlexibleGrid) plugin;
        folderFlexibleGrid.setup(this.f19790k);
        CommonSettingsDataSource commonSettingsDataSource = this.commonSettingsDataSource;
        if (commonSettingsDataSource == null) {
            gi.k.Z("commonSettingsDataSource");
            throw null;
        }
        StateFlow<Boolean> coverMainSync = commonSettingsDataSource.getCoverMainSync();
        if (coverMainSync != null && !coverMainSync.getValue().booleanValue()) {
            z3 = true;
        }
        folderFlexibleGrid.setEnabled(z3);
        CoroutineScope coroutineScope = this.f19901h;
        if (coroutineScope != null) {
            PreferenceDataSource preferenceDataSourceC = c();
            folderFlexibleGrid.setCurrentFolderGrid(preferenceDataSourceC.getFolderGrid().getValue().x, preferenceDataSourceC.getFolderGrid().getValue().y);
            FlowKt.launchIn(FlowKt.onEach(FlowKt.drop(preferenceDataSourceC.getFolderGrid(), 1), new e0(this, null)), coroutineScope);
        }
    }

    @Override // p8.y
    public final void e(Plugin plugin) {
        gi.k.m(plugin, "plugin");
        super.e(plugin);
        LogTagBuildersKt.info(this, "onPluginDisconnected : " + plugin);
        boolean z2 = plugin instanceof FolderFlexibleGrid;
        HashMap map = this.f19902i;
        if (z2) {
            map.remove(0);
        } else if (plugin instanceof FolderLayoutInfo) {
            map.remove(1);
        } else if (plugin instanceof FolderSettingPlugin) {
            map.remove(2);
        }
    }

    public final void f(int i6) {
        CoroutineScope coroutineScope = this.f19901h;
        if (coroutineScope != null) {
            BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new c0(this, i6, null), 3, null);
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f19789j;
    }
}
