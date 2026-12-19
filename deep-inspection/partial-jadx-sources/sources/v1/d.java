package v1;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.ImageView;
import androidx.fragment.app.n0;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import androidx.picker.features.composable.left.ComposableCheckBoxViewHolder;
import androidx.picker.features.composable.left.ComposableRadioButtonViewHolder;
import androidx.picker.features.composable.widget.ComposableActionViewHolder;
import androidx.picker.features.composable.widget.ComposableAllAppSwitchViewHolder;
import androidx.picker.features.composable.widget.ComposableExpanderViewHolder;
import androidx.picker.features.composable.widget.ComposableSwitchViewHolder;
import androidx.picker.loader.select.SelectableItem;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.x1;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.data.PanelState;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.MultiWindowUtils;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.dialog.RemovePairAppsDialog;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.minusonepage.ResourceData;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import com.honeyspace.ui.common.util.InputMethodManagerHelper;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListRecyclerView;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.honeyspace.ui.honeypots.workspace.presentation.DeletePageLayout;
import com.honeyspace.ui.honeypots.workspace.presentation.MinusOneEditContent;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import eb.o0;
import eb.r2;
import ef.g0;
import ef.q;
import ef.y;
import gf.p;
import hc.v2;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import lf.e0;
import lf.i0;
import mm.n;
import of.f2;
import of.n2;
import se.w;
import u9.s;
import x6.o;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f24192e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f24193h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f24194i;

    public /* synthetic */ d(int i6, Object obj, Object obj2) {
        this.f24192e = i6;
        this.f24193h = obj;
        this.f24194i = obj2;
    }

    /* JADX WARN: Code duplicated, block: B:246:0x06d0  */
    /* JADX WARN: Code duplicated, block: B:254:0x0718  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v24 */
    /* JADX WARN: Type inference failed for: r4v25, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r4v26 */
    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        um.c cVar;
        boolean z2;
        mm.f fVar;
        aa.a aVar;
        boolean z3;
        n nVar;
        ViewParent parent;
        ?? r10;
        MutableLiveData mutableLiveData;
        MutableLiveData mutableLiveData2;
        MutableLiveData<IconState> iconState;
        IconState value;
        int i6 = this.f24192e;
        Object obj = this.f24194i;
        Object obj2 = this.f24193h;
        switch (i6) {
            case 0:
                SelectableItem selectableItem = (SelectableItem) obj2;
                e eVar = (e) obj;
                gi.k.m(selectableItem, "$selectableItem");
                gi.k.m(eVar, "this$0");
                selectableItem.setValue(Boolean.valueOf(eVar.f24195o.isChecked()));
                return;
            case 1:
                ComposableCheckBoxViewHolder.m12bindData$lambda0((SelectableItem) obj2, (ComposableCheckBoxViewHolder) obj, view);
                return;
            case 2:
                ComposableRadioButtonViewHolder.m14bindData$lambda0((SelectableItem) obj2, (ComposableRadioButtonViewHolder) obj, view);
                return;
            case 3:
                ComposableActionViewHolder.m18bindData$lambda1$lambda0((um.c) obj2, (p2.h) obj, view);
                return;
            case 4:
                ComposableAllAppSwitchViewHolder.m22bindData$lambda2((ComposableAllAppSwitchViewHolder) obj, (SelectableItem) obj2, view);
                return;
            case 5:
                ComposableExpanderViewHolder.m26bindAdapter$lambda2$lambda1((ComposableExpanderViewHolder) obj2, (t1.c) obj, view);
                return;
            case 6:
                ComposableSwitchViewHolder.m28bindData$lambda1((SelectableItem) obj2, (ComposableSwitchViewHolder) obj, view);
                return;
            case 7:
                o oVar = (o) obj2;
                int[] iArr = o.f25215v;
                oVar.getClass();
                ((View.OnClickListener) obj).onClick(view);
                oVar.a(1);
                return;
            case 8:
                u9.a aVar2 = (u9.a) obj2;
                u9.c cVar2 = (u9.c) obj;
                int i10 = u9.a.f23704l;
                gi.k.m(aVar2, "this$0");
                gi.k.m(cVar2, "$cardItem");
                String str = cVar2.f23710d;
                LogTagBuildersKt.info(aVar2, "click chip " + (str != null ? Integer.valueOf(str.length()) : null));
                um.e eVar2 = cVar2.f23728v;
                if (eVar2 != null) {
                    gi.k.l(view, "v");
                    eVar2.invoke(view, cVar2);
                    return;
                }
                return;
            case 9:
                u9.a aVar3 = (u9.a) obj2;
                u9.c cVar3 = (u9.c) obj;
                int i11 = u9.a.f23704l;
                gi.k.m(aVar3, "this$0");
                gi.k.m(cVar3, "$cardItem");
                LogTagBuildersKt.info(aVar3, "click chip " + cVar3.f23710d);
                um.e eVar3 = cVar3.f23728v;
                if (eVar3 != null) {
                    gi.k.l(view, "v");
                    eVar3.invoke(view, cVar3);
                    return;
                }
                return;
            case 10:
                u9.a aVar4 = (u9.a) obj2;
                u9.c cVar4 = (u9.c) obj;
                int i12 = u9.a.f23704l;
                gi.k.m(aVar4, "this$0");
                gi.k.m(cVar4, "$cardItem");
                LogTagBuildersKt.info(aVar4, "action to go " + cVar4.f23713g);
                if (!(!cVar4.f23730y.isEmpty()) || (cVar = ((s) cVar4.f23730y.get(0)).f23775c) == null) {
                    return;
                }
                gi.k.l(view, "v");
                cVar.invoke(view);
                return;
            case 11:
                y9.b bVar = (y9.b) obj2;
                aa.g gVar = (aa.g) obj;
                gi.k.m(bVar, "$sipController");
                gi.k.m(gVar, "this$0");
                bVar.a(true);
                Context context = view.getContext();
                gi.k.l(context, "it.context");
                if (f9.o.a()) {
                    z2 = true;
                } else {
                    PackageManager packageManager = context.getPackageManager();
                    Intent intent = new Intent("android.speech.action.RECOGNIZE_SPEECH");
                    intent.putExtra("android.speech.extra.LANGUAGE_MODEL", "free_form");
                    if (packageManager.resolveActivity(intent, PackageManager.ResolveInfoFlags.of(QuickStepContract.SYSUI_STATE_ONE_HANDED_ACTIVE)) == null) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                }
                if (z2) {
                    Intent intent2 = new Intent(gVar.f271e);
                    intent2.putExtra(gVar.f272h, Locale.getDefault().toString());
                    if (context.getPackageManager().resolveActivity(intent2, PackageManager.ResolveInfoFlags.of(QuickStepContract.SYSUI_STATE_ONE_HANDED_ACTIVE)) == null) {
                        fVar = null;
                    } else {
                        fVar = new mm.f(intent2, new aa.f(gVar, context, 1));
                    }
                } else {
                    Intent intent3 = new Intent("android.speech.action.RECOGNIZE_SPEECH");
                    intent3.putExtra("android.speech.extra.LANGUAGE_MODEL", "free_form");
                    if (context.getPackageManager().resolveActivity(intent3, PackageManager.ResolveInfoFlags.of(QuickStepContract.SYSUI_STATE_ONE_HANDED_ACTIVE)) == null) {
                        fVar = null;
                    } else {
                        fVar = new mm.f(intent3, new aa.f(gVar, context, 0));
                    }
                }
                if (fVar == null) {
                    return;
                }
                try {
                    Object obj3 = fVar.f17966e;
                    aa.g.c(context);
                    LogTagBuildersKt.info(gVar, "Request voice recognition " + obj3);
                    r9.h hVar = gVar.f280p;
                    if (hVar == null || (aVar = hVar.f21402e.D) == null) {
                        return;
                    }
                    ((n0) aVar).c((Intent) obj3, (um.c) fVar.f17967h);
                    return;
                } catch (ActivityNotFoundException e3) {
                    e3.printStackTrace();
                    return;
                } catch (IllegalStateException e10) {
                    e10.printStackTrace();
                    return;
                }
            case 12:
                ba.e eVar4 = (ba.e) obj2;
                View view2 = (View) obj;
                gi.k.m(eVar4, "this$0");
                gi.k.m(view2, "$this_with");
                eVar4.d(true);
                Context context2 = view2.getContext();
                gi.k.l(context2, "context");
                if (eVar4.f3658e == 3) {
                    z3 = false;
                    context2.getSharedPreferences("pref_data_confirm", 0).edit().putBoolean("key_data_confirm_not_show_again", false).commit();
                } else {
                    z3 = false;
                }
                eVar4.c(z3);
                r9.h hVar2 = eVar4.f3660g;
                if (hVar2 == null) {
                    gi.k.Z("privacyCallback");
                    throw null;
                }
                r9.n nVar2 = hVar2.f21402e;
                if (nVar2.k()) {
                    Runnable runnable = nVar2.g().f9256c;
                    if (runnable != null) {
                        new Handler(Looper.getMainLooper()).post(runnable);
                    }
                    Runnable runnable2 = nVar2.g().f9254a;
                    if (runnable2 != null) {
                        runnable2.run();
                    }
                    nVar2.g().f9254a = null;
                    return;
                }
                View rootView = nVar2.getRootView();
                if (rootView == null || (parent = rootView.getParent()) == null) {
                    nVar = null;
                } else {
                    if (parent instanceof ViewGroup) {
                        ViewGroup viewGroup = (ViewGroup) parent;
                        viewGroup.removeViewInLayout(nVar2.getRootView());
                        nVar2.setRootView(null);
                        viewGroup.addView(nVar2.getView());
                        nVar2.getView().setVisibility(0);
                        nVar2.p();
                        nVar2.f21420q.b(nVar2.getHoneySpaceInfo().isHomeOnlySpace());
                        nVar2.onShown();
                    }
                    nVar = n.f17980a;
                }
                if (nVar == null) {
                    LogTagBuildersKt.errorInfo(nVar2, "onPrivacyPassed spaceRootView is null");
                    return;
                }
                return;
            case 13:
                va.a aVar5 = (va.a) obj2;
                xa.l lVar = (xa.l) obj;
                gi.k.m(lVar, "this$0");
                aVar5.f24390m.u("", true);
                lVar.f25286t = false;
                aVar5.f24391n.setVisibility(0);
                aVar5.f24392o.setVisibility(8);
                aVar5.f24390m.setIconified(true);
                return;
            case 14:
                o0 o0Var = (o0) obj2;
                FolderIconView folderIconView = (FolderIconView) obj;
                gi.k.m(o0Var, "this$0");
                gi.k.m(folderIconView, "$this_with");
                Honey root = o0Var.getRoot();
                HoneyScreen honeyScreen = root instanceof HoneyScreen ? (HoneyScreen) root : null;
                HoneyState currentChangeState = honeyScreen != null ? honeyScreen.getCurrentChangeState() : null;
                boolean z9 = gi.k.d(currentChangeState, HomeScreen.Drag.INSTANCE) || gi.k.d(currentChangeState, AppScreen.Drag.INSTANCE);
                LogTagBuildersKt.info(folderIconView, "folder icon clicked " + z9 + " " + o0Var.n().d0());
                if ((o0Var.n().P == 0 || o0Var.n().P == 2) && o0Var.getHoneyScreenManager().isAppTransitioning()) {
                    o0Var.getHoneyScreenManager().clearAppTransition();
                    gi.k.l(view, "it");
                    BuildersKt__Builders_commonKt.launch$default(o0Var.getHoneyPotScope(), o0Var.f9499j, null, new eb.s(o0Var, view, z9, null), 2, null);
                    return;
                } else {
                    gi.k.l(view, "it");
                    if (o0Var.e(view)) {
                        o0.x(o0Var, 0, null, z9, 7);
                        return;
                    }
                    return;
                }
            case 15:
                r2 r2Var = (r2) obj2;
                cb.n nVar3 = (cb.n) obj;
                gi.k.m(r2Var, "this$0");
                gi.k.m(nVar3, "$iconItem");
                gi.k.l(view, "it");
                r2Var.e(view, nVar3);
                return;
            case 16:
                View view3 = (View) obj2;
                v2 v2Var = (v2) obj;
                gi.k.m(view3, "$itemView");
                gi.k.m(v2Var, "this$0");
                Object tag = view3.getTag();
                gi.k.k(tag, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.runningtasks.domain.model.RunningTaskItem");
                IconItem iconItem = ((yc.g) tag).f26073n;
                RunningTaskViewModel runningTaskViewModel = v2Var.f13524e;
                if (iconItem != null) {
                    Object tag2 = view3.getTag();
                    gi.k.k(tag2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.runningtasks.domain.model.RunningTaskItem");
                    runningTaskViewModel.e(((yc.g) tag2).f26074o, view3, iconItem);
                    if (((AppItem) iconItem).getRunningTaskIdList().size() < 2) {
                        runningTaskViewModel.f7033q.b(view3, PanelState.CLOSE);
                    }
                }
                runningTaskViewModel.f(PanelState.CLOSE);
                return;
            case 17:
                pe.f fVar2 = (pe.f) obj2;
                pe.g gVar2 = (pe.g) obj;
                int i13 = pe.f.f19984j;
                gi.k.m(fVar2, "this$0");
                gi.k.m(gVar2, "$taskMenuItem");
                fVar2.dismiss();
                gVar2.g();
                return;
            case 18:
                ee.b bVar2 = (ee.b) obj2;
                se.j jVar = (se.j) obj;
                gi.k.m(bVar2, "$this_run");
                gi.k.m(jVar, "this$0");
                int i14 = 1;
                if (bVar2.f9705a.size() == 1) {
                    jVar.f22496q.invoke(Integer.valueOf(jVar.getBindingAdapterPosition()), new se.g(jVar, bVar2, i14));
                    return;
                } else {
                    jVar.f22502x.performClick();
                    return;
                }
            case 19:
                ee.b bVar3 = (ee.b) obj2;
                w wVar = (w) obj;
                gi.k.m(bVar3, "$this_run");
                gi.k.m(wVar, "this$0");
                List list = bVar3.f9705a;
                int size = list.size();
                TaskView taskView = wVar.w;
                if (size == 1) {
                    wVar.f22549x.b(bVar3, wVar.f22541o, TaskSceneExtensionKt.isRunningFreeForm(TaskSceneExtensionKt.getWindowingMode(list), bVar3.f9708d), new se.f(4, taskView), false);
                    return;
                } else {
                    taskView.performClick();
                    return;
                }
            case 20:
                p pVar = (p) obj2;
                q qVar = (q) obj;
                gi.k.m(pVar, "this$0");
                gi.k.m(qVar, "$this_run");
                WidgetListViewModel widgetListViewModel = qVar.f9812o;
                if (widgetListViewModel != null) {
                    WidgetListData widgetListData = qVar.f9811n;
                    ArrayList arrayList = pVar.f12185e;
                    int iK0 = nm.m.K0(arrayList, widgetListData);
                    int i15 = widgetListViewModel.H;
                    if (i15 != -1 && i15 != iK0 + 1) {
                        arrayList.remove(i15);
                        pVar.notifyItemRemoved(widgetListViewModel.H);
                        pVar.notifyItemChanged(widgetListViewModel.H - 1);
                        widgetListViewModel.H = -1;
                    }
                    int i16 = widgetListViewModel.H;
                    int i17 = iK0 + 1;
                    View view4 = qVar.f9806i;
                    y yVar = qVar.f9810m;
                    if (i16 == i17) {
                        arrayList.remove(i16);
                        pVar.notifyItemRemoved(widgetListViewModel.H);
                        widgetListViewModel.H = -1;
                        WidgetListData widgetListData2 = yVar.f9830h;
                        if (widgetListData2 == null) {
                            r10 = 0;
                        } else {
                            r10 = 0;
                            widgetListData2.setType(0);
                        }
                        if (i17 != arrayList.size()) {
                            view4.setVisibility(r10);
                        }
                        String packageName = ((WidgetListData) arrayList.get(iK0)).getComponentKey().getComponentName().getPackageName();
                        gi.k.l(packageName, "widgetListData[indexOfDa…componentName.packageName");
                        pVar.d(packageName, r10);
                    } else {
                        pVar.c(qVar.f9811n, widgetListViewModel);
                        yVar.c((WidgetListData) arrayList.get(widgetListViewModel.H));
                        ListRecyclerView listRecyclerView = pVar.f12186h.f9736e;
                        View root2 = qVar.getRoot();
                        gi.k.l(root2, "it.root");
                        int i18 = widgetListViewModel.H;
                        listRecyclerView.getClass();
                        if (listRecyclerView.getChildCount() * 0.75f < listRecyclerView.indexOfChild(root2)) {
                            x1 layoutManager = listRecyclerView.getLayoutManager();
                            gi.k.k(layoutManager, "null cannot be cast to non-null type androidx.recyclerview.widget.LinearLayoutManager");
                            ((LinearLayoutManager) layoutManager).k1(i18, listRecyclerView.getHeight() / 2);
                        }
                        view4.setVisibility(8);
                        String packageName2 = ((WidgetListData) arrayList.get(iK0)).getComponentKey().getComponentName().getPackageName();
                        gi.k.l(packageName2, "widgetListData[indexOfDa…componentName.packageName");
                        pVar.d(packageName2, true);
                    }
                    yVar.f9829e.toggle();
                    return;
                }
                return;
            case 21:
                gf.q qVar2 = (gf.q) obj2;
                q qVar3 = (q) obj;
                gi.k.m(qVar2, "this$0");
                gi.k.m(qVar3, "$this_run");
                WidgetListData widgetListData3 = qVar3.f9811n;
                ArrayList arrayList2 = qVar2.f12190e;
                int iK1 = nm.m.K0(arrayList2, widgetListData3);
                g0 g0Var = qVar2.f12191h;
                ListRecyclerView listRecyclerView2 = g0Var.f9754e;
                gi.k.l(listRecyclerView2, "listViewBinding.listRecyclerView");
                int i19 = 0;
                for (Object obj4 : arrayList2) {
                    int i20 = i19 + 1;
                    if (i19 < 0) {
                        uh.a.k0();
                        throw null;
                    }
                    WidgetListData widgetListData4 = (WidgetListData) obj4;
                    if (iK1 != i19 && (widgetListData4.getType() == 4 || widgetListData4.getType() == 3)) {
                        WidgetListViewModel widgetListViewModel2 = g0Var.f9761n;
                        widgetListData4.setType(gi.k.d((widgetListViewModel2 == null || (mutableLiveData2 = widgetListViewModel2.f7443y) == null) ? null : (String) mutableLiveData2.getValue(), "") ? 0 : widgetListData4.getType() == 3 ? 2 : 1);
                        qVar2.notifyItemChanged(i19);
                        listRecyclerView2.scrollToPosition(iK1);
                    }
                    i19 = i20;
                }
                WidgetListData widgetListData5 = (WidgetListData) arrayList2.get(iK1);
                WidgetListViewModel widgetListViewModel3 = g0Var.f9761n;
                widgetListData5.setType((gi.k.d((widgetListViewModel3 == null || (mutableLiveData = widgetListViewModel3.f7443y) == null) ? null : (String) mutableLiveData.getValue(), "") || ((WidgetListData) arrayList2.get(iK1)).getType() != 2) ? 4 : 3);
                WidgetListViewModel widgetListViewModel4 = qVar3.f9812o;
                if (widgetListViewModel4 != null) {
                    widgetListViewModel4.H = iK1;
                    Object obj5 = arrayList2.get(iK1);
                    gi.k.l(obj5, "widgetListData[indexOfData]");
                    widgetListViewModel4.h((WidgetListData) obj5);
                }
                qVar2.notifyItemChanged(iK1);
                return;
            case 22:
                DeletePageLayout.a((DeletePageLayout) obj2, (Context) obj, view);
                return;
            case 23:
                MinusOneEditContent minusOneEditContent = (MinusOneEditContent) obj2;
                ResourceData resourceData = (ResourceData) obj;
                int i21 = MinusOneEditContent.f7456x;
                gi.k.m(minusOneEditContent, "this$0");
                try {
                    Intent intent4 = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS");
                    intent4.setData(Uri.parse("package:" + (resourceData != null ? MinusOneEditContent.f(resourceData) : null)));
                    intent4.setFlags(268468224);
                    Context context3 = minusOneEditContent.getContext();
                    Object obj6 = n0.g.f17990a;
                    o0.a.b(context3, intent4, null);
                    return;
                } catch (ActivityNotFoundException unused) {
                    LogTagBuildersKt.info(minusOneEditContent, "Details Setting not found : package +" + (resourceData != null ? MinusOneEditContent.f(resourceData) : null));
                    return;
                }
            case 24:
                n2 n2Var = (n2) obj2;
                i0 i0Var = (i0) obj;
                gi.k.m(n2Var, "this$0");
                gi.k.m(i0Var, "$app");
                HoneyPot honeyPot = n2Var.f19196p;
                if (honeyPot.getHoneyScreenManager().getCurrentHoneyScreen() != HoneyScreen.Name.HOME) {
                    LogTagBuildersKt.info(n2Var, "onAppClick() skip click item screen is not in Home");
                    return;
                }
                if (honeyPot.getHoneyScreenManager().isOnStateTransition()) {
                    LogTagBuildersKt.info(n2Var, "onAppClick() skip click item state is in transition");
                    return;
                }
                if (QuickOptionUtil.Companion.isShowQuickOption()) {
                    LogTagBuildersKt.info(n2Var, "onAppClick() skip click item quickoption is showing");
                    return;
                }
                WorkspaceViewModel workspaceViewModel = n2Var.f19187e;
                if (gi.k.d(workspaceViewModel.N(), HomeScreen.Drag.INSTANCE)) {
                    LogTagBuildersKt.info(n2Var, "onAppClick() skip click item in drag state");
                    return;
                }
                MultiSelectMode multiSelectMode = (MultiSelectMode) workspaceViewModel.f7575d0.getValue();
                if (multiSelectMode != null && multiSelectMode.getVisibility()) {
                    gi.k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                    IconView iconView = (IconView) view;
                    iconView.toggleCheckBox();
                    n2Var.w(i0Var.getItem().getId(), iconView.isChecked());
                    LogTagBuildersKt.info(n2Var, "onAppClick() skip click item while multi select mode");
                    return;
                }
                if (i0Var.getItem() instanceof PairAppsItem) {
                    BaseItem item = i0Var.getItem();
                    IconItem iconItem2 = item instanceof IconItem ? (IconItem) item : null;
                    if ((iconItem2 == null || (iconState = iconItem2.getIconState()) == null || (value = iconState.getValue()) == null || !value.isGrayOrDimState()) ? false : true) {
                        return;
                    }
                }
                LogTagBuildersKt.info(n2Var, "onAppClick() id: " + i0Var.getItem().getId() + ", event " + i0Var);
                gi.k.l(view, ParserConstants.ATTR_ICON);
                boolean z10 = i0Var instanceof e0;
                HoneyActionController honeyActionController = n2Var.f19191k;
                if (z10) {
                    PairAppsItem pairAppsItem = ((e0) i0Var).f16917m;
                    List<PairAppsItem.PairAppChildren> children = pairAppsItem.getChildren();
                    ArrayList arrayList3 = new ArrayList();
                    for (Object obj7 : children) {
                        if (!MultiWindowUtils.INSTANCE.isSupportMultiWindow(honeyPot.getContext(), ((PairAppsItem.PairAppChildren) obj7).getComponentKey())) {
                            arrayList3.add(obj7);
                        }
                    }
                    ArrayList arrayList4 = new ArrayList(cn.n.u0(arrayList3, 10));
                    Iterator it = arrayList3.iterator();
                    while (it.hasNext()) {
                        arrayList4.add(((PairAppsItem.PairAppChildren) it.next()).getLabel());
                    }
                    if (arrayList4.isEmpty()) {
                        honeyActionController.getStartPairActivity().invoke(PairAppsItem.createStartIntentMessage$default(pairAppsItem, false, false, 3, null), pairAppsItem, view);
                    } else if (honeyPot.getContext() instanceof Activity) {
                        RemovePairAppsDialog callback = new RemovePairAppsDialog().setMessage(honeyPot.getContext(), arrayList4).setCallback(new i1.a(28, n2Var, i0Var));
                        Context context4 = honeyPot.getContext();
                        gi.k.k(context4, "null cannot be cast to non-null type android.app.Activity");
                        callback.show(((Activity) context4).getFragmentManager(), "");
                    } else {
                        LogTagBuildersKt.warn(n2Var, "parentHoney context is not activity");
                    }
                } else {
                    honeyActionController.getStartShellTransition().invoke(i0Var.getItem(), view);
                }
                ((SALogging) n2Var.E.getValue()).loggingForLaunchingIcon(honeyPot.getContext(), SALogging.Constants.Screen.HOME_PAGE, "1", i0Var.getItem());
                if (i0Var.getItem() instanceof AppItem) {
                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModel), null, null, new f2(n2Var, i0Var, null), 3, null);
                    return;
                }
                return;
            case 25:
                wh.d dVar = (wh.d) obj2;
                dVar.getClass();
                String str2 = ((th.d) obj).f23066c;
                androidx.picker.widget.g gVar3 = dVar.f25057e;
                wh.c cVar5 = (wh.c) gVar3.f2606h;
                androidx.picker.widget.g gVar4 = (androidx.picker.widget.g) gVar3.f2607i;
                cVar5.f25051i.stream().forEach(new com.android.systemui.shared.condition.d(8, str2));
                ((n0.f) gVar4.f2606h).d(((rh.a) gVar4.f2607i).f21767a, new sh.f(str2));
                return;
            case 26:
                ImageView imageView = (ImageView) obj2;
                oj.k kVar = (oj.k) obj;
                gi.k.m(imageView, "$this_apply");
                gi.k.m(kVar, "this$0");
                if (view != null) {
                    InputMethodManagerHelper inputMethodManagerHelper = InputMethodManagerHelper.INSTANCE;
                    Context context5 = imageView.getContext();
                    gi.k.l(context5, "context");
                    inputMethodManagerHelper.hideKeyboard(context5, view);
                }
                androidx.activity.result.d dVar2 = kVar.f19466u;
                if (dVar2 != null) {
                    dVar2.a(new Intent("android.speech.action.RECOGNIZE_SPEECH"));
                    return;
                } else {
                    gi.k.Z("voiceResultLauncher");
                    throw null;
                }
            default:
                ImageView imageView2 = (ImageView) obj2;
                qk.c cVar6 = (qk.c) obj;
                bn.o[] oVarArr = qk.c.f20978u;
                gi.k.m(imageView2, "$this_apply");
                gi.k.m(cVar6, "this$0");
                if (view != null) {
                    InputMethodManagerHelper inputMethodManagerHelper2 = InputMethodManagerHelper.INSTANCE;
                    Context context6 = imageView2.getContext();
                    gi.k.l(context6, "context");
                    inputMethodManagerHelper2.hideKeyboard(context6, view);
                }
                androidx.activity.result.d dVar3 = cVar6.f20991s;
                if (dVar3 != null) {
                    dVar3.a(new Intent("android.speech.action.RECOGNIZE_SPEECH"));
                    return;
                } else {
                    gi.k.Z("voiceResultLauncher");
                    throw null;
                }
        }
    }

    public /* synthetic */ d(ComposableAllAppSwitchViewHolder composableAllAppSwitchViewHolder, SelectableItem selectableItem) {
        this.f24192e = 4;
        this.f24194i = composableAllAppSwitchViewHolder;
        this.f24193h = selectableItem;
    }
}
