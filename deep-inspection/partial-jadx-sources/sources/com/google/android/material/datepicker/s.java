package com.google.android.material.datepicker;

import android.view.View;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.ui.common.taskbar.TaskbarConstants;
import com.honeyspace.ui.honeypots.overlayapps.viewmodel.OverlayAppsViewModel;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import com.samsung.app.honeyspace.edge.fromrecent.viewmodel.FromRecentViewModel;
import java.util.Calendar;
import java.util.LinkedHashMap;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class s implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f5198e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f5199h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Object f5200i;

    public /* synthetic */ s(int i6, int i10, Object obj) {
        this.f5198e = i10;
        this.f5200i = obj;
        this.f5199h = i6;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i6 = this.f5198e;
        int i10 = this.f5199h;
        Object obj = this.f5200i;
        switch (i6) {
            case 0:
                u uVar = (u) obj;
                l lVarA = l.a(i10, uVar.f5202e.f5123j.f5179h);
                MaterialCalendar materialCalendar = uVar.f5202e;
                c cVar = materialCalendar.f5122i;
                l lVar = cVar.f5158e;
                Calendar calendar = lVar.f5178e;
                Calendar calendar2 = lVarA.f5178e;
                if (calendar2.compareTo(calendar) < 0) {
                    lVarA = lVar;
                } else {
                    l lVar2 = cVar.f5159h;
                    if (calendar2.compareTo(lVar2.f5178e) > 0) {
                        lVarA = lVar2;
                    }
                }
                materialCalendar.k(lVarA);
                materialCalendar.l(1);
                break;
            case 1:
                ((qa.a) obj)._internalCallbackOnClick(i10, view);
                break;
            case 2:
                ((ub.a) obj)._internalCallbackOnClick(i10, view);
                break;
            case 3:
                OverlayAppsViewModel overlayAppsViewModel = ((lc.d) ((nc.a) obj)).f16840k;
                if (overlayAppsViewModel != null) {
                    MutableStateFlow mutableStateFlow = overlayAppsViewModel.f7055o;
                    mutableStateFlow.setValue(Boolean.valueOf(!((Boolean) mutableStateFlow.getValue()).booleanValue()));
                }
                break;
            case 4:
                ((ed.c) obj)._internalCallbackOnClick(i10, view);
                break;
            case 5:
                TaskbarViewModel taskbarViewModel = ((ud.b) ((wd.a) obj)).f23799v;
                if (taskbarViewModel != null) {
                    taskbarViewModel.getClass();
                    gi.k.m(view, "view");
                    if (!taskbarViewModel.f().isDexSpace()) {
                        SALogging.insertEventLogDeX$default(taskbarViewModel.f7255l, taskbarViewModel.f7246e, "910", SALogging.Constants.Event.NEW_DEX_TAP_ALL_APPS_TASKBAR, 0L, null, null, 56, null);
                        taskbarViewModel.f7254k.taskbarPerformed();
                        OverlayAppsHelper.show$default(OverlayAppsHelper.INSTANCE, taskbarViewModel.f7246e, view, null, 0, 0, 20, null);
                    } else {
                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(taskbarViewModel), null, null, new zd.r(taskbarViewModel, view, null), 3, null);
                    }
                }
                break;
            case 6:
                de.n nVar = (de.n) ((he.a) obj);
                TaskListViewModel taskListViewModel = nVar.f8803i;
                ee.b bVar = nVar.f8802h;
                if (taskListViewModel != null) {
                    taskListViewModel.c(bVar, true);
                }
                break;
            case 7:
                ((nf.a) obj)._internalCallbackOnClick(i10, view);
                break;
            case 8:
                ej.b bVar2 = (ej.b) ((gj.a) obj);
                if (i10 == 1) {
                    AppsEdgeViewModel appsEdgeViewModel = bVar2.f9860s;
                    if (appsEdgeViewModel != null) {
                        appsEdgeViewModel.getClass();
                        gi.k.m(view, "view");
                        gi.m mVar = appsEdgeViewModel.f7771k;
                        mVar.getClass();
                        LogTagBuildersKt.info(mVar, TaskbarConstants.CLOSE_EDGE_PANEL);
                        mVar.a(TaskbarConstants.CLOSE_EDGE_PANEL);
                        int[] iArr = new int[2];
                        view.getLocationOnScreen(iArr);
                        appsEdgeViewModel.V = new p8.t(appsEdgeViewModel, view, 15, iArr);
                    }
                } else if (i10 == 2) {
                    AppsEdgeViewModel appsEdgeViewModel2 = bVar2.f9860s;
                    if (appsEdgeViewModel2 != null) {
                        appsEdgeViewModel2.t();
                    }
                } else {
                    bVar2.getClass();
                }
                break;
            default:
                ok.b bVar3 = (ok.b) ((pk.a) obj);
                if (i10 == 1) {
                    FromRecentViewModel fromRecentViewModel = bVar3.f19476o;
                    if (fromRecentViewModel != null) {
                        fromRecentViewModel.getClass();
                        gi.k.m(view, "view");
                        LogTagBuildersKt.info(fromRecentViewModel, "showAllApps");
                        OverlayAppsHelper.show$default(OverlayAppsHelper.INSTANCE, fromRecentViewModel.f8021e, view, null, 2, fromRecentViewModel.I, 4, null);
                    }
                } else if (i10 == 2) {
                    FromRecentViewModel fromRecentViewModel2 = bVar3.f19476o;
                    if (fromRecentViewModel2 != null) {
                        fromRecentViewModel2.f8036v.setValue(Boolean.TRUE);
                        SALoggingUtils.INSTANCE.sendEvent("EG_206", (12 & 2) != 0 ? "" : "EG_2091", (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : null);
                    }
                } else {
                    bVar3.getClass();
                }
                break;
        }
    }
}
