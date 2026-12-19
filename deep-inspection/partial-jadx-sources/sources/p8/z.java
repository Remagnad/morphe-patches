package p8;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.performance.PerformancePolicy;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.folder.FolderFlexibleGrid;
import com.sec.android.app.launcher.plugins.folder.FolderLayoutInfo;
import com.sec.android.app.launcher.plugins.folder.FolderSettingPlugin;
import java.util.HashMap;
import java.util.function.Consumer;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class z implements Consumer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f19903a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ i0 f19904b;

    public /* synthetic */ z(i0 i0Var, int i6) {
        this.f19903a = i6;
        this.f19904b = i0Var;
    }

    @Override // java.util.function.Consumer
    public final void accept(Object obj) {
        CoroutineScope coroutineScope;
        CoroutineScope coroutineScope2;
        int i6 = this.f19903a;
        i0 i0Var = this.f19904b;
        switch (i6) {
            case 0:
                Boolean bool = (Boolean) obj;
                gi.k.m(i0Var, "this$0");
                HashMap map = i0Var.f19902i;
                LogTagBuildersKt.info(i0Var, "ExpandableFolderGrid  " + bool + " " + map.get(0));
                x xVar = (x) map.get(0);
                if (xVar != null) {
                    Plugin plugin = xVar.f19899b;
                    FolderFlexibleGrid folderFlexibleGrid = plugin instanceof FolderFlexibleGrid ? (FolderFlexibleGrid) plugin : null;
                    if (folderFlexibleGrid != null) {
                        int folderIconXSize = folderFlexibleGrid.getFolderIconXSize();
                        int folderContainerXSize = folderFlexibleGrid.getFolderContainerXSize();
                        int folderContainerYSize = folderFlexibleGrid.getFolderContainerYSize();
                        StringBuilder sbS = android.support.v4.media.e.s("container: $", folderContainerXSize, "x", folderContainerYSize, " icon:");
                        sbS.append(folderIconXSize);
                        LogTagBuildersKt.info(i0Var, sbS.toString());
                        gi.k.l(bool, PerformancePolicy.ENABLED);
                        if (!bool.booleanValue()) {
                            i0Var.f(3);
                        } else {
                            PreferenceDataSource preferenceDataSourceC = i0Var.c();
                            if (!xVar.f19898a) {
                                xVar.f19898a = true;
                                folderFlexibleGrid.setCurrentFolderGrid(preferenceDataSourceC.getFolderGrid().getValue().x, preferenceDataSourceC.getFolderGrid().getValue().y);
                            } else if ((preferenceDataSourceC.getFolderGrid().getValue().x != folderContainerXSize || preferenceDataSourceC.getFolderGrid().getValue().y != folderContainerYSize) && (coroutineScope2 = i0Var.f19901h) != null) {
                                BuildersKt__Builders_commonKt.launch$default(coroutineScope2, null, null, new b0(preferenceDataSourceC, folderContainerXSize, folderContainerYSize, null), 3, null);
                            }
                            if (preferenceDataSourceC.getHomeUp().getFolderIconGrid().getValue().getGridX() != folderIconXSize) {
                                i0Var.f(folderIconXSize);
                            }
                        }
                        break;
                    }
                }
                break;
            case 1:
                Boolean bool2 = (Boolean) obj;
                gi.k.m(i0Var, "this$0");
                LogTagBuildersKt.info(i0Var, "Popup Folder : " + bool2);
                x xVar2 = (x) i0Var.f19902i.get(1);
                Plugin plugin2 = xVar2 != null ? xVar2.f19899b : null;
                if ((plugin2 instanceof FolderLayoutInfo ? (FolderLayoutInfo) plugin2 : null) != null) {
                    CoroutineScope coroutineScope3 = i0Var.f19901h;
                    if ((coroutineScope3 != null ? BuildersKt__Builders_commonKt.launch$default(coroutineScope3, null, null, new g0(bool2, i0Var, null), 3, null) : null) != null) {
                    }
                }
                if (!bool2.booleanValue()) {
                    BuildersKt__Builders_commonKt.launch$default(i0Var.a(), null, null, new h0(bool2, i0Var, null), 3, null);
                }
                break;
            default:
                FolderSettingPlugin.FolderBgSetting folderBgSetting = (FolderSettingPlugin.FolderBgSetting) obj;
                gi.k.m(i0Var, "this$0");
                LogTagBuildersKt.info(i0Var, "Folder setting : " + folderBgSetting.bgColorEnabled() + " " + folderBgSetting.bgBlurEnabled());
                x xVar3 = (x) i0Var.f19902i.get(2);
                Plugin plugin3 = xVar3 != null ? xVar3.f19899b : null;
                if ((plugin3 instanceof FolderSettingPlugin ? (FolderSettingPlugin) plugin3 : null) != null && (coroutineScope = i0Var.f19901h) != null) {
                    BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new a0(folderBgSetting, i0Var, null), 3, null);
                    break;
                }
                break;
        }
    }
}
