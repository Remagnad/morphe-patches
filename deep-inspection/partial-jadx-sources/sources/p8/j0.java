package p8;

import android.content.Context;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.performance.PerformancePolicy;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.home.ExpandableHomeGrid;
import com.sec.android.app.launcher.plugins.home.ExpandableHotseat;
import java.util.function.Consumer;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class j0 implements Consumer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f19802a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ u0 f19803b;

    public /* synthetic */ j0(u0 u0Var, int i6) {
        this.f19802a = i6;
        this.f19803b = u0Var;
    }

    @Override // java.util.function.Consumer
    public final void accept(Object obj) {
        int i6 = this.f19802a;
        u0 u0Var = this.f19803b;
        switch (i6) {
            case 0:
                Boolean bool = (Boolean) obj;
                gi.k.m(u0Var, "this$0");
                LogTagBuildersKt.info(u0Var, "ExpandableHomeGrid  " + bool);
                Consumer consumer = u0Var.f19882p;
                if (consumer != null) {
                    consumer.accept(bool);
                }
                gi.k.l(bool, PerformancePolicy.ENABLED);
                if (!bool.booleanValue()) {
                    PreferenceDataSource preferenceDataSourceC = u0Var.c();
                    if (preferenceDataSourceC.getHomeUp().getWorkspaceGrid().getValue().getDisableWidgetResize()) {
                        BuildersKt__Builders_commonKt.launch$default(u0Var.a(), null, null, new o0(u0Var, preferenceDataSourceC, null), 3, null);
                    }
                } else {
                    x xVar = (x) u0Var.f19902i.get(0);
                    if (xVar != null) {
                        Plugin plugin = xVar.f19899b;
                        ExpandableHomeGrid expandableHomeGrid = plugin instanceof ExpandableHomeGrid ? (ExpandableHomeGrid) plugin : null;
                        if (expandableHomeGrid != null) {
                            int homeNumColumns = expandableHomeGrid.getHomeNumColumns();
                            int homeNumRows = expandableHomeGrid.getHomeNumRows();
                            boolean z2 = !expandableHomeGrid.isWidgetResize();
                            StringBuilder sbS = android.support.v4.media.e.s("homeNumColumns=", homeNumColumns, " homeNumRows=", homeNumRows, " disableWidgetResize=");
                            sbS.append(z2);
                            LogTagBuildersKt.info(u0Var, sbS.toString());
                            PreferenceDataSource preferenceDataSourceC2 = u0Var.c();
                            if (!xVar.f19898a || expandableHomeGrid.getHomeNumColumns() == 0 || expandableHomeGrid.getHomeNumRows() == 0) {
                                xVar.f19898a = true;
                                expandableHomeGrid.setCurrentHomeGrid(preferenceDataSourceC2.getWorkspaceCellX().getValue().intValue(), preferenceDataSourceC2.getWorkspaceCellY().getValue().intValue());
                                expandableHomeGrid.setCurrentWidgetResize(!preferenceDataSourceC2.getHomeUp().getWorkspaceGrid().getValue().getDisableWidgetResize());
                            } else if (preferenceDataSourceC2.getWorkspaceCellX().getValue().intValue() == expandableHomeGrid.getHomeNumColumns() && preferenceDataSourceC2.getWorkspaceCellY().getValue().intValue() == expandableHomeGrid.getHomeNumRows() && preferenceDataSourceC2.getHomeUp().getWorkspaceGrid().getValue().getDisableWidgetResize() == (true ^ expandableHomeGrid.isWidgetResize())) {
                                LogTagBuildersKt.info(u0Var, "home grid is same");
                            } else {
                                CoroutineScope coroutineScope = u0Var.f19901h;
                                if (coroutineScope != null) {
                                    BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new n0(expandableHomeGrid, u0Var, preferenceDataSourceC2, null), 3, null);
                                }
                            }
                        }
                    }
                }
                break;
            default:
                Boolean bool2 = (Boolean) obj;
                gi.k.m(u0Var, "this$0");
                LogTagBuildersKt.info(u0Var, "ExpandableHotseat  " + bool2);
                gi.k.l(bool2, PerformancePolicy.ENABLED);
                boolean zBooleanValue = bool2.booleanValue();
                Context context = u0Var.f19877k;
                if (!zBooleanValue) {
                    PreferenceDataSource preferenceDataSourceC3 = u0Var.c();
                    if (!BnrUtils.INSTANCE.isFirstRestore(context)) {
                        BuildersKt__Builders_commonKt.launch$default(u0Var.a(), null, null, new r0(u0Var, preferenceDataSourceC3, null), 3, null);
                    } else {
                        LogTagBuildersKt.info(u0Var, "first restore is running");
                    }
                } else {
                    x xVar2 = (x) u0Var.f19902i.get(1);
                    if (xVar2 != null) {
                        Plugin plugin2 = xVar2.f19899b;
                        ExpandableHotseat expandableHotseat = plugin2 instanceof ExpandableHotseat ? (ExpandableHotseat) plugin2 : null;
                        if (expandableHotseat != null) {
                            PreferenceDataSource preferenceDataSourceC4 = u0Var.c();
                            if (BnrUtils.INSTANCE.isFirstRestore(context)) {
                                LogTagBuildersKt.info(u0Var, "first restore is running");
                            } else if (!(expandableHotseat.getHotseastCount() >= preferenceDataSourceC4.getHomeUp().getDeviceDefaultHotseatCount())) {
                                LogTagBuildersKt.info(u0Var, "init invalid hotseatCount=" + preferenceDataSourceC4.getHomeUp().getDeviceDefaultHotseatCount());
                                expandableHotseat.setCurrentHotseatCount(preferenceDataSourceC4.getHomeUp().getDeviceDefaultHotseatCount());
                                CoroutineScope coroutineScope2 = u0Var.f19901h;
                                if (coroutineScope2 != null) {
                                    BuildersKt__Builders_commonKt.launch$default(coroutineScope2, null, null, new q0(preferenceDataSourceC4, null), 3, null);
                                }
                            } else {
                                LogTagBuildersKt.info(u0Var, "init valid hotseatCount=" + expandableHotseat.getHotseastCount());
                                CoroutineScope coroutineScope3 = u0Var.f19901h;
                                if (coroutineScope3 != null) {
                                    BuildersKt__Builders_commonKt.launch$default(coroutineScope3, null, null, new p0(preferenceDataSourceC4, expandableHotseat, null), 3, null);
                                }
                            }
                        }
                    }
                }
                break;
        }
    }
}
