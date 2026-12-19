package n8;

import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.view.View;
import androidx.databinding.ObservableArrayList;
import androidx.recyclerview.widget.t2;
import cb.n;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.LoggingConstants;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.WidgetItem;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DropTarget;
import com.honeyspace.ui.common.intelligentPlatform.SmartSuggestionsHelper;
import com.honeyspace.ui.common.tips.TaskbarRecentTips;
import com.honeyspace.ui.common.tips.TaskbarTips;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.history.viewmodel.HistoryViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import com.samsung.android.honeyboard.plugins.board.BoardRequestInfo;
import com.sec.android.app.launcher.R;
import df.f;
import eb.m2;
import hj.z;
import java.text.Collator;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import jf.q;
import k0.i;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import lf.h0;
import lf.i0;
import md.r;
import nb.l;
import nm.m;
import oc.s;
import of.n2;

/* JADX INFO: loaded from: classes.dex */
public final class b extends k implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f18095e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f18096h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ b(int i6, Object obj) {
        super(2);
        this.f18095e = i6;
        this.f18096h = obj;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0047  */
    /* JADX WARN: Code duplicated, block: B:16:0x0057  */
    public final Integer invoke(WidgetListData widgetListData, WidgetListData widgetListData2) {
        int iCompareLabel;
        int i6 = this.f18095e;
        Object obj = this.f18096h;
        switch (i6) {
            case 8:
                f fVar = (f) obj;
                gi.k.l(widgetListData, LoggingConstants.VALUE_A);
                gi.k.l(widgetListData2, LoggingConstants.VALUE_B);
                fVar.getClass();
                if (gi.k.d(BoardRequestInfo.VALUE_BOARD_SEARCH_PREVIEW_TYPE_SUGGESTION, widgetListData.getComponentKey().getPackageName())) {
                    iCompareLabel = -1;
                } else if (gi.k.d(BoardRequestInfo.VALUE_BOARD_SEARCH_PREVIEW_TYPE_SUGGESTION, widgetListData2.getComponentKey().getPackageName())) {
                    iCompareLabel = 1;
                } else if (gi.k.d(SmartSuggestionsHelper.SMART_SUGGESTIONS_PACKAGE, widgetListData.getComponentKey().getPackageName())) {
                    iCompareLabel = -1;
                } else if (gi.k.d(SmartSuggestionsHelper.SMART_SUGGESTIONS_PACKAGE, widgetListData2.getComponentKey().getPackageName())) {
                    iCompareLabel = 1;
                } else {
                    iCompareLabel = fVar.f8864n.compareLabel(widgetListData, widgetListData2);
                }
                return Integer.valueOf(iCompareLabel);
            default:
                gi.k.l(widgetListData, LoggingConstants.VALUE_A);
                gi.k.l(widgetListData2, LoggingConstants.VALUE_B);
                ((WidgetListViewModel) obj).getClass();
                return Integer.valueOf(Collator.getInstance().compare(widgetListData.getLabel(), widgetListData2.getLabel()));
        }
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0049  */
    /* JADX WARN: Code duplicated, block: B:18:0x0057  */
    /* JADX WARN: Code duplicated, block: B:71:0x023f  */
    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        boolean z2;
        n nVar;
        i0 i0Var;
        q qVar;
        mm.n nVar2 = mm.n.f17980a;
        int i6 = this.f18095e;
        Object obj3 = null;
        Object obj4 = this.f18096h;
        switch (i6) {
            case 0:
                gi.k.m((Context) obj, "<anonymous parameter 0>");
                gi.k.m((Intent) obj2, "<anonymous parameter 1>");
                e eVar = (e) obj4;
                LogTagBuildersKt.info(eVar, "naviMode update: overlay changed");
                BuildersKt__Builders_commonKt.launch$default(eVar.f18101e, null, null, new a(eVar, null), 3, null);
                return nVar2;
            case 1:
                List list = (List) obj2;
                gi.k.m((Integer) obj, "<anonymous parameter 0>");
                gi.k.m(list, "itemsInPage");
                ArrayList arrayList = (ArrayList) obj4;
                int i10 = 0;
                for (Object obj5 : m.R0(list, new i(19))) {
                    int i11 = i10 + 1;
                    if (i10 >= 0) {
                        ha.e eVar2 = (ha.e) obj5;
                        if (eVar2.e() != i10) {
                            eVar2.h(i10);
                            if ((arrayList instanceof Collection) && arrayList.isEmpty()) {
                                z2 = false;
                            } else {
                                Iterator it = arrayList.iterator();
                                while (true) {
                                    if (!it.hasNext()) {
                                        z2 = false;
                                    } else if (((ha.e) it.next()).c().getId() == eVar2.c().getId()) {
                                        z2 = true;
                                    }
                                }
                            }
                            if (!z2) {
                                arrayList.add(eVar2);
                            }
                        }
                        i10 = i11;
                    } else {
                        uh.a.k0();
                        throw null;
                    }
                }
                return nVar2;
            case 2:
                DropTarget dropTarget = (DropTarget) obj;
                DragInfo dragInfo = (DragInfo) obj2;
                gi.k.m(dropTarget, "dropTarget");
                gi.k.m(dragInfo, "dragView");
                ((m2) obj4).f9458e.u(dropTarget, dragInfo);
                return nVar2;
            case 3:
                AppItem appItem = (AppItem) obj;
                boolean zBooleanValue = ((Boolean) obj2).booleanValue();
                gi.k.m(appItem, "appItem");
                if (zBooleanValue) {
                    hb.i0 i0Var2 = (hb.i0) obj4;
                    LogTagBuildersKt.info(i0Var2, "Package added [REMOVED]: " + appItem + " " + i0Var2.d0());
                    for (Object obj6 : i0Var2.f13073k) {
                        if (appItem.getId() == ((n) obj6).d().getId()) {
                            obj3 = obj6;
                            nVar = (n) obj3;
                            if (nVar != null) {
                                i0Var2.f13071j.remove(nVar);
                                i0Var2.R().c(nVar, "remove promise item when package add");
                                hb.i0.Z0(i0Var2, uh.a.O(nVar));
                            }
                        }
                    }
                    nVar = (n) obj3;
                    if (nVar != null) {
                        i0Var2.f13071j.remove(nVar);
                        i0Var2.R().c(nVar, "remove promise item when package add");
                        hb.i0.Z0(i0Var2, uh.a.O(nVar));
                    }
                } else {
                    hb.i0 i0Var3 = (hb.i0) obj4;
                    LogTagBuildersKt.info(i0Var3, "Package added [ADDED]: " + appItem + " " + i0Var3.d0());
                    appItem.updatePromiseItem(i0Var3.V());
                    hb.i0.d(i0Var3);
                }
                return nVar2;
            case 4:
                View view = (View) obj;
                lb.a aVar = (lb.a) obj2;
                gi.k.m(view, "view");
                gi.k.m(aVar, ParserConstants.TAG_ITEM);
                l lVar = (l) obj4;
                LogTagBuildersKt.info(lVar, "onClicked " + aVar);
                TaskbarTips taskbarTips = lVar.taskbarTips;
                if (taskbarTips != null) {
                    taskbarTips.hide();
                    lVar.a().c(view, aVar);
                    HistoryViewModel historyViewModelA = lVar.a();
                    if (!historyViewModelA.C) {
                        SharedPreferences sharedPreferences = historyViewModelA.f6867z;
                        SharedPreferences.Editor editorEdit = sharedPreferences.edit();
                        int i12 = historyViewModelA.D + 1;
                        historyViewModelA.D = i12;
                        editorEdit.putInt(TaskbarUtil.PREFS_TASK_BAR_RECENT_CLICK_COUNT, i12).apply();
                        if (historyViewModelA.D >= 10) {
                            TaskbarRecentTips taskbarRecentTips = historyViewModelA.taskbarRecentTips;
                            if (taskbarRecentTips != null) {
                                Context context = historyViewModelA.f6849e;
                                String string = context.getString(R.string.taskbar_recent_tips_title);
                                gi.k.l(string, "context.getString(R.stri…askbar_recent_tips_title)");
                                taskbarRecentTips.setTitle(string);
                                String string2 = context.getString(R.string.taskbar_recent_tips_contents);
                                gi.k.l(string2, "context.getString(R.stri…bar_recent_tips_contents)");
                                taskbarRecentTips.setContents(string2);
                                String string3 = context.getString(R.string.taskbar_recent_tips_settings);
                                gi.k.l(string3, "context.getString(R.stri…bar_recent_tips_settings)");
                                taskbarRecentTips.setButton(string3);
                                taskbarRecentTips.show();
                                historyViewModelA.C = true;
                                sharedPreferences.edit().putBoolean(TaskbarUtil.PREFS_IS_TASK_BAR_RECENT_TIPS_SHOWN, true).apply();
                            } else {
                                gi.k.Z("taskbarRecentTips");
                                throw null;
                            }
                        }
                    }
                    OverlayAppsHelper.INSTANCE.notifyCloseOverlayApps(lVar.getHoneyPotScope(), lVar.f18158e);
                    return nVar2;
                }
                gi.k.Z("taskbarTips");
                throw null;
            case 5:
                boolean zBooleanValue2 = ((Boolean) obj).booleanValue();
                float fFloatValue = ((Number) obj2).floatValue();
                if (zBooleanValue2) {
                    s sVar = (s) obj4;
                    lc.a aVar2 = sVar.f18917u;
                    if (aVar2 != null) {
                        s.b(sVar, aVar2.f16830k, fFloatValue);
                        View view2 = aVar2.f16826e;
                        view2.setAlpha(fFloatValue);
                        if (sVar.f18918v) {
                            if (view2.getVisibility() == 4) {
                                view2.setVisibility(0);
                            }
                            s.b(sVar, view2, fFloatValue);
                        } else {
                            View view3 = aVar2.f16828i;
                            view3.setAlpha(fFloatValue);
                            s.b(sVar, view3, fFloatValue);
                        }
                    } else {
                        gi.k.Z("overlayAppsBinding");
                        throw null;
                    }
                }
                return nVar2;
            case 6:
                String str = (String) obj;
                String str2 = (String) obj2;
                gi.k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
                gi.k.m(str2, ParserConstants.ATTR_CLASS_NAME);
                ((r) obj4).f17828l.add(new ComponentName(str, str2));
                return 1L;
            case 7:
                int iIntValue = ((Number) obj).intValue();
                gi.k.m((View) obj2, "<anonymous parameter 1>");
                ie.f fVar = (ie.f) obj4;
                t2 childViewHolder = fVar.getChildViewHolder(fVar.getChildAt(iIntValue));
                gi.k.k(childViewHolder, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.viewholder.TaskViewHolder");
                return (se.r) childViewHolder;
            case 8:
                return invoke((WidgetListData) obj, (WidgetListData) obj2);
            case 9:
                return invoke((WidgetListData) obj, (WidgetListData) obj2);
            case 10:
                int iIntValue2 = ((Number) obj).intValue();
                WidgetItem widgetItem = (WidgetItem) obj2;
                WorkspaceViewModel workspaceViewModel = ((n2) obj4).f19187e;
                ObservableArrayList observableArrayList = workspaceViewModel.f7578e0;
                for (Object obj7 : observableArrayList) {
                    if (((i0) obj7).getId() == iIntValue2) {
                        obj3 = obj7;
                        i0Var = (i0) obj3;
                        if (i0Var != null) {
                            qVar = (q) workspaceViewModel.f7588j;
                            qVar.i(i0Var, "stacked widget broken");
                            observableArrayList.remove(i0Var);
                            if (widgetItem != null) {
                                h0 h0Var = new h0(widgetItem.getId(), widgetItem.getAppWidgetId(), widgetItem.getComponent(), i0Var.getSpanX(), i0Var.getSpanY(), i0Var.c(), i0Var.d(), i0Var.e(), widgetItem.getUser(), widgetItem.getRestored());
                                qVar.D(h0Var);
                                observableArrayList.add(h0Var);
                            }
                        }
                        return nVar2;
                    }
                }
                i0Var = (i0) obj3;
                if (i0Var != null) {
                    qVar = (q) workspaceViewModel.f7588j;
                    qVar.i(i0Var, "stacked widget broken");
                    observableArrayList.remove(i0Var);
                    if (widgetItem != null) {
                        h0 h0Var2 = new h0(widgetItem.getId(), widgetItem.getAppWidgetId(), widgetItem.getComponent(), i0Var.getSpanX(), i0Var.getSpanY(), i0Var.c(), i0Var.d(), i0Var.e(), widgetItem.getUser(), widgetItem.getRestored());
                        qVar.D(h0Var2);
                        observableArrayList.add(h0Var2);
                    }
                }
                return nVar2;
            default:
                View view4 = (View) obj;
                PendingIntent pendingIntent = (PendingIntent) obj2;
                gi.k.m(view4, "view");
                gi.k.m(pendingIntent, "pendingIntent");
                z zVar = (z) obj4;
                LogTagBuildersKt.info(zVar, "startActivityByCocktail " + pendingIntent);
                zVar.performOnClickInCocktailBar(view4, pendingIntent);
                return nVar2;
        }
    }
}
