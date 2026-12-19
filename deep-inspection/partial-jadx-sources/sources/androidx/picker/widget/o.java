package androidx.picker.widget;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.view.View;
import android.view.accessibility.AccessibilityManager;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import androidx.picker.features.composable.ActionableComposableViewHolder;
import androidx.picker.loader.select.SelectableItem;
import com.android.systemui.shared.system.MultiWindowManagerWrapper;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.data.PanelState;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.MultiWindowUtils;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.search.ui.honeypot.presentation.input.InputViewModel;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.dex.DexSupportKt;
import com.honeyspace.ui.common.dialog.RemovePairAppsDialog;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.util.EditLockPopup;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class o implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2679e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f2680h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f2681i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f2682j;

    public /* synthetic */ o(Object obj, Object obj2, int i6, Object obj3) {
        this.f2679e = i6;
        this.f2680h = obj;
        this.f2681i = obj2;
        this.f2682j = obj3;
    }

    /* JADX WARN: Code duplicated, block: B:155:0x04c1  */
    /* JADX WARN: Code duplicated, block: B:161:0x04eb  */
    /* JADX WARN: Code duplicated, block: B:192:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:54:0x018b  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        MutableLiveData<IconState> iconState;
        IconState value;
        Object next;
        x0.h doAction;
        SelectableItem selectableItemN;
        int i6 = this.f2679e;
        Object obj = this.f2682j;
        Object obj2 = this.f2681i;
        Object obj3 = this.f2680h;
        switch (i6) {
            case 0:
                u uVar = (u) obj3;
                v1.m mVar = (v1.m) obj;
                uVar.getClass();
                n2.b bVarE = uVar.e(((p2.c) ((p2.h) obj2)).f());
                if (bVarE == null) {
                    return;
                }
                a aVar = uVar.f2775m;
                if (aVar == null) {
                    if (mVar instanceof v1.b) {
                        Iterator it = nm.m.F0(((v1.b) mVar).f24191j, ActionableComposableViewHolder.class).iterator();
                        do {
                            if (it.hasNext()) {
                                next = it.next();
                                doAction = ((ActionableComposableViewHolder) next).getDoAction();
                            } else {
                                next = null;
                            }
                            if (((ActionableComposableViewHolder) next) != null) {
                                return;
                            }
                        } while (!(doAction != null ? gi.k.d(doAction.get(), Boolean.TRUE) : false));
                        if (((ActionableComposableViewHolder) next) != null) {
                            return;
                        }
                    }
                    if (uVar.f2775m == null) {
                        uVar.setOnClickListener(null);
                        return;
                    }
                    return;
                }
                n2.c cVarF = bVarE.f();
                g gVar = (g) aVar;
                SeslAppPickerSelectLayout seslAppPickerSelectLayout = (SeslAppPickerSelectLayout) gVar.f2606h;
                Context context = (Context) gVar.f2607i;
                for (n2.d dVar : seslAppPickerSelectLayout.f2333l.b()) {
                    if (dVar.f().equals(cVarF)) {
                        p2.h hVarB = seslAppPickerSelectLayout.f2328e.f2772j.b(cVarF);
                        if ((hVarB instanceof n2.f) && (selectableItemN = ((n2.f) hVarB).n()) != null) {
                            selectableItemN.setValue(Boolean.FALSE);
                        }
                        if (((AccessibilityManager) context.getSystemService("accessibility")).isEnabled()) {
                            seslAppPickerSelectLayout.f2330i.announceForAccessibility(String.format(context.getResources().getText(R.string.select_layout_unchecked_selected_app).toString(), dVar.getLabel()));
                            return;
                        }
                        return;
                    }
                }
                return;
            case 1:
                u9.h hVar = (u9.h) obj3;
                u9.c cVar = (u9.c) obj2;
                um.e eVar = (um.e) obj;
                int i10 = u9.h.f23747i;
                gi.k.m(hVar, "this$0");
                gi.k.m(cVar, "$cardItem");
                gi.k.m(eVar, "$clickAction");
                LogTagBuildersKt.info(hVar, "click to go " + cVar.f23708b + " " + cVar.f23709c);
                gi.k.l(view, "v");
                eVar.invoke(view, cVar);
                return;
            case 2:
                InputViewModel inputViewModel = (InputViewModel) obj3;
                y9.b bVar = (y9.b) obj2;
                aa.g gVar2 = (aa.g) obj;
                gi.k.m(inputViewModel, "$inputViewModel");
                gi.k.m(bVar, "$sipController");
                gi.k.m(gVar2, "this$0");
                inputViewModel.a();
                bVar.c(100L);
                gVar2.b();
                return;
            case 3:
                EditLockPopup.createSnackBar$lambda$6((x6.o) obj3, (Context) obj2, (BaseItem) obj, view);
                return;
            case 4:
                ka.q qVar = (ka.q) obj3;
                ha.e eVar2 = (ha.e) obj2;
                AppItem appItem = (AppItem) obj;
                gi.k.m(qVar, "this$0");
                gi.k.m(eVar2, "$appListItem");
                gi.k.m(appItem, "$iconItem");
                la.a aVar2 = qVar.f16340s;
                if (aVar2 == null) {
                    gi.k.Z("appListClickAction");
                    throw null;
                }
                gi.k.l(view, ParserConstants.ATTR_ICON);
                if (aVar2.a(view, eVar2)) {
                    return;
                }
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(qVar.f16329h), null, null, new ka.j(qVar, appItem, null), 3, null);
                DexSupportKt.toggleAppsForDex(qVar.f16330i, qVar.f16333l, qVar.f16334m);
                return;
            default:
                hc.h0 h0Var = (hc.h0) obj3;
                View view2 = (View) obj2;
                fc.i iVar = (fc.i) obj;
                gi.k.m(h0Var, "this$0");
                gi.k.m(view2, "$itemView");
                gi.k.m(iVar, "$item");
                HotseatViewModel hotseatViewModel = h0Var.f13301h;
                boolean z2 = hotseatViewModel.X;
                HoneyScreenManager honeyScreenManager = h0Var.f13306m;
                if (!z2 && honeyScreenManager.getCurrentHoneyScreen() != HoneyScreen.Name.HOME) {
                    LogTagBuildersKt.info(h0Var, "onAppClick() skip click item screen is not in Home");
                    return;
                }
                if (honeyScreenManager.isOnStateTransition()) {
                    LogTagBuildersKt.info(h0Var, "onAppClick() skip click item state is in transition");
                    return;
                }
                if (h0Var.f13309p.getDragging()) {
                    LogTagBuildersKt.info(h0Var, "onAppClick() skip click item in drag state");
                    return;
                }
                hotseatViewModel.w(view2);
                hotseatViewModel.v();
                boolean zIsShowQuickOption = QuickOptionUtil.Companion.isShowQuickOption();
                CombinedDexInfo combinedDexInfo = h0Var.f13311r;
                if (zIsShowQuickOption) {
                    LogTagBuildersKt.info(h0Var, "onAppClick() skip click item quickoption is showing");
                    if (combinedDexInfo.isDockedTaskbar().getValue().booleanValue()) {
                        h0Var.f13302i.close();
                        return;
                    }
                    return;
                }
                boolean z3 = iVar instanceof fc.d;
                MutableLiveData mutableLiveData = hotseatViewModel.Q;
                String str = "itemView.context";
                HoneyPot honeyPot = h0Var.f13300e;
                if (z3) {
                    MultiSelectMode multiSelectMode = (MultiSelectMode) mutableLiveData.getValue();
                    if (multiSelectMode != null && multiSelectMode.getVisibility()) {
                        LogTagBuildersKt.info(h0Var, "onAppClick() skip click item while multi select mode");
                        return;
                    }
                    if (!hotseatViewModel.S() || !Rune.Companion.getHOME_SUPPORT_TASKBAR() || !hotseatViewModel.X) {
                        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(h0Var.f13306m, AppScreen.Normal.INSTANCE, 0.0f, true, false, false, false, false, 200L, 0.0f, 378, null);
                        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(view2), null, null, new hc.n(h0Var, null), 3, null);
                        SALogging.insertEventLog$default(h0Var.h(), honeyPot.getContext(), SALogging.Constants.Screen.HOME_PAGE, SALogging.Constants.Event.ENTER_APPS, 0L, "3", null, 40, null);
                        return;
                    } else {
                        OverlayAppsHelper overlayAppsHelper = OverlayAppsHelper.INSTANCE;
                        Context context2 = view2.getContext();
                        gi.k.l(context2, "itemView.context");
                        OverlayAppsHelper.show$default(overlayAppsHelper, context2, view2, null, 0, 0, 20, null);
                        SALogging.insertEventLog$default(h0Var.h(), honeyPot.getContext(), "900", SALogging.Constants.Event.ALL_APPS_OPEN_IN_TASKBAR, 0L, null, null, 56, null);
                        return;
                    }
                }
                MultiSelectMode multiSelectMode2 = (MultiSelectMode) mutableLiveData.getValue();
                if (multiSelectMode2 != null && multiSelectMode2.getVisibility()) {
                    gi.k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                    IconView iconView = (IconView) view;
                    iconView.toggleCheckBox();
                    h0Var.s(iVar.b(), iconView.isChecked());
                    LogTagBuildersKt.info(h0Var, "onAppClick() skip click item while multi select mode");
                    return;
                }
                LogTagBuildersKt.info(h0Var, "Item Click event " + iVar.b());
                if (iVar.b() instanceof PairAppsItem) {
                    IconItem iconItemB = iVar.b();
                    IconItem iconItem = iconItemB instanceof IconItem ? iconItemB : null;
                    if ((iconItem == null || (iconState = iconItem.getIconState()) == null || (value = iconState.getValue()) == null || !value.isGrayOrDimState()) ? false : true) {
                        return;
                    }
                    gi.k.k(iconItemB, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PairAppsItem");
                    PairAppsItem pairAppsItem = (PairAppsItem) iconItemB;
                    List<PairAppsItem.PairAppChildren> children = pairAppsItem.getChildren();
                    ArrayList arrayList = new ArrayList();
                    for (Object obj4 : children) {
                        MultiWindowUtils multiWindowUtils = MultiWindowUtils.INSTANCE;
                        Context context3 = view2.getContext();
                        gi.k.l(context3, str);
                        String str2 = str;
                        if (!multiWindowUtils.isSupportMultiWindow(context3, ((PairAppsItem.PairAppChildren) obj4).getComponentKey())) {
                            arrayList.add(obj4);
                        }
                        str = str2;
                    }
                    ArrayList arrayList2 = new ArrayList(cn.n.u0(arrayList, 10));
                    Iterator it2 = arrayList.iterator();
                    while (it2.hasNext()) {
                        arrayList2.add(((PairAppsItem.PairAppChildren) it2.next()).getLabel());
                    }
                    if (arrayList2.isEmpty()) {
                        h0Var.f13307n.getStartPairActivity().invoke(PairAppsItem.createStartIntentMessage$default(pairAppsItem, hotseatViewModel.X, false, 2, null), iconItemB, view2);
                    } else if (honeyPot.getContext() instanceof Activity) {
                        RemovePairAppsDialog callback = new RemovePairAppsDialog().setMessage(honeyPot.getContext(), arrayList2).setCallback(new i1.a(19, h0Var, iVar));
                        Context context4 = honeyPot.getContext();
                        gi.k.k(context4, "null cannot be cast to non-null type android.app.Activity");
                        callback.show(((Activity) context4).getFragmentManager(), "");
                    } else {
                        Intent className = new Intent().setClassName(honeyPot.getContext(), "com.sec.android.app.launcher.taskbar.RemovePairAppsActivity");
                        gi.k.l(className, "Intent().setClassName(pa…TASKBAR_REMOVE_PAIR_APPS)");
                        className.addFlags(268468224);
                        className.putStringArrayListExtra(HoneySpaceConstants.KEY_REMOVE_PAIR_APPS_LIST, new ArrayList<>(arrayList2));
                        honeyPot.getContext().startActivity(className);
                        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(view2), null, null, new hc.w(h0Var, iVar, null), 3, null);
                    }
                }
                OverlayAppsHelper overlayAppsHelper2 = OverlayAppsHelper.INSTANCE;
                gi.k.l(view, "it");
                overlayAppsHelper2.notifyCloseOverlayApps(ViewExtensionKt.getViewScope(view), h0Var.f13303j);
                if (hotseatViewModel.S() && Rune.Companion.getHOME_SUPPORT_TASKBAR() && !combinedDexInfo.isDockedTaskbar().getValue().booleanValue()) {
                    h0Var.f13310q.hide();
                    hotseatViewModel.T(view, iVar.b());
                    view.performHapticFeedback(1);
                } else {
                    LogTagBuildersKt.info(h0Var, "onAppClick() id: " + iVar.b().getId());
                    IconItem iconItemB2 = iVar.b();
                    gi.k.m(iconItemB2, ParserConstants.TAG_ITEM);
                    if (hotseatViewModel.f7019y.isDockedTaskbar().getValue().booleanValue()) {
                        if (iconItemB2 instanceof AppItem) {
                            AppItem appItem2 = (AppItem) iconItemB2;
                            if (appItem2.isRunning()) {
                                int size = appItem2.getRunningTaskIdList().size();
                                cc.c cVar2 = hotseatViewModel.F;
                                if (size > 1) {
                                    LogTagBuildersKt.info(hotseatViewModel, "itemClick(multi window preview)");
                                    cVar2.b(view, PanelState.OPEN);
                                } else {
                                    cVar2.f4501g = true;
                                    cVar2.b(null, PanelState.CLOSE);
                                    hotseatViewModel.T(view, iconItemB2);
                                }
                            } else {
                                view.setTooltipText(null);
                                hotseatViewModel.T(view, iconItemB2);
                            }
                        } else {
                            view.setTooltipText(null);
                            hotseatViewModel.T(view, iconItemB2);
                        }
                    } else if (iconItemB2 instanceof AppItem) {
                        AppItem appItem3 = (AppItem) iconItemB2;
                        int runningTaskId = appItem3.getRunningTaskId();
                        hotseatViewModel.f7017x.getClass();
                        if (cc.f.e(runningTaskId)) {
                            MultiWindowManagerWrapper.getInstance().minimizeTaskById(appItem3.getRunningTaskId());
                        } else {
                            hotseatViewModel.f6998n.getStartShellTransition().invoke(iconItemB2, view);
                        }
                    } else {
                        hotseatViewModel.f6998n.getStartShellTransition().invoke(iconItemB2, view);
                    }
                    if (iVar.b() instanceof AppItem) {
                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel), null, null, new hc.o(h0Var, iVar, null), 3, null);
                    }
                }
                if (combinedDexInfo.isDockedTaskbar().getValue().booleanValue()) {
                    h0Var.h().loggingForLaunchingIconDeX(honeyPot.getContext(), "900", SALogging.Constants.Event.NEW_DEX_CLICK_ICON_IN_TASKBAR, iVar.c(), SALogging.Constants.Detail.NEW_DEX_HOTSEAT_ITEM_POSITION, iVar.b());
                    return;
                }
                h0Var.h().loggingForLaunchingIcon(honeyPot.getContext(), SALogging.Constants.Screen.HOME_PAGE, "2", iVar.b());
                if (hotseatViewModel.X) {
                    if (iVar.isFolderItem()) {
                        SALogging.insertEventLog$default(h0Var.h(), honeyPot.getContext(), "900", SALogging.Constants.Event.FOLDER_OPEN_IN_TASKBAR, 0L, null, null, 56, null);
                        return;
                    } else {
                        h0Var.h().loggingForLaunchingTaskbarIcon(honeyPot.getContext(), "900", iVar.b(), SALogging.Constants.Detail.LOCATION_HOTSEAT, String.valueOf(iVar.c()));
                        return;
                    }
                }
                return;
        }
    }
}
