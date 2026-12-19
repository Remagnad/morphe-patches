package com.honeyspace.search.plugin.honeyboard;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.support.v4.media.e;
import android.view.KeyEvent;
import android.view.View;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.transition.ShellTransition;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.util.PackageUtils;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderPalette;
import com.honeyspace.ui.honeypots.suggestedapps.viewmodel.SuggestedAppsViewModel;
import com.samsung.android.honeyboard.plugins.board.PluginBoardCallback;
import gi.k;
import hb.i0;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import nb.f;
import rd.d;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6297e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f6298h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f6299i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f6300j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Object f6301k;

    public /* synthetic */ a(LogTag logTag, View view, int i6, Object obj, int i10) {
        this.f6297e = i10;
        this.f6298h = logTag;
        this.f6299i = view;
        this.f6300j = i6;
        this.f6301k = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i6 = this.f6297e;
        int i10 = this.f6300j;
        Object obj = this.f6301k;
        Object obj2 = this.f6299i;
        Object obj3 = this.f6298h;
        switch (i6) {
            case 0:
                ContactsPluginHoneyBoardAdapter.onBindViewHolder$lambda$1((PluginBoardCallback) obj3, (BeeContent) obj2, (ContactsPluginHoneyBoardAdapter) obj, i10, view);
                break;
            case 1:
                GalleryPluginHoneyBoardAdapter.onBindViewHolder$lambda$2((PluginBoardCallback) obj3, (BeeContent) obj2, (GalleryPluginHoneyBoardAdapter) obj, i10, view);
                break;
            case 2:
                MelonPluginHoneyboardAdapter.onBindViewHolder$lambda$1((PluginBoardCallback) obj3, (BeeContent) obj2, (MelonPluginHoneyboardAdapter) obj, i10, view);
                break;
            case 3:
                NetflixPluginHoneyBoardAdapter.onBindViewHolder$lambda$3((PluginBoardCallback) obj3, (BeeContent) obj2, (NetflixPluginHoneyBoardAdapter) obj, i10, view);
                break;
            case 4:
                OpenFolderPalette openFolderPalette = (OpenFolderPalette) obj3;
                View view2 = (View) obj2;
                i0 i0Var = (i0) obj;
                int i11 = OpenFolderPalette.f6807j;
                k.m(openFolderPalette, "this$0");
                k.m(view2, "$button");
                k.m(i0Var, "$viewModel");
                if (i10 != 5) {
                    openFolderPalette.d(view2, i10, i0Var, false);
                } else {
                    openFolderPalette.f(view2, i0Var);
                }
                break;
            case 5:
                f fVar = (f) obj3;
                KeyEvent.Callback callback = (View) obj2;
                lb.a aVar = (lb.a) obj;
                k.m(fVar, "this$0");
                k.m(callback, "$this_apply");
                if (!k.d(fVar.f18140k.getValue(), Boolean.TRUE)) {
                    view.performHapticFeedback(1);
                    n8.b bVar = fVar.f18141l.f18149a;
                    k.l(aVar, ParserConstants.TAG_ITEM);
                    bVar.invoke(view, aVar);
                    SALogging sALogging = (SALogging) fVar.f18146q.getValue();
                    Context context = ((IconView) callback).getContext();
                    k.l(context, "context");
                    sALogging.loggingForLaunchingTaskbarIcon(context, "900", aVar.f16822e, SALogging.Constants.Detail.LOCATION_RECENTS, e.l("R", fVar.f3493e.f3232f.indexOf(aVar) + 1));
                } else {
                    LogTagBuildersKt.info((LogTag) callback, "Now loading. skip click event " + view + ", " + i10);
                }
                break;
            default:
                qd.a aVar2 = (qd.a) obj3;
                od.a aVar3 = (od.a) obj2;
                View view3 = (View) obj;
                k.m(aVar2, "this$0");
                k.m(aVar3, "$suggestedAppsItem");
                k.m(view3, "$this_apply");
                LogTagBuildersKt.info(aVar2, "suggestedAppsItem click : " + i10);
                SuggestedAppsViewModel suggestedAppsViewModel = aVar2.f20845h;
                suggestedAppsViewModel.getClass();
                AppItem appItem = aVar3.f18927a;
                k.m(appItem, ParserConstants.TAG_ITEM);
                if (!suggestedAppsViewModel.f7171y) {
                    Intent intentMakeLaunchIntent = PackageUtils.INSTANCE.makeLaunchIntent(appItem, (30 & 2) != 0 ? null : null, (30 & 4) != 0 ? null : null, (30 & 8) != 0 ? null : null, (30 & 16) != 0 ? null : null);
                    if (intentMakeLaunchIntent != null) {
                        if (!k.d(appItem.getComponent().getComponentName(), new ComponentName("com.samsung.android.bixby.agent", "com.samsung.android.bixby.assistanthome.AssistantHomeLauncherActivity"))) {
                            intentMakeLaunchIntent.addFlags(AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON);
                        }
                        ShellTransition.Info icon = new ShellTransition.Info(appItem.getId()).setType(ShellTransition.Type.SUGGESTED_APP_LAUNCH).setTargetView(view3).setIcon(appItem.getIcon().getValue());
                        IconStyle value = appItem.getStyle().getValue();
                        suggestedAppsViewModel.f7156i.startShellTransition(icon.setIconSize(value != null ? value.getIconSize() : 0).setIntent(intentMakeLaunchIntent).setUser(appItem.getComponent().getUser()));
                    }
                    suggestedAppsViewModel.f7157j.gotoScreen(HomeScreen.Normal.INSTANCE);
                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(suggestedAppsViewModel), null, null, new d(suggestedAppsViewModel, appItem, null), 3, null);
                    Object[] objArr = {appItem.getComponent().getPackageName()};
                    Context context2 = suggestedAppsViewModel.f7154e;
                    k.m(context2, "context");
                    tf.d dVar = new tf.d(context2);
                    tf.a aVar4 = new tf.a();
                    aVar4.f23049a = "Launch suggested app";
                    aVar4.f23050b = objArr;
                    tf.d.a(dVar, aVar4);
                } else {
                    LogTagBuildersKt.info(suggestedAppsViewModel, "launch blocked");
                }
                break;
        }
    }

    public /* synthetic */ a(PluginBoardCallback pluginBoardCallback, BeeContent beeContent, PluginHoneyBoardAdapter pluginHoneyBoardAdapter, int i6, int i10) {
        this.f6297e = i10;
        this.f6298h = pluginBoardCallback;
        this.f6299i = beeContent;
        this.f6301k = pluginHoneyBoardAdapter;
        this.f6300j = i6;
    }

    public /* synthetic */ a(qd.a aVar, int i6, od.a aVar2, View view) {
        this.f6297e = 6;
        this.f6298h = aVar;
        this.f6300j = i6;
        this.f6299i = aVar2;
        this.f6301k = view;
    }
}
