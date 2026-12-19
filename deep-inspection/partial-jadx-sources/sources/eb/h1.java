package eb;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ObservableArrayList;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelLazy;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.sdk.AddWidgetMode;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.AppTransitionListener;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.OpenFolderMode;
import com.honeyspace.sdk.SelectMode;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.MultiSelectPanel;
import com.honeyspace.ui.common.databinding.MultiSelectPanelBinding;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.taskbar.TaskbarConstants;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderSharedViewModel;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderViewModel;
import com.sec.android.app.launcher.R;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class h1 extends o0 implements AppTransitionListener {

    @Inject
    public HoneySystemController systemController;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final PreferenceDataSource f9384u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final CombinedDexInfo f9385v;
    public final ViewModelLazy w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f9386x;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public h1(Context context, HoneySpaceInfo honeySpaceInfo, HoneySharedData honeySharedData, PreferenceDataSource preferenceDataSource, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, CombinedDexInfo combinedDexInfo) {
        super(context, honeySpaceInfo, honeySharedData, coroutineDispatcher, coroutineDispatcher2);
        gi.k.m(context, "context");
        gi.k.m(honeySpaceInfo, "spaceInfo");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(preferenceDataSource, "preferenceDataSource");
        gi.k.m(coroutineDispatcher, "defaultDispatcher");
        gi.k.m(coroutineDispatcher2, "transitionDispatcher");
        gi.k.m(combinedDexInfo, "combinedDexInfo");
        this.f9384u = preferenceDataSource;
        this.f9385v = combinedDexInfo;
        g1 g1Var = new g1(this);
        this.w = new ViewModelLazy(kotlin.jvm.internal.a0.a(FolderViewModel.class), new r9.l(this, 6), g1Var, null, 8, null);
    }

    @Override // eb.o0
    /* JADX INFO: renamed from: F, reason: merged with bridge method [inline-methods] */
    public final FolderViewModel n() {
        return (FolderViewModel) this.w.getValue();
    }

    public final void G() {
        u1 u1Var;
        u1 u1Var2;
        FrameLayout frameLayout;
        HoneyState honeyState = q().f6833p;
        mm.n nVar = null;
        if (honeyState != null) {
            LogTagBuildersKt.info(this, "openInCreateView state:" + honeyState + " " + n().d0());
            FolderViewModel folderViewModelN = n();
            folderViewModelN.p(honeyState);
            folderViewModelN.u1(1.0f, true);
            folderViewModelN.n(honeyState, 1.0f);
            folderViewModelN.o(true);
            o0.x(this, q().f6832o, honeyState, false, 8);
            k(honeyState);
            if ((q().f6833p instanceof SelectMode) && (frameLayout = (FrameLayout) getRoot().getView().findViewById(R.id.multi_select_panel)) != null) {
                frameLayout.bringToFront();
                MultiSelectPanelBinding multiSelectPanelBinding = (MultiSelectPanelBinding) DataBindingUtil.getBinding(frameLayout);
                MultiSelectPanel vm2 = multiSelectPanelBinding != null ? multiSelectPanelBinding.getVm() : null;
                if (vm2 != null) {
                    vm2.setOpenFolderId(n().f13069i);
                    ArrayList<BaseItem> selectedItems = vm2.getSelectedItems();
                    ArrayList arrayList = new ArrayList(cn.n.u0(selectedItems, 10));
                    Iterator<T> it = selectedItems.iterator();
                    while (it.hasNext()) {
                        arrayList.add(Integer.valueOf(((BaseItem) it.next()).getId()));
                    }
                    List<Honey> honeys = getHoneys();
                    ArrayList arrayList2 = new ArrayList();
                    for (Object obj : honeys) {
                        HoneyData data = ((Honey) obj).getData();
                        if (nm.m.D0(arrayList, data != null ? Integer.valueOf(data.getId()) : null)) {
                            arrayList2.add(obj);
                        }
                    }
                    ArrayList<View> arrayList3 = new ArrayList(cn.n.u0(arrayList2, 10));
                    Iterator it2 = arrayList2.iterator();
                    while (it2.hasNext()) {
                        arrayList3.add(((Honey) it2.next()).getView());
                    }
                    for (View view : arrayList3) {
                        if (view instanceof IconView) {
                            IconView iconView = (IconView) view;
                            if (!iconView.isChecked()) {
                                iconView.toggleCheckBox();
                            }
                        }
                    }
                }
            }
            u1 u1Var3 = p().f9613h;
            if (u1Var3 != null) {
                u1Var3.l(honeyState);
            }
            if (q().f6835r && (u1Var2 = p().f9613h) != null) {
                u1Var2.h();
            }
            if (q().f6836s != -1) {
                w2 w2VarP = p();
                int i6 = q().f6836s;
                u1 u1Var4 = w2VarP.f9613h;
                if (u1Var4 != null) {
                    u1Var4.setTitleEditMode(i6);
                }
            }
            if (q().f6837t && (u1Var = p().f9613h) != null) {
                u1Var.e();
            }
            nVar = mm.n.f17980a;
        }
        if (nVar == null) {
            q().c();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // eb.o0, com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        View viewCreateView = super.createView();
        if (this.f9385v.isDockedTaskbar().getValue().booleanValue() || u()) {
            q().c();
        }
        FolderViewModel folderViewModelN = n();
        if (q().f6831n == folderViewModelN.f13069i) {
            MutableStateFlow mutableStateFlow = folderViewModelN.f13077m;
            LogTagBuildersKt.info(this, "openInCreateView loading: " + mutableStateFlow.getValue() + " " + folderViewModelN.d0());
            if (((Boolean) mutableStateFlow.getValue()).booleanValue()) {
                folderViewModelN.f13081o = new b1(this, 0);
            } else {
                G();
            }
        }
        if (Rune.Companion.getSUPPORT_FOLDER_LOCK()) {
            int i6 = folderViewModelN.P;
            if (i6 == 0 || i6 == 1) {
                FlowKt.launchIn(FlowKt.onEach(OverlayAppsHelper.INSTANCE.getSyncFolderUnlockFlow(), new c1(this, null)), getHoneyPotScope());
            }
            if (n().S0()) {
                BroadcastDispatcher broadcastDispatcher = this.broadcastDispatcher;
                if (broadcastDispatcher == null) {
                    gi.k.Z("broadcastDispatcher");
                    throw null;
                }
                FlowKt.launchIn(FlowKt.flowOn(FlowKt.onEach(broadcastDispatcher.invoke("com.samsung.applock.intent.action.APPLOCKED_STATUS_CHANGED"), new d1(this, null)), Dispatchers.getMain()), getHoneyPotScope());
            }
        }
        PreferenceDataSource preferenceDataSource = this.preferenceSettings;
        if (preferenceDataSource != null) {
            FlowKt.launchIn(FlowKt.onEach(preferenceDataSource.getHomeUp().getFolderIconGrid(), new f1(this, null)), getHoneyPotScope());
            return viewCreateView;
        }
        gi.k.Z("preferenceSettings");
        throw null;
    }

    @Override // eb.o0, com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void doOnStateChangeEnd(HoneyState honeyState) {
        bb.g gVar;
        FolderIconView folderIconView;
        FolderIconView folderIconView2;
        gi.k.m(honeyState, "honeyState");
        boolean z2 = false;
        n().N = false;
        if (p().i()) {
            super.doOnStateChangeEnd(honeyState);
            if (honeyState instanceof AppScreen.FolderSelect ? true : honeyState instanceof HomeScreen.FolderSelect ? true : honeyState instanceof AppScreen.AddWidgetFolder ? true : honeyState instanceof HomeScreen.AddWidgetFolder ? true : honeyState instanceof OpenFolderMode) {
                return;
            }
            q().c();
            LogTagBuildersKt.info(this, "clear folder shared state " + n().d0());
            bb.g gVar2 = this.f9503n;
            if (gVar2 != null && (folderIconView2 = gVar2.f3688e) != null && !folderIconView2.isInTouchMode()) {
                z2 = true;
            }
            if (!z2 || (gVar = this.f9503n) == null || (folderIconView = gVar.f3688e) == null) {
                return;
            }
            folderIconView.requestFocus();
        }
    }

    @Override // eb.o0, com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void doOnStateChangeStart(HoneyState honeyState, long j10, boolean z2) {
        HoneyState honeyState2;
        gi.k.m(honeyState, "honeyState");
        if (p().i()) {
            super.doOnStateChangeStart(honeyState, j10, z2);
            if (honeyState instanceof AppScreen.FolderSelect ? true : honeyState instanceof HomeScreen.FolderSelect ? true : honeyState instanceof AppScreen.AddWidgetFolder ? true : honeyState instanceof HomeScreen.AddWidgetFolder ? true : honeyState instanceof OpenFolderMode) {
                FolderSharedViewModel folderSharedViewModelQ = q();
                if (n().P0()) {
                    if (honeyState instanceof SelectMode) {
                        honeyState2 = HomeScreen.FolderSelect.INSTANCE;
                    } else {
                        honeyState2 = honeyState instanceof AddWidgetMode ? HomeScreen.AddWidgetFolder.INSTANCE : HomeScreen.OpenFolder.INSTANCE;
                    }
                } else if (honeyState instanceof SelectMode) {
                    honeyState2 = AppScreen.FolderSelect.INSTANCE;
                } else {
                    honeyState2 = honeyState instanceof AddWidgetMode ? AppScreen.AddWidgetFolder.INSTANCE : AppScreen.OpenFolder.INSTANCE;
                }
                folderSharedViewModelQ.f6833p = honeyState2;
                LogTagBuildersKt.info(this, "set folder shared state  " + q().f6833p + " " + n().d0());
            }
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void dump(String str, PrintWriter printWriter, boolean z2) {
        MutableLiveData<IconStyle> style;
        IconStyle value;
        gi.k.m(str, "prefix");
        gi.k.m(printWriter, "writer");
        if (!z2) {
            printWriter.println(str + "    " + n().d0());
            bb.g gVar = this.f9503n;
            if (gVar != null) {
                FolderItem folderItem = gVar.f3689h;
                Integer numValueOf = (folderItem == null || (style = folderItem.getStyle()) == null || (value = style.getValue()) == null) ? null : Integer.valueOf(value.getIconSize());
                Drawable icon = gVar.f3688e.getIcon();
                printWriter.println(str + "    itemIconSize: " + numValueOf + " iconBounds: " + (icon != null ? icon.getBounds() : null));
            }
        }
        FolderViewModel folderViewModelN = n();
        folderViewModelN.getClass();
        ObservableArrayList observableArrayList = folderViewModelN.f13073k;
        if (!z2) {
            Iterator it = nm.m.R0(observableArrayList, new k0.i(26)).iterator();
            while (it.hasNext()) {
                printWriter.println(str + "      " + ((cb.n) it.next()));
            }
            return;
        }
        StringBuilder sb2 = new StringBuilder(folderViewModelN.f13095v.getValue() + " (Plus Icon = true) =");
        Iterator it2 = nm.m.R0(observableArrayList, new k0.i(25)).iterator();
        while (it2.hasNext()) {
            sb2.append(((cb.n) it2.next()).b());
            sb2.append(",");
        }
        printWriter.println(str + "    " + ((Object) dn.o.N0(sb2)));
    }

    @Override // eb.o0
    public final IconStyle o(bb.g gVar) {
        IconStyle iconStyleO = super.o(gVar);
        HomeUpDataSource.IconViewData value = this.f9384u.getHomeUp().getIconView().getValue();
        iconStyleO.setHideLabel(!n().P0() ? !(value.getHideLabel() || !value.getShowAppsLabel()) : !(value.getHideLabel() || !value.getShowHomeLabel()));
        iconStyleO.setAdjustIconSize(true);
        if (q().A == 0) {
            LogTagBuildersKt.info(this, "not set home icon size is 0 " + n().d0());
        } else {
            int i6 = n().P;
            if (i6 == 2 || i6 == 5 || i6 == 7) {
                iconStyleO.setIconSize(q().A);
                LogTagBuildersKt.info(this, "set home icon size " + iconStyleO.getIconSize() + " " + n().d0());
            }
        }
        return iconStyleO;
    }

    @Override // com.honeyspace.sdk.AppTransitionListener
    public final void onTransitionAnimEnd() {
        if (this.f9386x) {
            LogTagBuildersKt.info(this, "onTransitionAnimEnd " + n().d0());
            this.f9386x = false;
            super.v(false);
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void reapplyIconUI(IconStyle iconStyle) {
        gi.k.m(iconStyle, "oriStyle");
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void reapplyUI() {
    }

    @Override // eb.o0
    public final void v(boolean z2) {
        if (getParent() instanceof AppTransitionListener) {
            HoneySystemController honeySystemController = this.systemController;
            if (honeySystemController == null) {
                gi.k.Z("systemController");
                throw null;
            }
            if (honeySystemController.isRunning(HoneySystemController.RunningTransition.CONTENT)) {
                LogTagBuildersKt.info(this, "onItemRefreshed app transition is running " + n().d0());
                this.f9386x = true;
                return;
            }
        }
        this.f9386x = false;
        super.v(z2);
    }

    @Override // eb.o0
    public final void w(int i6, HoneyState honeyState, boolean z2, boolean z3) {
        super.w(i6, honeyState, z2, z3);
        if (p().f9613h != null) {
            FolderSharedViewModel folderSharedViewModelQ = q();
            int i10 = n().f13069i;
            int i11 = n().P;
            folderSharedViewModelQ.f6831n = i10;
            folderSharedViewModelQ.f6832o = i6;
            DisplayType currentDisplay = folderSharedViewModelQ.f6828k.getCurrentDisplay();
            folderSharedViewModelQ.f6834q = currentDisplay;
            StringBuilder sbS = android.support.v4.media.e.s("set info id: ", i10, " pageRank: ", i6, " displayType: ");
            sbS.append(currentDisplay);
            sbS.append(" container: ");
            sbS.append(i11);
            LogTagBuildersKt.info(folderSharedViewModelQ, sbS.toString());
        }
        if (n().P == 5) {
            getContext().getContentResolver().call(Uri.parse(TaskbarConstants.EDGE_PROVIDER_URI), TaskbarConstants.CLOSE_EDGE_PANEL, (String) null, new Bundle());
            BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new e1(this, null), 3, null);
        }
    }
}
