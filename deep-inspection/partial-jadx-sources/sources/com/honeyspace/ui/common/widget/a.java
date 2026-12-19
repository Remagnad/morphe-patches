package com.honeyspace.ui.common.widget;

import ac.i;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Bundle;
import android.os.SystemClock;
import androidx.lifecycle.ViewModelKt;
import androidx.preference.Preference;
import androidx.recyclerview.widget.RecyclerView;
import bb.g;
import com.android.systemui.shared.launcher.AssistUtilsCompat;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.performance.JankWrapper;
import com.honeyspace.recents.OverviewEventHandler;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.sdk.systemui.SystemUiProxy;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistFastRecyclerView;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.honeyspace.ui.honeypots.homescreen.droptargetbar.CancelDropTargetBar;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarKeyButtonView;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import com.samsung.app.honeyspace.edge.CocktailBarPermissionActivity;
import com.samsung.app.honeyspace.edge.appsedge.common.ui.IconViewContainer;
import com.samsung.app.honeyspace.edge.appsedge.ui.setting.viewmodel.AvailableListViewModel;
import com.samsung.app.honeyspace.edge.cocktailsettings.EdgePanels;
import com.samsung.app.honeyspace.edge.cocktailsettings.fragment.EdgeScreenSettingsMainFragment;
import com.samsung.app.honeyspace.edge.cocktailsettings.search.PanelSearchActivity;
import com.samsung.app.honeyspace.edge.settings.CocktailBarUiControllerProvider;
import com.sec.android.app.launcher.R;
import fd.v0;
import gi.k;
import hj.c0;
import ie.f;
import ie.j0;
import ie.q1;
import ie.u;
import ie.x;
import java.lang.ref.WeakReference;
import java.util.concurrent.CancellationException;
import ka.y1;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import ma.c1;
import sj.o;
import xd.l;
import xd.m;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class a implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6576e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f6577h;

    public /* synthetic */ a(int i6, Object obj) {
        this.f6576e = i6;
        this.f6577h = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f6576e;
        Object obj = this.f6577h;
        switch (i6) {
            case 0:
                CheckLongPressHelper.postCheckForLongPress$lambda$0((CheckLongPressHelper) obj);
                return;
            case 1:
                y1 y1Var = (y1) obj;
                k.m(y1Var, "this$0");
                ApplistViewModel applistViewModelH = y1Var.h();
                synchronized (applistViewModelH.S1) {
                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(applistViewModelH), null, null, new c1(applistViewModelH, null), 3, null);
                }
                return;
            case 2:
                ApplistFastRecyclerView applistFastRecyclerView = (ApplistFastRecyclerView) obj;
                k.m(applistFastRecyclerView, "$this_run");
                applistFastRecyclerView.snapToPage(applistFastRecyclerView.getChildCount() - 1);
                return;
            case 3:
                ta.c cVar = (ta.c) obj;
                int i10 = ta.c.f22943n;
                k.m(cVar, "this$0");
                HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(cVar.f22946i, cVar.d(), 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
                return;
            case 4:
                g gVar = (g) obj;
                k.m(gVar, "$it");
                gVar.f3688e.setContentDescription();
                return;
            case 5:
                CancelDropTargetBar cancelDropTargetBar = (CancelDropTargetBar) obj;
                int i11 = CancelDropTargetBar.f6880m;
                k.m(cancelDropTargetBar, "this$0");
                if (cancelDropTargetBar.getAlpha() < 0.01f && cancelDropTargetBar.getVisibility() != 4) {
                    cancelDropTargetBar.setVisibility(4);
                    return;
                }
                if (cancelDropTargetBar.getAlpha() <= 0.01f || cancelDropTargetBar.getVisibility() == 0) {
                    return;
                }
                int descendantFocusability = cancelDropTargetBar.getDescendantFocusability();
                cancelDropTargetBar.setDescendantFocusability(393216);
                cancelDropTargetBar.setVisibility(0);
                cancelDropTargetBar.setDescendantFocusability(descendantFocusability);
                return;
            case 6:
                i iVar = (i) obj;
                int i12 = i.f368r;
                k.m(iVar, "this$0");
                HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(iVar.f372j, iVar.d(), 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
                return;
            case 7:
                v0 v0Var = (v0) obj;
                if (v0Var.f11151s != null) {
                    LogTagBuildersKt.info(v0Var, "exitStackedWidgetEdit itemId=" + v0Var.getHoneyData().getId());
                    v0Var.g();
                    v0Var.clearHoneys();
                    v0Var.i(HomeScreen.Normal.INSTANCE);
                    if (v0Var.e().r()) {
                        v0Var.e().v();
                        return;
                    } else {
                        v0Var.j();
                        return;
                    }
                }
                return;
            case 8:
                NavigationBarKeyButtonView navigationBarKeyButtonView = (NavigationBarKeyButtonView) obj;
                int i13 = NavigationBarKeyButtonView.f7212s;
                k.m(navigationBarKeyButtonView, "this$0");
                if (navigationBarKeyButtonView.isPressed()) {
                    navigationBarKeyButtonView.f7217k = true;
                    int i14 = navigationBarKeyButtonView.f7215i;
                    if (i14 != 0) {
                        navigationBarKeyButtonView.a(0, 128, i14, SystemClock.uptimeMillis());
                        if (navigationBarKeyButtonView.f7214h == 4) {
                            navigationBarKeyButtonView.getTaskbarNavButtonController().f25537b.notifyOnLongPressRecentsWithMultiStar();
                        }
                        navigationBarKeyButtonView.sendAccessibilityEvent(2);
                        return;
                    }
                    m taskbarNavButtonController = navigationBarKeyButtonView.getTaskbarNavButtonController();
                    int i15 = navigationBarKeyButtonView.f7214h;
                    SystemUiProxy systemUiProxy = taskbarNavButtonController.f25537b;
                    if (i15 != 1) {
                        if (i15 == 2) {
                            Bundle bundle = new Bundle();
                            bundle.putInt(AssistUtilsCompat.INVOCATION_TYPE_KEY, 5);
                            systemUiProxy.startAssistant(bundle);
                            return;
                        } else if (i15 != 4) {
                            if (i15 != 16) {
                                return;
                            }
                            systemUiProxy.notifyAccessibilityButtonLongClicked();
                            return;
                        }
                    }
                    taskbarNavButtonController.f25541f = i15 | taskbarNavButtonController.f25541f;
                    long jCurrentTimeMillis = System.currentTimeMillis();
                    if (taskbarNavButtonController.f25543h) {
                        long j10 = taskbarNavButtonController.f25542g;
                        if (j10 == 0) {
                            taskbarNavButtonController.f25542g = System.currentTimeMillis();
                            taskbarNavButtonController.f25544i = BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault()), null, null, new l(taskbarNavButtonController, null), 3, null);
                            return;
                        }
                        if (jCurrentTimeMillis - j10 > taskbarNavButtonController.f25538c) {
                            taskbarNavButtonController.f25541f = 0;
                            taskbarNavButtonController.f25542g = 0L;
                            return;
                        }
                        int i16 = taskbarNavButtonController.f25541f;
                        int i17 = taskbarNavButtonController.f25540e;
                        if ((i16 & i17) == i17) {
                            systemUiProxy.stopScreenPinning();
                            Job job = taskbarNavButtonController.f25544i;
                            if (job != null) {
                                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                            }
                            taskbarNavButtonController.f25541f = 0;
                            taskbarNavButtonController.f25542g = 0L;
                            return;
                        }
                        return;
                    }
                    return;
                }
                return;
            case 9:
                f fVar = (f) obj;
                int i18 = f.f14344u;
                k.m(fVar, "this$0");
                TaskView nextTaskView = fVar.getNextTaskView();
                if (nextTaskView != null) {
                    nextTaskView.requestFocus();
                    return;
                }
                return;
            case 10:
                u uVar = (u) obj;
                k.m(uVar, "this$0");
                uVar.c().setValue(Boolean.TRUE);
                return;
            case 11:
                x xVar = (x) obj;
                int i19 = x.f14513z;
                k.m(xVar, "this$0");
                TaskView runningTaskView = xVar.getRunningTaskView();
                if (runningTaskView != null) {
                    runningTaskView.performClick();
                    return;
                }
                return;
            case 12:
                j0 j0Var = (j0) obj;
                int i20 = j0.A;
                k.m(j0Var, "this$0");
                TaskView runningTaskView2 = j0Var.getRunningTaskView();
                if (runningTaskView2 != null) {
                    runningTaskView2.performClick();
                    return;
                }
                return;
            case 13:
                q1 q1Var = (q1) obj;
                SettingsKey settingsKey = q1.F;
                k.m(q1Var, "this$0");
                f fVar2 = q1Var.B;
                if (fVar2 == null) {
                    k.Z("recentsView");
                    throw null;
                }
                fVar2.scrollToPosition(q1Var.g().Y);
                OverviewEventHandler overviewEventHandler = q1Var.f14439h;
                if (overviewEventHandler.getRequestFocus()) {
                    f fVar3 = q1Var.B;
                    if (fVar3 == null) {
                        k.Z("recentsView");
                        throw null;
                    }
                    if (fVar3.isInTouchMode()) {
                        f fVar4 = q1Var.B;
                        if (fVar4 == null) {
                            k.Z("recentsView");
                            throw null;
                        }
                        fVar4.requestFocusFromTouch();
                        overviewEventHandler.setRequestFocus(false);
                        return;
                    }
                    return;
                }
                return;
            case 14:
                if (((ne.c) obj).f18181m != 0) {
                    JankWrapper.INSTANCE.end(JankWrapper.CUJ.RECENTS_SCROLLING);
                    return;
                }
                return;
            case 15:
                pe.d dVar = (pe.d) obj;
                k.m(dVar, "this$0");
                ge.b.e(dVar.f19988e, dVar.f19989h, dVar.f19975i);
                return;
            case 16:
                RecyclerView recyclerView = (RecyclerView) obj;
                int i21 = q6.b.f20640l;
                k.m(recyclerView, "$rv");
                recyclerView.fling(0, 0);
                return;
            case 17:
                WorkspaceFastRecyclerView workspaceFastRecyclerView = (WorkspaceFastRecyclerView) obj;
                int i22 = WorkspaceFastRecyclerView.f7525r;
                k.m(workspaceFastRecyclerView, "this$0");
                HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(workspaceFastRecyclerView.getHoneyScreenManager(), HomeScreen.Normal.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
                return;
            case 18:
                WorkspaceViewModel workspaceViewModel = (WorkspaceViewModel) obj;
                k.m(workspaceViewModel, "this$0");
                int i23 = workspaceViewModel.O;
                mf.a aVar = mf.a.EXCEPT_DEFAULT;
                pf.m mVar = workspaceViewModel.Z1;
                WorkspaceViewModel.k(workspaceViewModel, i23, aVar, mVar.f20171c, workspaceViewModel.N1, mVar.f20173e, mVar.f20174f);
                return;
            case 19:
                vh.e eVar = ((vh.d) obj).f24565a;
                rh.a aVarX = hi.a.x((Context) ((WeakReference) eVar.f24570e.f587h).get(), eVar.f24566a);
                vh.b bVar = (vh.b) eVar.f24568c.f17989h;
                int i24 = vh.b.f24557e;
                bVar.postValue(aVarX);
                return;
            case 20:
                CocktailBarPermissionActivity cocktailBarPermissionActivity = (CocktailBarPermissionActivity) obj;
                int i25 = CocktailBarPermissionActivity.f7670j;
                cocktailBarPermissionActivity.finish();
                cocktailBarPermissionActivity.overridePendingTransition(0, 0);
                Intent intent = new Intent();
                intent.setAction("com.samsung.android.app.clipboardedge.action.ACTION_CLIPBOARD_EDGE_OPEN_PANEL");
                intent.setComponent(new ComponentName("com.samsung.android.app.clipboardedge", "com.samsung.android.app.clipboardedge.edgepanel.ClipboardEdgePanelProvider"));
                cocktailBarPermissionActivity.sendBroadcast(intent);
                return;
            case 21:
                zi.b bVar2 = (zi.b) obj;
                int i26 = zi.b.f26399p;
                k.m(bVar2, "this$0");
                gi.m mVar2 = bVar2.f26401n;
                mVar2.getClass();
                LogTagBuildersKt.info(mVar2, "showPanelView");
                mVar2.a("showPanelView");
                return;
            case 22:
                c0 c0Var = (c0) obj;
                int i27 = c0.B;
                k.m(c0Var, "this$0");
                IconViewContainer iconViewContainer = c0Var.f13711u;
                if (iconViewContainer != null) {
                    iconViewContainer.setWillNotDraw(true);
                    Bitmap bitmap = iconViewContainer.f7738h;
                    if (bitmap != null) {
                        bitmap.recycle();
                    }
                    iconViewContainer.f7738h = null;
                }
                IconViewContainer iconViewContainer2 = c0Var.f13711u;
                IconView iconView = iconViewContainer2 != null ? iconViewContainer2.getIconView() : null;
                if (iconView != null) {
                    iconView.setVisibility(0);
                }
                c0Var.f13711u = null;
                return;
            case 23:
                AvailableListViewModel availableListViewModel = (AvailableListViewModel) obj;
                k.m(availableListViewModel, "this$0");
                availableListViewModel.f7804y.setValue(Boolean.TRUE);
                a aVar2 = availableListViewModel.F;
                if (aVar2 != null) {
                    availableListViewModel.f7804y.setValue(Boolean.FALSE);
                    availableListViewModel.E.removeCallbacks(aVar2);
                    availableListViewModel.F = null;
                    return;
                }
                return;
            case 24:
                com.samsung.app.honeyspace.edge.backup.b.a((com.samsung.app.honeyspace.edge.backup.b) obj);
                return;
            case 25:
                ((EdgePanels) obj).f7846h.smoothScrollToPosition(0);
                return;
            case 26:
                EdgeScreenSettingsMainFragment edgeScreenSettingsMainFragment = (EdgeScreenSettingsMainFragment) obj;
                boolean zH = edgeScreenSettingsMainFragment.f7939y.h();
                i4.e.t("checkAppUpdate : needToCheckAppUpdate = ", zH, "Edge.EdgeScreenSettingsMainFragment");
                if (zH) {
                    edgeScreenSettingsMainFragment.f7939y.l(new r6.c(8, edgeScreenSettingsMainFragment));
                    return;
                }
                boolean zG = edgeScreenSettingsMainFragment.f7939y.g();
                Preference preference = edgeScreenSettingsMainFragment.C;
                if (preference != null) {
                    if (zG) {
                        preference.N = R.layout.settings_badge_layout;
                        return;
                    } else {
                        preference.N = 0;
                        return;
                    }
                }
                return;
            case 27:
                PanelSearchActivity panelSearchActivity = ((o) obj).f22600e;
                panelSearchActivity.getContentResolver().delete(sj.e.f22575a, " 1 ", null);
                boolean z2 = PanelSearchActivity.L;
                panelSearchActivity.k();
                return;
            case 28:
                ((hk.c) obj).onChange();
                return;
            default:
                Bundle bundle2 = (Bundle) obj;
                Uri uri = CocktailBarUiControllerProvider.f8063i;
                String string = bundle2 != null ? bundle2.getString("screen_state", "") : "";
                zj.a aVar3 = k9.a.f16197m;
                if (aVar3 == null) {
                    k9.a.u0("setScreenState");
                    return;
                } else {
                    aVar3.setScreenState(string);
                    return;
                }
        }
    }
}
