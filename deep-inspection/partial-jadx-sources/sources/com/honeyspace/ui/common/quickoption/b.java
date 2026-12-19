package com.honeyspace.ui.common.quickoption;

import android.appwidget.AppWidgetProviderInfo;
import android.content.ClipData;
import android.content.Context;
import android.content.pm.ShortcutInfo;
import android.view.View;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.data.PanelState;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import com.sec.android.app.launcher.AddItemActivity;
import gi.k;
import hc.v2;
import nb.f;
import p8.t;
import yc.g;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class b implements View.OnLongClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6559e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ LogTag f6560h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f6561i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f6562j;

    public /* synthetic */ b(LogTag logTag, Object obj, Object obj2, int i6) {
        this.f6559e = i6;
        this.f6560h = logTag;
        this.f6561i = obj;
        this.f6562j = obj2;
    }

    @Override // android.view.View.OnLongClickListener
    public final boolean onLongClick(View view) {
        int i6 = this.f6559e;
        Object obj = this.f6562j;
        Object obj2 = this.f6561i;
        LogTag logTag = this.f6560h;
        switch (i6) {
            case 0:
                return DeepShortcutView.applyShortcutInfo$lambda$1((DeepShortcutView) logTag, (HoneyPot) obj2, (ShortcutInfo) obj, view);
            case 1:
                f fVar = (f) logTag;
                View view2 = (View) obj2;
                lb.a aVar = (lb.a) obj;
                k.m(fVar, "this$0");
                k.m(view2, "$this_apply");
                if (!k.d(fVar.f18140k.getValue(), Boolean.TRUE)) {
                    la.f fVar2 = fVar.f18141l.f18150b;
                    k.l(aVar, ParserConstants.TAG_ITEM);
                    fVar2.invoke(view2, aVar);
                    SALogging sALogging = (SALogging) fVar.f18146q.getValue();
                    Context context = ((IconView) view2).getContext();
                    k.l(context, "context");
                    sALogging.loggingForLongPressTaskbarIcon(context, "900", aVar.f16822e, SALogging.Constants.Detail.LOCATION_RECENTS);
                }
                return true;
            case 2:
                v2 v2Var = (v2) logTag;
                g gVar = (g) obj2;
                View view3 = (View) obj;
                k.m(v2Var, "this$0");
                k.m(gVar, "$item");
                k.m(view3, "$itemView");
                ((SALogging) v2Var.f13534q.getValue()).loggingForLaunchingIconDeX(v2Var.f13526i.getContext(), "900", SALogging.Constants.Event.NEW_DEX_LONG_CLICK_ICON_IN_TASKBAR, gVar.f26074o, SALogging.Constants.Detail.NEW_DEX_RUNNING_ITEM_POSITION, gVar.getItemInfo());
                Object tag = view3.getTag();
                k.k(tag, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.runningtasks.domain.model.RunningTaskItem");
                v2Var.b(view3, (g) tag);
                RunningTaskViewModel runningTaskViewModel = v2Var.f13524e;
                cc.c cVar = runningTaskViewModel.f7033q;
                PanelState panelState = PanelState.CLOSE;
                cVar.b(view3, panelState);
                runningTaskViewModel.f(panelState);
                v2Var.f13535r.d(new t(v2Var, view, 10, gVar));
                return true;
            case 3:
                AddItemActivity addItemActivity = (AddItemActivity) logTag;
                IconView iconView = (IconView) obj2;
                ShortcutInfo shortcutInfo = (ShortcutInfo) obj;
                int i10 = AddItemActivity.f8107y;
                k.m(addItemActivity, "this$0");
                k.m(iconView, "$view");
                k.m(shortcutInfo, "$shortcutInfo");
                if (((CommonSettingsDataSource) addItemActivity.f8117s.getValue()).getWorkspaceLock().getValue().booleanValue()) {
                    addItemActivity.q();
                    addItemActivity.finish();
                    return false;
                }
                ob.a aVar2 = new ob.a(iconView, view);
                ((ClipDataHelper) addItemActivity.f8118t.getValue()).setClipDataView(iconView);
                k.l(view, "it");
                ClipData clipDataNewIntent = ClipData.newIntent(ClipDataHelper.ADD_SHORTCUT_LABEL, addItemActivity.l(shortcutInfo));
                k.l(clipDataNewIntent, "newIntent(ADD_SHORTCUT_L…tcutIntent(shortcutInfo))");
                addItemActivity.r(view, clipDataNewIntent, aVar2);
                addItemActivity.n(true);
                return true;
            default:
                return AddItemActivity.h((AddItemActivity) logTag, (AppWidgetProviderInfo) obj2, (View) obj, view);
        }
    }
}
