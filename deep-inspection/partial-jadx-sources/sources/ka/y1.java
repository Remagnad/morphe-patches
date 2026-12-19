package ka;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.content.Context;
import android.graphics.Point;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Property;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ObservableArrayList;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import androidx.lifecycle.ViewModelLazy;
import androidx.recyclerview.widget.t2;
import com.google.android.material.tabs.TabLayout;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.di.HoneyComponent;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.sdk.ActivityResultInfo;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.AppTransitionListener;
import com.honeyspace.sdk.FolderMode;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.ItemSearchable;
import com.honeyspace.sdk.KeyEventActionReceiver;
import com.honeyspace.sdk.NavigationModeSource;
import com.honeyspace.sdk.SupportAppscreenGrid;
import com.honeyspace.sdk.VerticalSwipeable;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.ModelItemSupplier;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.sdk.transition.CloseTarget;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.MultiSelectPanel;
import com.honeyspace.ui.common.Scrollable;
import com.honeyspace.ui.common.databinding.MultiSelectPanelBinding;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.entity.UiLifecycleObserver;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.model.WorkProfileStringCache;
import com.honeyspace.ui.common.tips.TipPopup;
import com.honeyspace.ui.common.trace.TraceUtils;
import com.honeyspace.ui.common.util.InterpolatorUtil;
import com.honeyspace.ui.common.util.PackageUtils;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistContainer;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistFastRecyclerView;
import com.honeyspace.ui.honeypots.applist.presentation.AppsMonetizeContainer;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistSharedViewModel;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.sec.android.app.launcher.R;
import com.sec.android.app.launcher.plugins.monetize.Monetize;
import dagger.hilt.EntryPoints;
import gi.k;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import ka.y1;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class y1 extends HoneyPot implements ItemSearchable, ma.d, KeyEventActionReceiver, Scrollable, AppTransitionListener, VerticalSwipeable, SupportAppscreenGrid {
    public ApplistFastRecyclerView A;
    public boolean B;
    public boolean C;

    @Inject
    public BroadcastDispatcher broadcastDispatcher;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySharedData f16409e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final QuickOptionUtil f16410h;

    @Inject
    public HoneyActionController honeyActionController;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final PreferenceDataSource f16411i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final CoverSyncHelper f16412j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final DeviceStatusSource f16413k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final WorkProfileStringCache f16414l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final HoneySpaceInfo f16415m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final CombinedDexInfo f16416n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final VibratorUtil f16417o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ja.d f16418p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final NavigationModeSource f16419q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final TaskbarUtil f16420r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final String f16421s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final ViewModelLazy f16422t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final ViewModelLazy f16423u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public ga.c f16424v;
    public ga.g w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f16425x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public TipPopup f16426y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public String f16427z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public y1(Context context, HoneySharedData honeySharedData, QuickOptionUtil quickOptionUtil, PreferenceDataSource preferenceDataSource, CoverSyncHelper coverSyncHelper, DeviceStatusSource deviceStatusSource, WorkProfileStringCache workProfileStringCache, HoneySpaceInfo honeySpaceInfo, CombinedDexInfo combinedDexInfo, VibratorUtil vibratorUtil, ja.d dVar, NavigationModeSource navigationModeSource, TaskbarUtil taskbarUtil) {
        super(context, null, 2, null);
        gi.k.m(context, "context");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(quickOptionUtil, "quickOptionUtil");
        gi.k.m(preferenceDataSource, "preferenceDataSource");
        gi.k.m(coverSyncHelper, "coverSyncHelper");
        gi.k.m(deviceStatusSource, "deviceStatusSource");
        gi.k.m(workProfileStringCache, "workProfileStringCache");
        gi.k.m(honeySpaceInfo, "spaceInfo");
        gi.k.m(combinedDexInfo, "combinedDexInfo");
        gi.k.m(vibratorUtil, "vibratorUtil");
        gi.k.m(dVar, "monetizePluginListener");
        gi.k.m(navigationModeSource, "navigationModeSource");
        gi.k.m(taskbarUtil, "taskbarUtil");
        this.f16409e = honeySharedData;
        this.f16410h = quickOptionUtil;
        this.f16411i = preferenceDataSource;
        this.f16412j = coverSyncHelper;
        this.f16413k = deviceStatusSource;
        this.f16414l = workProfileStringCache;
        this.f16415m = honeySpaceInfo;
        this.f16416n = combinedDexInfo;
        this.f16417o = vibratorUtil;
        this.f16418p = dVar;
        this.f16419q = navigationModeSource;
        this.f16420r = taskbarUtil;
        this.f16421s = "ApplistPot";
        s1 s1Var = new s1(this);
        this.f16422t = new ViewModelLazy(kotlin.jvm.internal.a0.a(ApplistViewModel.class), new r9.l(this, 2), s1Var, null, 8, null);
        q1 q1Var = new q1(this);
        r1 r1Var = new r1(this, 0);
        this.f16423u = new ViewModelLazy(kotlin.jvm.internal.a0.a(ApplistSharedViewModel.class), r1Var, q1Var, null, 8, null);
        this.f16427z = "";
        this.C = true;
    }

    public static final void a(y1 y1Var) {
        LayoutInflater layoutInflater = y1Var.getLayoutInflater();
        int i6 = ga.g.f12104i;
        ga.g gVar = (ga.g) ViewDataBinding.inflateInternal(layoutInflater, R.layout.apps_monetize, null, false, DataBindingUtil.getDefaultComponent());
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
        ga.c cVar = y1Var.f16424v;
        if (cVar == null) {
            gi.k.Z("applistContainerBinding");
            throw null;
        }
        cVar.f12091e.addView(gVar.getRoot(), layoutParams);
        gVar.c(y1Var.h());
        y1Var.w = gVar;
        ApplistViewModel applistViewModelH = y1Var.h();
        AppsMonetizeContainer appsMonetizeContainer = gVar.f12105e;
        appsMonetizeContainer.getClass();
        gi.k.m(applistViewModelH, "viewModel");
        ja.d dVar = y1Var.f16418p;
        gi.k.m(dVar, "monetizePlugin");
        appsMonetizeContainer.f6624e = applistViewModelH;
        appsMonetizeContainer.f6625h = dVar;
    }

    public static final void b(y1 y1Var, boolean z2) {
        BuildersKt__Builders_commonKt.launch$default(y1Var.getHoneyPotScope(), null, null, new j0(y1Var, z2, null), 3, null);
    }

    public static final void d(y1 y1Var) {
        ga.c cVar = y1Var.f16424v;
        if (cVar == null) {
            gi.k.Z("applistContainerBinding");
            throw null;
        }
        TabLayout tabLayout = cVar.f12094j.f12100e;
        gi.k.l(tabLayout, "applistContainerBinding.…Button.workspaceTabLayout");
        int tabCount = tabLayout.getTabCount();
        for (int i6 = 0; i6 < tabCount; i6++) {
            z6.g gVarL = tabLayout.l(i6);
            if (gVarL != null && gi.k.d(gVarL.f26219a, "Monetize")) {
                if (gVarL.f26225g != tabLayout) {
                    throw new IllegalArgumentException("Tab does not belong to this TabLayout.");
                }
                int i10 = gVarL.f26223e;
                z6.g gVar = tabLayout.f5258k;
                int i11 = gVar != null ? gVar.f26223e : 0;
                tabLayout.p(i10);
                ArrayList arrayList = tabLayout.f5256j;
                z6.g gVar2 = (z6.g) arrayList.remove(i10);
                if (gVar2 != null) {
                    gVar2.f26225g = null;
                    gVar2.f26226h = null;
                    gVar2.f26219a = null;
                    gVar2.f26220b = null;
                    gVar2.f26227i = -1;
                    gVar2.f26221c = null;
                    gVar2.f26222d = null;
                    gVar2.f26223e = -1;
                    gVar2.f26224f = null;
                    gVar2.f26228j = null;
                    TabLayout.f5244r0.b(gVar2);
                }
                int size = arrayList.size();
                for (int i12 = i10; i12 < size; i12++) {
                    ((z6.g) arrayList.get(i12)).f26223e = i12;
                }
                if (i11 == i10) {
                    tabLayout.q(arrayList.isEmpty() ? null : (z6.g) arrayList.get(Math.max(0, i10 - 1)), true);
                }
            }
        }
        if (tabLayout.getTabCount() <= 1) {
            tabLayout.o();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final void e(y1 y1Var, String str) {
        y1Var.getClass();
        int i6 = Integer.parseInt((String) dn.n.D0(str, new String[]{"x"}).get(0));
        int i10 = Integer.parseInt((String) dn.n.D0(str, new String[]{"x"}).get(1));
        if ((y1Var.h().f6660j0 == i6 && y1Var.h().f6663k0 == i10) || ((Boolean) y1Var.h().G.getValue()).booleanValue()) {
            return;
        }
        ga.c cVar = y1Var.f16424v;
        if (cVar == null) {
            gi.k.Z("applistContainerBinding");
            throw null;
        }
        int currentPage = cVar.f12092h.getCurrentPage();
        ApplistViewModel applistViewModelH = y1Var.h();
        applistViewModelH.getClass();
        LogTagBuildersKt.info(applistViewModelH, "startChangeGrid");
        applistViewModelH.C0 = true;
        y1Var.p(300L, new u1(y1Var, i6, i10, currentPage));
    }

    public static final void f(y1 y1Var, boolean z2, boolean z3) {
        ga.c cVar = y1Var.f16424v;
        if (cVar == null) {
            gi.k.Z("applistContainerBinding");
            throw null;
        }
        cVar.f12092h.setVisibility(z3 ? 8 : 0);
        cVar.f12093i.pageIndicator.setVisibility((!z3 && gi.k.d(y1Var.h().R0.getValue(), Boolean.TRUE)) ? 0 : 8);
        cVar.f12095k.setVisibility((!z3 && z2 && y1Var.f16414l.getSupportKnox()) ? 0 : 8);
        ga.g gVar = y1Var.w;
        View root = gVar != null ? gVar.getRoot() : null;
        if (root == null) {
            return;
        }
        root.setVisibility(z3 ? 0 : 8);
    }

    public static ha.o i() {
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isTabletModel()) {
            return ha.o.TABLET;
        }
        if (companion.isFoldModel()) {
            return ha.o.FOLD;
        }
        return companion.isFlipModel() ? ha.o.FLIP : ha.o.PHONE;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void announceForShow() {
        ApplistFastRecyclerView applistFastRecyclerView = this.A;
        if (applistFastRecyclerView != null) {
            applistFastRecyclerView.announcePageInfo(true, false);
        } else {
            gi.k.Z("applistFastRecyclerView");
            throw null;
        }
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final void cancelScroll() {
        Scrollable.DefaultImpls.cancelScroll(this);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void changeState(HoneyState honeyState, float f10) {
        ha.n nVar;
        ha.n nVar2;
        ha.n nVar3;
        ha.n nVar4;
        gi.k.m(honeyState, "honeyState");
        ApplistViewModel applistViewModelH = h();
        applistViewModelH.getClass();
        boolean zD = gi.k.d(honeyState, AppScreen.AddWidgetFolder.INSTANCE) ? true : gi.k.d(honeyState, AppScreen.FolderSelect.INSTANCE);
        MutableLiveData mutableLiveData = applistViewModelH.f6646d0;
        if (zD) {
            mutableLiveData.setValue(Float.valueOf(0.0f));
        } else if (!gi.k.d(honeyState, AppScreen.OpenFolder.INSTANCE)) {
            boolean zD2 = gi.k.d(honeyState, AppScreen.Grid.INSTANCE);
            MutableLiveData mutableLiveData2 = applistViewModelH.J1;
            MutableLiveData mutableLiveData3 = applistViewModelH.U;
            MutableLiveData mutableLiveData4 = applistViewModelH.S;
            MutableLiveData mutableLiveData5 = applistViewModelH.O;
            if (zD2) {
                applistViewModelH.f6691t1.setValue(Float.valueOf(f10 * 1.0f));
                ha.q qVar = (ha.q) applistViewModelH.J().getValue();
                if (qVar != null && (nVar4 = qVar.f12997p) != null) {
                    mutableLiveData5.setValue(Float.valueOf(1.0f - ((1.0f - nVar4.u()) * f10)));
                    float f11 = applistViewModelH.Q;
                    mutableLiveData4.setValue(Float.valueOf(f11 - ((f11 - nVar4.v()) * f10)));
                    float f12 = applistViewModelH.R;
                    mutableLiveData3.setValue(Float.valueOf(f12 - ((f12 - ((Number) nVar4.B.getValue()).floatValue()) * f10)));
                    MutableLiveData mutableLiveData6 = applistViewModelH.f6701x1;
                    int i6 = applistViewModelH.f6707z1;
                    mutableLiveData6.setValue(Integer.valueOf((int) (i6 - ((i6 - nVar4.o()) * f10))));
                    MutableLiveData mutableLiveData7 = applistViewModelH.A1;
                    int i10 = applistViewModelH.C1;
                    mutableLiveData7.setValue(Integer.valueOf((int) (i10 - ((i10 - nVar4.o()) * f10))));
                }
                ha.q qVar2 = (ha.q) applistViewModelH.J().getValue();
                if (qVar2 != null && (nVar3 = qVar2.f12997p) != null) {
                    MutableLiveData mutableLiveData8 = applistViewModelH.D1;
                    int i11 = applistViewModelH.F1;
                    mutableLiveData8.setValue(Integer.valueOf((int) (i11 - ((i11 + 0) * f10))));
                    MutableLiveData mutableLiveData9 = applistViewModelH.G1;
                    int i12 = applistViewModelH.I1;
                    mutableLiveData9.setValue(Integer.valueOf((int) (i12 - ((i12 - nVar3.p()) * f10))));
                }
                ha.q qVar3 = (ha.q) applistViewModelH.J().getValue();
                if (qVar3 != null && (nVar2 = qVar3.f12997p) != null) {
                    MutableLiveData mutableLiveData10 = applistViewModelH.f6640a0;
                    float f13 = applistViewModelH.f6644c0;
                    mutableLiveData10.setValue(Float.valueOf(f13 - ((f13 - nVar2.t()) * f10)));
                    int i13 = applistViewModelH.L1;
                    mutableLiveData2.setValue(Integer.valueOf((int) (i13 - ((i13 - ((Number) nVar2.f12974s.getValue()).intValue()) * f10))));
                }
            } else if (gi.k.d(honeyState, AppScreen.Select.INSTANCE)) {
                ha.q qVar4 = (ha.q) applistViewModelH.J().getValue();
                if (qVar4 != null && (nVar = qVar4.f12997p) != null) {
                    float f14 = applistViewModelH.N;
                    mutableLiveData5.setValue(Float.valueOf(f14 - ((f14 - nVar.f12968m) * f10)));
                    float f15 = applistViewModelH.R;
                    mutableLiveData3.setValue(Float.valueOf(f15 - ((f15 - ((Number) nVar.A.getValue()).floatValue()) * f10)));
                    int i14 = applistViewModelH.L1;
                    mutableLiveData2.setValue(Integer.valueOf((int) (i14 - ((i14 - nVar.F()) * f10))));
                }
            } else {
                AppScreen.Drag drag = AppScreen.Drag.INSTANCE;
                if (!gi.k.d(honeyState, drag) && !gi.k.d(applistViewModelH.f6695v0, drag)) {
                    if (gi.k.c((Float) mutableLiveData4.getValue(), 0.0f)) {
                        mutableLiveData4.setValue(Float.valueOf(0.0f));
                    } else {
                        mutableLiveData4.setValue(Float.valueOf((1 - f10) * applistViewModelH.Q));
                    }
                }
                applistViewModelH.J0(f10);
            }
        } else if (gi.k.c((Float) mutableLiveData.getValue(), 0.0f)) {
            HoneyState honeyState2 = applistViewModelH.f6695v0;
            if ((honeyState2 instanceof AppScreen.AddWidgetFolder) || (honeyState2 instanceof AppScreen.FolderSelect)) {
                mutableLiveData.setValue(Float.valueOf(0.0f));
            } else {
                mutableLiveData.setValue(Float.valueOf(1 - f10));
            }
        } else {
            mutableLiveData.setValue(Float.valueOf(1.0f - InterpolatorUtil.Companion.getDEACCEL_2_INTERPOLATOR().getInterpolation(f10)));
        }
        Iterator<T> it = getHoneys().iterator();
        while (it.hasNext()) {
            ((Honey) it.next()).changeState(honeyState, f10);
        }
        if (getAccessibilityUtils().isAccessibilityEnabled()) {
            ApplistFastRecyclerView applistFastRecyclerView = this.A;
            if (applistFastRecyclerView == null) {
                gi.k.Z("applistFastRecyclerView");
                throw null;
            }
            LogTagBuildersKt.info(applistFastRecyclerView, "updateAccessibility, state=" + honeyState);
            if (gi.k.d(honeyState, AppScreen.Grid.INSTANCE) ? true : honeyState instanceof FolderMode) {
                FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = applistFastRecyclerView.getAdapter();
                if (adapter != null) {
                    adapter.updatePageAccessibility(2);
                }
                FastRecyclerView.FastRecyclerViewAdapter<t2> adapter2 = applistFastRecyclerView.getAdapter();
                if (adapter2 != null) {
                    adapter2.updateItemAccessibility(4);
                    return;
                }
                return;
            }
            if (gi.k.d(honeyState, AppScreen.Normal.INSTANCE)) {
                FastRecyclerView.FastRecyclerViewAdapter<t2> adapter3 = applistFastRecyclerView.getAdapter();
                if (adapter3 != null) {
                    adapter3.updatePageAccessibility(2);
                }
                FastRecyclerView.FastRecyclerViewAdapter<t2> adapter4 = applistFastRecyclerView.getAdapter();
                if (adapter4 != null) {
                    adapter4.updateItemAccessibility(1);
                }
            }
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void clearHoneys() {
        if (gi.k.d(h().f6695v0, AppScreen.Drag.INSTANCE)) {
            ApplistFastRecyclerView applistFastRecyclerView = this.A;
            if (applistFastRecyclerView == null) {
                gi.k.Z("applistFastRecyclerView");
                throw null;
            }
            applistFastRecyclerView.cancelDragAndDrop();
            h().f6671n.gotoScreen(AppScreen.Normal.INSTANCE);
        }
        super.clearHoneys();
    }

    /* JADX WARN: Code duplicated, block: B:25:0x00d0  */
    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        Continuation continuation;
        MutableSharedFlow event;
        Flow flowOnEach;
        Continuation continuation2;
        Flow flowOnEach2;
        Flow flowOnEach3;
        Flow flowOnEach4;
        Flow flowOnEach5;
        Flow flowOnEach6;
        Flow flowOnEach7;
        MutableSharedFlow event2;
        Flow flowOnEach8;
        Flow flowOnEach9;
        Flow flowOnEach10;
        Flow flowOnEach11;
        Flow flowOnEach12;
        Flow flowOnEach13;
        Flow flowOnEach14;
        Flow flowOnEach15;
        Flow flowOnEach16;
        Flow flowOnEach17;
        MutableSharedFlow event3;
        Flow flowOnEach18;
        Flow flowOnEach19;
        MutableSharedFlow event4;
        Flow flowOnEach20;
        LogTagBuildersKt.info(this, "createView itemId=" + getHoneyData().getId() + " screen:" + getHoneyScreenManager().getCurrentHoneyScreen());
        if (j()) {
            h().f6664k1 = j();
            FlowKt.launchIn(FlowKt.onEach(h().f6661j1, new c1(this, null)), getHoneyPotScope());
        }
        LayoutInflater layoutInflater = getLayoutInflater();
        int i6 = ga.c.f12090n;
        ga.c cVar = (ga.c) ViewDataBinding.inflateInternal(layoutInflater, R.layout.applist_container, null, false, DataBindingUtil.getDefaultComponent());
        gi.k.l(cVar, "inflate(layoutInflater)");
        this.f16424v = cVar;
        ApplistViewModel applistViewModelH = h();
        applistViewModelH.getClass();
        StringBuffer stringBuffer = new StringBuffer("initGrid");
        Rune.Companion companion = Rune.Companion;
        boolean support_foldable_cover_home = companion.getSUPPORT_FOLDABLE_COVER_HOME();
        PreferenceDataSource preferenceDataSource = applistViewModelH.f6659j;
        if (support_foldable_cover_home) {
            if (applistViewModelH.f6677p.isCoverState(applistViewModelH.f6664k1) || applistViewModelH.f6683r.isCoverSyncedDisplay(applistViewModelH.f6664k1)) {
                stringBuffer.append(" cover");
                StateFlow<Integer> applistCellXForCover = preferenceDataSource.getApplistCellXForCover();
                applistViewModelH.f6660j0 = applistCellXForCover != null ? applistCellXForCover.getValue().intValue() : 4;
                StateFlow<Integer> applistCellYForCover = preferenceDataSource.getApplistCellYForCover();
                applistViewModelH.f6663k0 = applistCellYForCover != null ? applistCellYForCover.getValue().intValue() : 5;
            } else {
                applistViewModelH.f6660j0 = preferenceDataSource.getApplistCellX().getValue().intValue();
                applistViewModelH.f6663k0 = preferenceDataSource.getApplistCellY().getValue().intValue();
            }
        } else {
            applistViewModelH.f6660j0 = preferenceDataSource.getApplistCellX().getValue().intValue();
            applistViewModelH.f6663k0 = preferenceDataSource.getApplistCellY().getValue().intValue();
        }
        LogTagBuildersKt.infoToFile$default(applistViewModelH, applistViewModelH.f6648e, ViewModelKt.getViewModelScope(applistViewModelH), ((Object) stringBuffer) + " " + applistViewModelH.f6660j0 + " x " + applistViewModelH.f6663k0, null, 8, null);
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(applistViewModelH), null, null, new ma.l0(applistViewModelH, null), 3, null);
        PreferenceDataSource preferenceDataSource2 = this.f16411i;
        String value = preferenceDataSource2.getApplistSortType().getValue();
        gi.k.m(value, "<set-?>");
        applistViewModelH.f6667l1 = value;
        boolean zD = gi.k.d(preferenceDataSource2.getApplistSortType().getValue(), PreferenceDataSource.SortType.ALPHABETIC_GRID.name());
        ha.r rVar = ha.r.ALL_AT_ONCE;
        if (!zD && !gi.k.d(g().f6631k, AppScreen.Grid.INSTANCE) && !gi.k.d(g().f6631k, AppScreen.CleanUp.INSTANCE)) {
            if (!j()) {
                rVar = ha.r.ALL_BY_PAGE;
            } else if (this.f16415m.isHomeOnlySpace()) {
                rVar = ha.r.ALL_AT_HOME;
            } else if (gi.k.d(preferenceDataSource2.getApplistSortType().getValue(), PreferenceDataSource.SortType.CUSTOM_GRID.name())) {
                rVar = ha.r.ONLY_DEFAULT;
            }
        }
        applistViewModelH.f6699x = rVar;
        ApplistSharedViewModel applistSharedViewModelG = g();
        DeviceStatusSource deviceStatusSource = applistSharedViewModelG.deviceStatusSource;
        if (deviceStatusSource == null) {
            gi.k.Z("deviceStatusSource");
            throw null;
        }
        boolean zIsMainState$default = DeviceStatusSource.DefaultImpls.isMainState$default(deviceStatusSource, false, 1, null);
        Integer[] numArr = applistSharedViewModelG.f6627e;
        applistViewModelH.f6702y = (zIsMainState$default ? numArr[0] : numArr[1]).intValue();
        applistViewModelH.T0 = g().f6628h;
        applistViewModelH.U0 = g().f6629i;
        String str = g().f6630j;
        gi.k.m(str, "<set-?>");
        applistViewModelH.V0 = str;
        cVar.f12095k.setVisibility(applistViewModelH.T0 && this.f16414l.getSupportKnox() ? 0 : 8);
        if (!applistViewModelH.f6664k1) {
            FlowKt.launchIn(FlowKt.onEach(((fa.q) applistViewModelH.f6654h).f10939v, new ma.o0(applistViewModelH, null)), ViewModelKt.getViewModelScope(applistViewModelH));
            boolean support_folder_lock = companion.getSUPPORT_FOLDER_LOCK();
            HoneySharedData honeySharedData = applistViewModelH.f6668m;
            if (support_folder_lock && (event4 = HoneySharedDataKt.getEvent(honeySharedData, "AddLockedAppFromFolder")) != null && (flowOnEach20 = FlowKt.onEach(event4, new ma.k0(applistViewModelH, null))) != null) {
                FlowKt.launchIn(flowOnEach20, ViewModelKt.getViewModelScope(applistViewModelH));
            }
            MutableSharedFlow event5 = HoneySharedDataKt.getEvent(honeySharedData, "UpdateOMCItems");
            if (event5 != null && (flowOnEach19 = FlowKt.onEach(event5, new ma.n0(applistViewModelH, null))) != null) {
                FlowKt.launchIn(flowOnEach19, ViewModelKt.getViewModelScope(applistViewModelH));
            }
            if (companion.getAPPS_SUPPORT_DISCOVER_TAB() && (event3 = HoneySharedDataKt.getEvent(honeySharedData, "MonetizePluginConnected")) != null && (flowOnEach18 = FlowKt.onEach(event3, new ma.m0(applistViewModelH, null))) != null) {
                FlowKt.launchIn(flowOnEach18, ViewModelKt.getViewModelScope(applistViewModelH));
            }
        }
        applistViewModelH.f6705z = getHoneyData().getId();
        ha.o oVarI = i();
        LogTagBuildersKt.info(applistViewModelH, "deviceType: " + oVarI);
        Context context = getContext();
        boolean zJ = j();
        CoverSyncHelper coverSyncHelper = this.f16412j;
        DeviceStatusSource deviceStatusSource2 = this.f16413k;
        Point point = new Point(applistViewModelH.f6660j0, applistViewModelH.f6663k0);
        ApplistFastRecyclerView applistFastRecyclerView = cVar.f12092h;
        applistViewModelH.x0(new ha.q(context, zJ, coverSyncHelper, oVarI, deviceStatusSource2, point, applistFastRecyclerView.getVisibleCount(), applistViewModelH.V(), this.f16420r));
        Context context2 = getContext();
        CoroutineScope honeyPotScope = getHoneyPotScope();
        ha.q qVar = applistViewModelH.A;
        WindowBounds windowBoundsC = qVar != null ? qVar.c() : null;
        DeviceStatusSource deviceStatusSource3 = this.f16413k;
        DisplayType currentDisplay = deviceStatusSource3.getCurrentDisplay();
        DisplayType currentApplicationDisplay = deviceStatusSource3.getCurrentApplicationDisplay();
        boolean zIsCoverState$default = DeviceStatusSource.DefaultImpls.isCoverState$default(deviceStatusSource3, false, 1, null);
        ha.q qVar2 = applistViewModelH.A;
        LogTagBuildersKt.infoToFile$default(applistViewModelH, context2, honeyPotScope, "windowBounds: " + windowBoundsC + ", deviceType: " + oVarI + ", currentDisplay: " + currentDisplay + ", currentApplicationDisplay: " + currentApplicationDisplay + ", isCoverState(): " + zIsCoverState$default + ", layoutStyleInfo: " + (qVar2 != null ? qVar2.f12997p : null) + ", iconStyleInfo: " + (qVar2 != null ? qVar2.f12999r : null), null, 8, null);
        h().f6673n1 = this;
        HoneyState honeyState = g().f6631k;
        gi.k.m(honeyState, "honeyState");
        applistViewModelH.f6646d0.setValue(gi.k.d(honeyState, AppScreen.OpenFolder.INSTANCE) ? true : gi.k.d(honeyState, AppScreen.FolderSelect.INSTANCE) ? Float.valueOf(0.0f) : Float.valueOf(1.0f));
        HoneyState honeyState2 = g().f6631k;
        gi.k.m(honeyState2, "<set-?>");
        applistViewModelH.f6695v0 = honeyState2;
        LogTagBuildersKt.info(applistViewModelH, "currentState " + honeyState2);
        h().W1 = g().f6639s;
        cVar.d(applistViewModelH);
        HoneyComponent hiltComponent = getHiltComponent();
        if (hiltComponent != null) {
            gl.q qVar3 = ((gl.o) ((z1) EntryPoints.get(hiltComponent, z1.class))).f12314f;
            applistFastRecyclerView.coverSyncHelper = (CoverSyncHelper) qVar3.Y0.get();
            applistFastRecyclerView.preferenceDataSource = qVar3.f12349d;
        }
        getDaggerComponent();
        cVar.c(applistFastRecyclerView.getFrViewModel());
        applistFastRecyclerView.observePageMoved(this);
        this.A = applistFastRecyclerView;
        Context context3 = getContext();
        ApplistViewModel applistViewModelH2 = h();
        HoneyActionController honeyActionController = this.honeyActionController;
        if (honeyActionController == null) {
            gi.k.Z("honeyActionController");
            throw null;
        }
        applistFastRecyclerView.setAdapter(new q(context3, applistViewModelH2, this, this, honeyActionController, this.f16410h, getHoneyPotScope(), this.f16409e, this.f16417o, getAccessibilityUtils()));
        FlowKt.launchIn(FlowKt.onEach(h().N0, new x1(this, null)), getHoneyPotScope());
        boolean zJ2 = j();
        HoneySharedData honeySharedData2 = this.f16409e;
        if (!zJ2) {
            LogTagBuildersKt.info(this, "setSharedEventHandler()");
            MutableSharedFlow event6 = HoneySharedDataKt.getEvent(honeySharedData2, "StartCleanUp");
            if (event6 != null && (flowOnEach17 = FlowKt.onEach(event6, new k1(this, null))) != null) {
                FlowKt.launchIn(flowOnEach17, getHoneyPotScope());
            }
            FlowKt.launchIn(FlowKt.onEach(FlowKt.drop(preferenceDataSource2.getHomeUp().getApplistGrid(), 1), new l1(this, null)), getHoneyPotScope());
            MutableSharedFlow event7 = HoneySharedDataKt.getEvent(honeySharedData2, "UpdateApplistGrid");
            if (event7 != null && (flowOnEach16 = FlowKt.onEach(event7, new m1(this, null))) != null) {
                FlowKt.launchIn(flowOnEach16, getHoneyPotScope());
            }
            MutableSharedFlow event8 = HoneySharedDataKt.getEvent(honeySharedData2, "CreateApplistFolder");
            if (event8 != null && (flowOnEach15 = FlowKt.onEach(event8, new t0(this, null))) != null) {
                FlowKt.launchIn(flowOnEach15, getHoneyPotScope());
            }
            MutableSharedFlow event9 = HoneySharedDataKt.getEvent(honeySharedData2, "RemoveFolder");
            if (event9 != null && (flowOnEach14 = FlowKt.onEach(event9, new e1(this, null))) != null) {
                FlowKt.launchIn(flowOnEach14, getHoneyPotScope());
            }
            MutableSharedFlow event10 = HoneySharedDataKt.getEvent(honeySharedData2, "LocateApp");
            if (event10 != null && (flowOnEach13 = FlowKt.onEach(event10, new w0(this, null))) != null) {
                FlowKt.launchIn(flowOnEach13, getHoneyPotScope());
            }
            MutableSharedFlow event11 = HoneySharedDataKt.getEvent(honeySharedData2, "HideApps");
            if (event11 != null && (flowOnEach12 = FlowKt.onEach(event11, new v0(this, null))) != null) {
                FlowKt.launchIn(flowOnEach12, getHoneyPotScope());
            }
            MutableSharedFlow event12 = HoneySharedDataKt.getEvent(honeySharedData2, "AddFolderItem");
            if (event12 != null && (flowOnEach11 = FlowKt.onEach(event12, new p0(this, null))) != null) {
                FlowKt.launchIn(flowOnEach11, getHoneyPotScope());
            }
            MutableSharedFlow event13 = HoneySharedDataKt.getEvent(honeySharedData2, "GoToWorkspaceTab");
            if (event13 != null && (flowOnEach10 = FlowKt.onEach(event13, new u0(this, null))) != null) {
                FlowKt.launchIn(flowOnEach10, getHoneyPotScope());
            }
            MutableSharedFlow event14 = HoneySharedDataKt.getEvent(honeySharedData2, "ResetEducationWorkPref");
            if (event14 != null && (flowOnEach9 = FlowKt.onEach(event14, new g1(this, null))) != null) {
                FlowKt.launchIn(flowOnEach9, getHoneyPotScope());
            }
            if (this.f16416n.isDockedTaskbar().getValue().booleanValue() && (event2 = HoneySharedDataKt.getEvent(honeySharedData2, "OpenDexDockedFolder")) != null && (flowOnEach8 = FlowKt.onEach(event2, new z0(this, null))) != null) {
                FlowKt.launchIn(flowOnEach8, getHoneyPotScope());
            }
            MutableSharedFlow event15 = HoneySharedDataKt.getEvent(honeySharedData2, "OpenQuickOption");
            if (event15 != null && (flowOnEach7 = FlowKt.onEach(event15, new b1(this, null))) != null) {
                FlowKt.launchIn(flowOnEach7, getHoneyPotScope());
            }
            MutableSharedFlow event16 = HoneySharedDataKt.getEvent(honeySharedData2, "CloseQuickOption");
            if (event16 != null && (flowOnEach6 = FlowKt.onEach(event16, new s0(this, null))) != null) {
                FlowKt.launchIn(flowOnEach6, getHoneyPotScope());
            }
            MutableSharedFlow event17 = HoneySharedDataKt.getEvent(honeySharedData2, "AddToApps");
            if (event17 != null && (flowOnEach5 = FlowKt.onEach(event17, new q0(this, null))) != null) {
                FlowKt.launchIn(flowOnEach5, getHoneyPotScope());
            }
            MutableSharedFlow event18 = HoneySharedDataKt.getEvent(honeySharedData2, "AccessibilityMoveItem");
            if (event18 != null && (flowOnEach4 = FlowKt.onEach(event18, new o0(this, null))) != null) {
                FlowKt.launchIn(flowOnEach4, getHoneyPotScope());
            }
            MutableSharedFlow event19 = HoneySharedDataKt.getEvent(honeySharedData2, "RemoveFromApp");
            if (event19 != null && (flowOnEach3 = FlowKt.onEach(event19, new f1(this, null))) != null) {
                FlowKt.launchIn(flowOnEach3, getHoneyPotScope());
            }
            FlowKt.launchIn(FlowKt.onEach(preferenceDataSource2.getHomeUp().getPageLooping(), new h1(this, null)), getHoneyPotScope());
            FlowKt.launchIn(FlowKt.onEach(preferenceDataSource2.getHomeUp().getIconView(), new i1(this, null)), getHoneyPotScope());
        }
        this.B = PackageUtils.INSTANCE.isPluginPackageExist(getContext(), Monetize.ACTION);
        int i10 = 2;
        if (k()) {
            LogTagBuildersKt.info(this, "observer setup");
            h().f6657i0.observe(this, new com.honeyspace.ui.common.d(i10, new androidx.compose.ui.platform.e(26, this)));
            FlowKt.launchIn(FlowKt.onEach(h().K0, new v1(this, null)), getHoneyPotScope());
            if (j() || getHoneySpaceInfo().isEasySpace()) {
                continuation2 = null;
            } else {
                LogTagBuildersKt.info(this, "registerMonetize()");
                continuation2 = null;
                FlowKt.launchIn(FlowKt.onEach(h().I0, new n0(this, null)), getHoneyPotScope());
            }
            MutableSharedFlow event20 = HoneySharedDataKt.getEvent(honeySharedData2, "AppDiscover");
            if (event20 != null && (flowOnEach2 = FlowKt.onEach(event20, new o1(this, continuation2))) != null) {
                FlowKt.launchIn(flowOnEach2, getHoneyPotScope());
            }
            ApplistViewModel applistViewModelH3 = h();
            applistViewModelH3.getClass();
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(applistViewModelH3), null, null, new ma.g1(applistViewModelH3, null), 3, null);
            BroadcastDispatcher broadcastDispatcher = this.broadcastDispatcher;
            if (broadcastDispatcher == null) {
                gi.k.Z("broadcastDispatcher");
                throw null;
            }
            continuation = null;
            FlowKt.launchIn(FlowKt.onEach(broadcastDispatcher.invoke("android.intent.action.SCREEN_OFF"), new k0(this, null)), getHoneyPotScope());
        } else {
            continuation = null;
        }
        FlowKt.launchIn(FlowKt.onEach(h().E0, new a1(this, continuation)), getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(h().F0, new x0(this, continuation)), getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(h().G0, new r0(this, continuation)), getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(h().X0, new n1(this, continuation)), getHoneyPotScope());
        if (k() && (event = HoneySharedDataKt.getEvent(honeySharedData2, "ShowBadgeForDiscoverTab")) != null && (flowOnEach = FlowKt.onEach(event, new p1(this, continuation))) != null) {
            FlowKt.launchIn(flowOnEach, getHoneyPotScope());
        }
        FlowKt.launchIn(FlowKt.onEach(preferenceDataSource2.getApplistSortType(), new j1(this, continuation)), getHoneyPotScope());
        FastRecyclerViewModel frViewModel = applistFastRecyclerView.getFrViewModel();
        if (j()) {
            frViewModel.setState(8);
        } else {
            frViewModel.setState(2);
        }
        ApplistViewModel applistViewModelH4 = h();
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = applistFastRecyclerView.getAdapter();
        ApplistContainer applistContainer = cVar.f12091e;
        applistContainer.getClass();
        gi.k.m(applistViewModelH4, "viewModel");
        NavigationModeSource navigationModeSource = this.f16419q;
        gi.k.m(navigationModeSource, "navigationModeSource");
        applistContainer.f6607h = applistViewModelH4;
        applistContainer.f6609j = adapter;
        applistContainer.f6608i = navigationModeSource;
        applistFastRecyclerView.setup(h());
        FlowKt.launchIn(FlowKt.onEach(h().f6679p1, new g0(cVar, this, null)), getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(h().G, new i0(cVar, this, null)), getHoneyPotScope());
        if (j()) {
            Rect insets = applistFastRecyclerView.getInsets();
            insets.set(insets.left, insets.top, insets.right, applistFastRecyclerView.getWindowBounds().getSystemInsets().bottom);
        }
        FlowKt.launchIn(FlowKt.onEach(h().G, new m0(this, null)), getHoneyPotScope());
        h().f0.observe(this, new com.honeyspace.ui.common.d(1, new a2.c(15, cVar, this)));
        FlowKt.launchIn(FlowKt.onEach(h().G, new w1(this, null)), getHoneyPotScope());
        cVar.setLifecycleOwner(this);
        if (gi.k.d(g().f6631k, AppScreen.Grid.INSTANCE)) {
            ApplistViewModel applistViewModelH5 = h();
            int i11 = g().f6633m;
            int i12 = g().f6634n;
            applistViewModelH5.f6706z0 = applistViewModelH5.f6660j0;
            applistViewModelH5.A0 = applistViewModelH5.f6663k0;
            applistViewModelH5.f6660j0 = i11;
            applistViewModelH5.f6663k0 = i12;
            ApplistViewModel applistViewModelH6 = h();
            ArrayList arrayList = g().f6635o;
            ArrayList arrayList2 = g().f6636p;
            ArrayList arrayList3 = g().f6637q;
            applistViewModelH6.getClass();
            gi.k.m(arrayList, "existingItems");
            gi.k.m(arrayList2, "existingOtherUserItems");
            gi.k.m(arrayList3, "existingBackupItems");
            applistViewModelH6.f6670m1 = 0;
            ObservableArrayList observableArrayList = applistViewModelH6.C;
            observableArrayList.clear();
            ArrayList arrayList4 = applistViewModelH6.E;
            arrayList4.clear();
            ArrayList arrayList5 = applistViewModelH6.f6703y0;
            arrayList5.clear();
            observableArrayList.addAll(arrayList);
            arrayList4.addAll(arrayList2);
            arrayList5.addAll(arrayList3);
            if (!arrayList4.isEmpty()) {
                applistViewModelH6.B0();
            }
            applistViewModelH6.j0();
            MutableStateFlow mutableStateFlow = applistViewModelH6.f6676o1;
            if (!((Boolean) mutableStateFlow.getValue()).booleanValue()) {
                mutableStateFlow.setValue(Boolean.TRUE);
            }
            applistViewModelH6.F.setValue(Boolean.FALSE);
            if (applistViewModelH6.B()) {
                applistViewModelH6.D0(true);
                applistViewModelH6.f6655h0.e();
            }
        } else {
            ApplistViewModel applistViewModelH7 = h();
            boolean z2 = getHoneyScreenManager().getCurrentHoneyScreen() == HoneyScreen.Name.APPS || j();
            Bundle bundleData = getHoneyData().getBundleData();
            boolean z3 = bundleData != null && bundleData.getBoolean("isConfig");
            applistViewModelH7.C.clear();
            applistViewModelH7.Z(applistViewModelH7.f6705z, applistViewModelH7.f6699x, z2, z3);
        }
        g().clear();
        g().f6638r = deviceStatusSource3.isMainState(j());
        observeUiLifecycle(new UiLifecycleObserver() { // from class: com.honeyspace.ui.honeypots.applist.presentation.ApplistPot$createView$2
            @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
            public final void onPause(LifecycleOwner lifecycleOwner) {
                Monetize monetize;
                k.m(lifecycleOwner, "owner");
                super.onPause(lifecycleOwner);
                y1 y1Var = this.f6623e;
                y1Var.h().M1 = true;
                if (!y1Var.k() || (monetize = y1Var.f16418p.f15162j) == null) {
                    return;
                }
                monetize.onVisibilityChanged(false);
            }

            @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
            public final void onResume(LifecycleOwner lifecycleOwner) {
                Monetize monetize;
                k.m(lifecycleOwner, "owner");
                super.onResume(lifecycleOwner);
                y1 y1Var = this.f6623e;
                y1Var.h().M1 = false;
                if (!y1Var.k() || (monetize = y1Var.f16418p.f15162j) == null) {
                    return;
                }
                monetize.onVisibilityChanged(true);
            }
        });
        ga.c cVar2 = this.f16424v;
        if (cVar2 == null) {
            gi.k.Z("applistContainerBinding");
            throw null;
        }
        View root = cVar2.getRoot();
        gi.k.l(root, "applistContainerBinding.root");
        return root;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void doOnStateChangeEnd(HoneyState honeyState) {
        ha.n nVar;
        ha.n nVar2;
        gi.k.m(honeyState, "honeyState");
        super.doOnStateChangeEnd(honeyState);
        ApplistViewModel applistViewModelH = h();
        Context context = getContext();
        applistViewModelH.getClass();
        gi.k.m(context, "c");
        LogTagBuildersKt.info(applistViewModelH, "endStateChange " + honeyState);
        applistViewModelH.f6693u0 = false;
        applistViewModelH.f6697w0 = applistViewModelH.f6695v0;
        applistViewModelH.f6695v0 = honeyState;
        if (applistViewModelH.L0) {
            applistViewModelH.H0(context);
        }
        boolean zD = gi.k.d(honeyState, AppScreen.Grid.INSTANCE);
        MutableLiveData mutableLiveData = applistViewModelH.f6640a0;
        MutableLiveData mutableLiveData2 = applistViewModelH.f6691t1;
        Float fValueOf = null;
        if (zD) {
            mutableLiveData2.setValue(Float.valueOf(1.0f));
            ha.q qVar = (ha.q) applistViewModelH.J().getValue();
            if (qVar != null && (nVar2 = qVar.f12997p) != null) {
                fValueOf = Float.valueOf(nVar2.t());
            }
            mutableLiveData.setValue(fValueOf);
        } else {
            boolean zD2 = gi.k.d(honeyState, AppScreen.Drag.INSTANCE) ? true : gi.k.d(honeyState, AppScreen.Select.INSTANCE) ? true : gi.k.d(honeyState, AppScreen.CleanUp.INSTANCE);
            MutableLiveData mutableLiveData3 = applistViewModelH.Y0;
            if (zD2) {
                mutableLiveData3.setValue(Boolean.FALSE);
            } else {
                mutableLiveData2.setValue(Float.valueOf(0.0f));
                ha.q qVar2 = (ha.q) applistViewModelH.J().getValue();
                if (qVar2 != null && (nVar = qVar2.f12997p) != null) {
                    fValueOf = Float.valueOf(nVar.a());
                }
                mutableLiveData.setValue(fValueOf);
                mutableLiveData3.setValue(Boolean.TRUE);
                applistViewModelH.S.setValue(Float.valueOf(0.0f));
            }
        }
        if (gi.k.d(honeyState, AppScreen.Normal.INSTANCE)) {
            applistViewModelH.f6646d0.setValue(Float.valueOf(1.0f));
        }
        if (!gi.k.d(honeyState, AppScreen.Select.INSTANCE) || this.C) {
            return;
        }
        q();
        this.C = true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void doOnStateChangeStart(HoneyState honeyState, long j10, boolean z2) {
        gi.k.m(honeyState, "honeyState");
        super.doOnStateChangeStart(honeyState, j10, z2);
        ApplistViewModel applistViewModelH = h();
        applistViewModelH.getClass();
        LogTagBuildersKt.info(applistViewModelH, "startStateChange " + honeyState);
        applistViewModelH.f6693u0 = true;
        applistViewModelH.f6700x0 = honeyState;
        Integer num = (Integer) applistViewModelH.f6701x1.getValue();
        applistViewModelH.f6707z1 = num == null ? 0 : num.intValue();
        Integer num2 = (Integer) applistViewModelH.A1.getValue();
        applistViewModelH.C1 = num2 == null ? 0 : num2.intValue();
        Integer num3 = (Integer) applistViewModelH.D1.getValue();
        applistViewModelH.F1 = num3 == null ? 0 : num3.intValue();
        Integer num4 = (Integer) applistViewModelH.G1.getValue();
        applistViewModelH.I1 = num4 == null ? 0 : num4.intValue();
        Float f10 = (Float) applistViewModelH.O.getValue();
        applistViewModelH.N = f10 == null ? 1.0f : f10.floatValue();
        Float f11 = (Float) applistViewModelH.f6640a0.getValue();
        applistViewModelH.f6644c0 = f11 == null ? 0.0f : f11.floatValue();
        Float f12 = (Float) applistViewModelH.S.getValue();
        applistViewModelH.Q = f12 == null ? 0.0f : f12.floatValue();
        Float f13 = (Float) applistViewModelH.U.getValue();
        applistViewModelH.R = f13 == null ? 0.0f : f13.floatValue();
        Integer num5 = (Integer) applistViewModelH.J1.getValue();
        applistViewModelH.L1 = num5 == null ? 0 : num5.intValue();
        AppScreen.Select select = AppScreen.Select.INSTANCE;
        boolean zD = gi.k.d(honeyState, select);
        MutableLiveData mutableLiveData = applistViewModelH.f0;
        MutableLiveData mutableLiveData2 = applistViewModelH.Y;
        if (zD) {
            mutableLiveData.setValue(new MultiSelectMode(true, true));
            mutableLiveData2.setValue(0);
        } else {
            AppScreen.Grid grid = AppScreen.Grid.INSTANCE;
            boolean zD2 = gi.k.d(honeyState, grid);
            MutableLiveData mutableLiveData3 = applistViewModelH.f6691t1;
            MutableLiveData mutableLiveData4 = applistViewModelH.f6643b1;
            MutableStateFlow mutableStateFlow = applistViewModelH.K0;
            MutableStateFlow mutableStateFlow2 = applistViewModelH.I0;
            MutableStateFlow mutableStateFlow3 = applistViewModelH.W;
            MutableStateFlow mutableStateFlow4 = applistViewModelH.J0;
            MutableStateFlow mutableStateFlow5 = applistViewModelH.M0;
            if (zD2) {
                if (applistViewModelH.L0) {
                    mutableStateFlow5.setValue(Boolean.FALSE);
                }
                if (((Boolean) mutableStateFlow2.getValue()).booleanValue()) {
                    mutableStateFlow4.setValue(Boolean.FALSE);
                }
                if (applistViewModelH.L0 || ((Boolean) mutableStateFlow.getValue()).booleanValue()) {
                    mutableLiveData4.setValue(Integer.valueOf(applistViewModelH.O(true)));
                }
                mutableLiveData3.setValue(Float.valueOf(0.0f));
                mutableLiveData2.setValue(0);
                mutableStateFlow3.setValue(17);
                applistViewModelH.F0();
            } else if (gi.k.d(honeyState, AppScreen.Drag.INSTANCE)) {
                if (gi.k.d(applistViewModelH.f6695v0, select)) {
                    mutableLiveData.setValue(new MultiSelectMode(false, true));
                }
                mutableLiveData2.setValue(0);
            } else {
                AppScreen.Normal normal = AppScreen.Normal.INSTANCE;
                if (gi.k.d(honeyState, normal)) {
                    HoneyState honeyState2 = applistViewModelH.f6695v0;
                    if (gi.k.d(honeyState2, select)) {
                        mutableLiveData.setValue(new MultiSelectMode(false, true));
                    } else if (gi.k.d(honeyState2, grid)) {
                        if (applistViewModelH.L0) {
                            mutableStateFlow5.setValue(Boolean.TRUE);
                        }
                        if (((Boolean) mutableStateFlow2.getValue()).booleanValue() && applistViewModelH.U()) {
                            mutableStateFlow4.setValue(Boolean.TRUE);
                        }
                        if (applistViewModelH.L0 || ((Boolean) mutableStateFlow.getValue()).booleanValue()) {
                            mutableLiveData4.setValue(Integer.valueOf(applistViewModelH.O(false)));
                        }
                        mutableLiveData3.setValue(Float.valueOf(1.0f));
                    } else if (gi.k.d(honeyState2, normal) && applistViewModelH.f6671n.getCurrentHoneyScreen() == HoneyScreen.Name.FINDER) {
                        applistViewModelH.f6646d0.setValue(Float.valueOf(0.0f));
                    }
                    mutableLiveData2.setValue(4);
                    mutableStateFlow3.setValue(1);
                } else {
                    mutableLiveData2.setValue(4);
                }
            }
        }
        if (gi.k.d(honeyState, AppScreen.Normal.INSTANCE)) {
            ga.c cVar = this.f16424v;
            if (cVar == null) {
                gi.k.Z("applistContainerBinding");
                throw null;
            }
            cVar.f12092h.changeSyncOnGuideVisibility(0);
        } else {
            ga.c cVar2 = this.f16424v;
            if (cVar2 == null) {
                gi.k.Z("applistContainerBinding");
                throw null;
            }
            cVar2.f12092h.changeSyncOnGuideVisibility(8);
        }
        if (this.f16411i.getHomeUp().getPageLooping().getValue().getEnabled()) {
            ApplistFastRecyclerView applistFastRecyclerView = this.A;
            if (applistFastRecyclerView == null) {
                gi.k.Z("applistFastRecyclerView");
                throw null;
            }
            applistFastRecyclerView.resetScroll();
        }
        if (k()) {
            if (gi.k.d(honeyState, AppScreen.Grid.INSTANCE) && h().U0) {
                if (h().T0) {
                    n("Work");
                } else {
                    n("Personal");
                }
            }
            BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new f0(this, honeyState, null), 3, null);
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void dump(String str, PrintWriter printWriter, boolean z2) {
        String string;
        String string2;
        gi.k.m(str, "prefix");
        gi.k.m(printWriter, "writer");
        ApplistViewModel applistViewModelH = h();
        applistViewModelH.getClass();
        ObservableArrayList observableArrayList = applistViewModelH.D;
        if (z2) {
            string = "";
        } else {
            StringBuilder sb2 = new StringBuilder(" - ");
            sb2.append(ItemType.APP.getValue());
            sb2.append(": ");
            ArrayList arrayList = new ArrayList();
            for (Object obj : observableArrayList) {
                if (obj instanceof ha.c) {
                    arrayList.add(obj);
                }
            }
            sb2.append(arrayList.size());
            sb2.append(" ");
            sb2.append(ItemType.FOLDER.getValue());
            sb2.append(": ");
            ArrayList arrayList2 = new ArrayList();
            for (Object obj2 : observableArrayList) {
                if (obj2 instanceof ha.d) {
                    arrayList2.add(obj2);
                }
            }
            sb2.append(arrayList2.size());
            string = sb2.toString();
            gi.k.l(string, "toString()");
        }
        printWriter.println(str + "Apps Items" + string);
        printWriter.println(str + "  SortType = " + applistViewModelH.f6667l1);
        ArrayList arrayListP0 = nm.m.P0(applistViewModelH.E, observableArrayList);
        int i6 = 0;
        for (ha.e eVar : nm.m.R0(arrayListP0, gi.k.p(fa.d.f10843o, fa.d.f10844p))) {
            if (eVar.d() == i6) {
                printWriter.println(str + "  Appscreen " + i6);
                i6++;
            }
            if (!z2) {
                string2 = eVar.toString();
            } else if (eVar instanceof ha.c) {
                AppItem appItem = ((ha.c) eVar).f12930e;
                CharSequence value = appItem.getLabel().getValue();
                string2 = ((Object) value) + "/" + appItem.getComponent().getComponentName().getClassName() + " = type(APP) cell(" + (eVar.e() % applistViewModelH.f6660j0) + "," + (eVar.e() / applistViewModelH.f6663k0) + ")";
            } else {
                if (!(eVar instanceof ha.d)) {
                    throw new androidx.fragment.app.y();
                }
                CharSequence value2 = ((ha.d) eVar).f12936e.getLabel().getValue();
                string2 = ((Object) value2) + " = type(FOLDER) cell(" + (eVar.e() % applistViewModelH.f6660j0) + "," + (eVar.e() / applistViewModelH.f6663k0) + ")";
            }
            printWriter.println(str + "    " + string2);
        }
        ArrayList arrayList3 = new ArrayList();
        for (Object obj3 : arrayListP0) {
            if (obj3 instanceof ha.d) {
                arrayList3.add(obj3);
            }
        }
        if (!arrayList3.isEmpty()) {
            printWriter.println(str.concat("  Folder"));
        }
        List<Honey> honeys = getHoneys();
        ArrayList arrayList4 = new ArrayList();
        for (Object obj4 : honeys) {
            if (obj4 instanceof HoneyPot) {
                arrayList4.add(obj4);
            }
        }
        Iterator it = arrayList4.iterator();
        while (it.hasNext()) {
            ((HoneyPot) it.next()).dump(str, printWriter, z2);
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.transition.CloseTarget
    public final CloseTarget.Value findCloseTarget(CloseTarget.Key key, boolean z2) {
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter;
        gi.k.m(key, "key");
        if (z2) {
            List<Honey> honeys = getHoneys();
            ArrayList arrayList = new ArrayList();
            for (Object obj : honeys) {
                if (gi.k.d(((Honey) obj).getType(), HoneyType.FOLDER.getType())) {
                    arrayList.add(obj);
                }
            }
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                CloseTarget.Value valueFindCloseTarget$default = CloseTarget.DefaultImpls.findCloseTarget$default((Honey) it.next(), key, false, 2, null);
                if (valueFindCloseTarget$default != null) {
                    return valueFindCloseTarget$default;
                }
            }
            return null;
        }
        ga.c cVar = this.f16424v;
        if (cVar == null) {
            gi.k.Z("applistContainerBinding");
            throw null;
        }
        ApplistFastRecyclerView applistFastRecyclerView = cVar.f12092h;
        gi.k.l(applistFastRecyclerView, "applistContainerBinding.applistFastRecyclerView");
        an.c visibleChildrenRange = applistFastRecyclerView.getVisibleChildrenRange();
        ApplistViewModel applistViewModelH = h();
        applistViewModelH.getClass();
        gi.k.m(visibleChildrenRange, "pageList");
        ArrayList arrayListN = applistViewModelH.N();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj2 : arrayListN) {
            if (visibleChildrenRange.v(((ha.e) obj2).d())) {
                arrayList2.add(obj2);
            }
        }
        ModelItemSupplier targetItemSupplier$default = CloseTarget.DefaultImpls.getTargetItemSupplier$default(this, arrayList2, key, null, 4, null);
        if (targetItemSupplier$default == null || (adapter = applistFastRecyclerView.getAdapter()) == null) {
            return null;
        }
        return adapter.findCloseTarget(targetItemSupplier$default, visibleChildrenRange);
    }

    public final ApplistSharedViewModel g() {
        return (ApplistSharedViewModel) this.f16423u.getValue();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f16421s;
    }

    public final ApplistViewModel h() {
        return (ApplistViewModel) this.f16422t.getValue();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void handleActivityResult(ActivityResultInfo activityResultInfo) {
        gi.k.m(activityResultInfo, "activityResultInfo");
        if ((Rune.Companion.getSUPPORT_FOLDER_LOCK() && ActivityResultInfo.Companion.isFolderLockCode(activityResultInfo.getRequestCode())) || activityResultInfo.getRequestCode() == 2) {
            List<Honey> honeys = getHoneys();
            ArrayList<Honey> arrayList = new ArrayList();
            for (Object obj : honeys) {
                if (gi.k.d(((Honey) obj).getType(), HoneyType.FOLDER.getType())) {
                    arrayList.add(obj);
                }
            }
            for (Honey honey : arrayList) {
                HoneyPot honeyPot = honey instanceof HoneyPot ? (HoneyPot) honey : null;
                if (honeyPot != null) {
                    honeyPot.handleActivityResult(activityResultInfo);
                }
            }
        }
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final void hideIndicator() {
        Scrollable.DefaultImpls.hideIndicator(this);
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final boolean isChildItemScrolling() {
        return Scrollable.DefaultImpls.isChildItemScrolling(this);
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final boolean isScrolling() {
        ga.c cVar = this.f16424v;
        if (cVar != null) {
            ApplistFastRecyclerView applistFastRecyclerView = cVar.f12092h;
            return applistFastRecyclerView.getSupportLoopPage() ? applistFastRecyclerView.isScrollingForLooping() : applistFastRecyclerView.isScrolling();
        }
        gi.k.Z("applistContainerBinding");
        throw null;
    }

    public final boolean j() {
        Honey parent = getParent();
        return gi.k.d(parent != null ? parent.getType() : null, HoneyType.OVERLAY_APPS.getType());
    }

    public final boolean k() {
        return Rune.Companion.getAPPS_SUPPORT_DISCOVER_TAB() && this.B;
    }

    /* JADX WARN: Code duplicated, block: B:28:0x0077  */
    public final void l() {
        boolean z2;
        if (this.f16425x && ((Boolean) h().f6661j1.getValue()).booleanValue()) {
            LogTagBuildersKt.info(this, "call reload");
            ApplistViewModel applistViewModelH = h();
            ha.r rVar = applistViewModelH.f6699x;
            if (rVar == ha.r.ONLY_DEFAULT) {
                applistViewModelH.Z(applistViewModelH.f6705z, ha.r.EXCEPT_DEFAULT, false, false);
            } else {
                ha.r rVar2 = ha.r.ALL_AT_HOME;
                ha.r rVar3 = ha.r.ALL_AT_ONCE;
                if (rVar == rVar2 || rVar == rVar3) {
                    CoverSyncHelper coverSyncHelper = applistViewModelH.f6683r;
                    if (rVar == rVar3) {
                        List list = applistViewModelH.I;
                        ArrayList arrayList = new ArrayList();
                        for (Object obj : list) {
                            ha.e eVar = (ha.e) obj;
                            if (ApplistViewModel.X(eVar.c())) {
                                int iD = eVar.d();
                                if (!coverSyncHelper.isCoverSyncedDisplay(applistViewModelH.f6664k1) ? iD <= 0 : iD <= 1) {
                                    z2 = true;
                                } else {
                                    z2 = false;
                                }
                            } else {
                                z2 = false;
                            }
                            if (z2) {
                                arrayList.add(obj);
                            }
                        }
                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(applistViewModelH), null, null, new ma.u(applistViewModelH, arrayList, null), 3, null);
                        ArrayList arrayList2 = applistViewModelH.E;
                        List list2 = applistViewModelH.I;
                        ArrayList arrayList3 = new ArrayList();
                        for (Object obj2 : list2) {
                            if (!ApplistViewModel.X(((ha.e) obj2).c())) {
                                arrayList3.add(obj2);
                            }
                        }
                        arrayList2.addAll(arrayList3);
                    } else {
                        List list3 = applistViewModelH.I;
                        ArrayList arrayList4 = new ArrayList();
                        for (Object obj3 : list3) {
                            int iD2 = ((ha.e) obj3).d();
                            if (!coverSyncHelper.isCoverSyncedDisplay(applistViewModelH.f6664k1) ? iD2 <= 0 : iD2 <= 1) {
                                arrayList4.add(obj3);
                            }
                        }
                        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(applistViewModelH), null, null, new ma.u(applistViewModelH, arrayList4, null), 3, null);
                    }
                }
            }
            this.f16425x = false;
        }
    }

    @Override // com.honeyspace.sdk.ItemSearchable
    public final void locateApp(IconItem iconItem) {
        ItemSearchable.DefaultImpls.locateApp(this, iconItem);
    }

    public final void m(int i6) {
        Object next;
        HoneyData data;
        Iterator<T> it = getHoneys().iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            } else {
                next = it.next();
                data = ((Honey) next).getData();
            }
        } while (!(data != null && data.getId() == i6));
        Honey honey = (Honey) next;
        if (honey != null) {
            HoneyPot.removeHoney$default(this, honey, false, 2, null);
        }
    }

    public final void n(String str) {
        ga.c cVar = this.f16424v;
        if (cVar == null) {
            gi.k.Z("applistContainerBinding");
            throw null;
        }
        int tabCount = cVar.f12094j.f12100e.getTabCount();
        for (int i6 = 0; i6 < tabCount; i6++) {
            ga.c cVar2 = this.f16424v;
            if (cVar2 == null) {
                gi.k.Z("applistContainerBinding");
                throw null;
            }
            z6.g gVarL = cVar2.f12094j.f12100e.l(i6);
            if (gVarL != null && gi.k.d(gVarL.f26219a, str)) {
                gVarL.a();
                return;
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void notifyOnShown() {
        ApplistViewModel applistViewModelH = h();
        if (applistViewModelH.L0 && ((Boolean) applistViewModelH.N0.getValue()).booleanValue()) {
            ga.c cVar = this.f16424v;
            if (cVar == null) {
                gi.k.Z("applistContainerBinding");
                throw null;
            }
            TabLayout tabLayout = cVar.f12094j.f12100e;
            z6.g gVarL = tabLayout.l(tabLayout.getSelectedTabPosition());
            if (gi.k.d(gVarL != null ? gVarL.f26219a : null, "Work")) {
                o();
            }
        }
    }

    public final void o() {
        int i6;
        int iK;
        if (getHoneyScreenManager().getCurrentHoneyScreen() != HoneyScreen.Name.APPS) {
            return;
        }
        int i10 = 0;
        if (getContext().getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).getBoolean("work_profile_edu_shown", false)) {
            return;
        }
        ga.c cVar = this.f16424v;
        if (cVar == null) {
            gi.k.Z("applistContainerBinding");
            throw null;
        }
        TabLayout tabLayout = cVar.f12094j.f12100e;
        gi.k.l(tabLayout, "applistContainerBinding.…Button.workspaceTabLayout");
        TipPopup tipPopup = new TipPopup(tabLayout);
        WorkProfileStringCache workProfileStringCache = this.f16414l;
        tipPopup.setMessage(workProfileStringCache.getWorkProfileEdu());
        tipPopup.setExpanded(true);
        ha.q qVar = h().A;
        if (qVar != null) {
            ha.n nVar = qVar.f12997p;
            i6 = nVar.f12966k + nVar.f12967l;
        } else {
            i6 = 0;
        }
        ha.q qVar2 = h().A;
        if (qVar2 != null) {
            ha.n nVar2 = qVar2.f12997p;
            iK = nVar2.f12958c - nVar2.K();
        } else {
            iK = 0;
        }
        tipPopup.setTargetPosition(i6, iK);
        tipPopup.setAction(workProfileStringCache.getWorkProfileEduAccept(), new e0(tipPopup, i10));
        tipPopup.show(0);
        this.f16426y = tipPopup;
        getContext().getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit().putBoolean("work_profile_edu_shown", true).apply();
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.ui.common.entity.HoneyUIComponent, com.honeyspace.sdk.Honey
    public final void onDestroy() {
        TraceUtils.INSTANCE.setTag("applistpot onDestroy", new l0(this));
    }

    @Override // com.honeyspace.sdk.KeyEventActionReceiver
    public final void onHomeKeyClick() {
        Monetize monetize;
        TipPopup tipPopup = this.f16426y;
        if (tipPopup != null && tipPopup.isShowing()) {
            tipPopup.dismiss(false);
        }
        if (isScrolling()) {
            ApplistFastRecyclerView applistFastRecyclerView = this.A;
            if (applistFastRecyclerView == null) {
                gi.k.Z("applistFastRecyclerView");
                throw null;
            }
            applistFastRecyclerView.cancelScroll();
        }
        List<Honey> honeys = getHoneys();
        ArrayList arrayList = new ArrayList();
        for (Object obj : honeys) {
            if (obj instanceof KeyEventActionReceiver) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((KeyEventActionReceiver) it.next()).onHomeKeyClick();
        }
        if (k()) {
            ApplistViewModel applistViewModelH = h();
            if (gi.k.d(applistViewModelH != null ? applistViewModelH.f6695v0 : null, AppScreen.Normal.INSTANCE) && h().U0 && (monetize = this.f16418p.f15162j) != null) {
                monetize.onVisibilityChanged(false);
            }
        }
    }

    @Override // com.honeyspace.sdk.KeyEventActionReceiver
    public final void onSearchKeyClick() {
        KeyEventActionReceiver.DefaultImpls.onSearchKeyClick(this);
    }

    @Override // com.honeyspace.sdk.AppTransitionListener
    public final void onTransitionAnimEnd() {
        if (!h().S1.isEmpty()) {
            new Handler(Looper.getMainLooper()).post(new com.honeyspace.ui.common.widget.a(1, this));
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void onUiModeUpdated() {
        Iterator<T> it = getHoneys().iterator();
        while (it.hasNext()) {
            ((Honey) it.next()).onUiModeUpdated();
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void onUpdateWindowBounds() {
        LogTagBuildersKt.info(this, "onUpdateWindowBounds");
        ApplistViewModel applistViewModelH = h();
        Context context = getContext();
        boolean zJ = j();
        CoverSyncHelper coverSyncHelper = this.f16412j;
        ha.o oVarI = i();
        DeviceStatusSource deviceStatusSource = this.f16413k;
        Point point = new Point(h().f6660j0, h().f6663k0);
        ApplistFastRecyclerView applistFastRecyclerView = this.A;
        if (applistFastRecyclerView == null) {
            gi.k.Z("applistFastRecyclerView");
            throw null;
        }
        ha.q qVar = new ha.q(context, zJ, coverSyncHelper, oVarI, deviceStatusSource, point, applistFastRecyclerView.getVisibleCount(), h().V(), this.f16420r);
        qVar.f12999r.applyHomeUpSetting(this.f16411i.getHomeUp().getIconView().getValue(), false);
        applistViewModelH.x0(qVar);
        ApplistFastRecyclerView applistFastRecyclerView2 = this.A;
        if (applistFastRecyclerView2 != null) {
            applistFastRecyclerView2.applyInsets();
        } else {
            gi.k.Z("applistFastRecyclerView");
            throw null;
        }
    }

    public final void p(long j10, um.a aVar) {
        AnimatorSet animatorSet = new AnimatorSet();
        animatorSet.setDuration(0L);
        ga.c cVar = this.f16424v;
        if (cVar == null) {
            gi.k.Z("applistContainerBinding");
            throw null;
        }
        an.b it = cVar.f12092h.getVisibleChildrenRange().iterator();
        while (it.f538i) {
            int iA = it.a();
            ga.c cVar2 = this.f16424v;
            if (cVar2 == null) {
                gi.k.Z("applistContainerBinding");
                throw null;
            }
            View childAt = cVar2.f12092h.getChildAt(iA);
            if (childAt != null) {
                animatorSet.setDuration(j10);
                if (childAt instanceof ViewGroup) {
                    Iterator it2 = k9.a.B((ViewGroup) childAt).iterator();
                    while (it2.hasNext()) {
                        ObjectAnimator objectAnimatorOfPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder((View) it2.next(), PropertyValuesHolder.ofFloat((Property<?, Float>) View.ALPHA, 1.0f, 0.0f));
                        gi.k.l(objectAnimatorOfPropertyValuesHolder, "ofPropertyValuesHolder(\n…                        )");
                        animatorSet.play(objectAnimatorOfPropertyValuesHolder);
                    }
                }
            }
        }
        animatorSet.addListener(new t1(aVar, this, j10, 0));
        animatorSet.start();
    }

    public final boolean q() {
        View view;
        FrameLayout frameLayout;
        int id2;
        HoneyData data;
        Honey parent = getParent();
        if (parent != null && (view = parent.getView()) != null && (frameLayout = (FrameLayout) view.findViewById(R.id.multi_select_panel)) != null) {
            MultiSelectPanelBinding multiSelectPanelBinding = (MultiSelectPanelBinding) DataBindingUtil.getBinding(frameLayout);
            MultiSelectPanel vm2 = multiSelectPanelBinding != null ? multiSelectPanelBinding.getVm() : null;
            if (vm2 != null) {
                List<Honey> honeys = getHoneys();
                ArrayList arrayList = new ArrayList();
                for (Object obj : honeys) {
                    if (((Honey) obj).getView() instanceof IconView) {
                        arrayList.add(obj);
                    }
                }
                ArrayList arrayList2 = new ArrayList();
                Iterator it = arrayList.iterator();
                while (true) {
                    boolean z2 = true;
                    if (!it.hasNext()) {
                        break;
                    }
                    Object next = it.next();
                    Honey honey = (Honey) next;
                    ArrayList<BaseItem> selectedItems = vm2.getSelectedItems();
                    if ((selectedItems instanceof Collection) && selectedItems.isEmpty()) {
                        z2 = false;
                        break;
                    }
                    Iterator<T> it2 = selectedItems.iterator();
                    do {
                        if (!it2.hasNext()) {
                            z2 = false;
                            break;
                        }
                        id2 = ((BaseItem) it2.next()).getId();
                        data = honey.getData();
                    } while (!(id2 == (data != null ? data.getId() : 0)));
                    if (z2) {
                        arrayList2.add(next);
                    }
                }
                ArrayList arrayList3 = new ArrayList(cn.n.u0(arrayList2, 10));
                Iterator it3 = arrayList2.iterator();
                while (it3.hasNext()) {
                    View view2 = ((Honey) it3.next()).getView();
                    gi.k.k(view2, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                    arrayList3.add((IconView) view2);
                }
                ArrayList arrayList4 = new ArrayList();
                for (Object obj2 : arrayList3) {
                    if (!((IconView) obj2).isChecked()) {
                        arrayList4.add(obj2);
                    }
                }
                Iterator it4 = arrayList4.iterator();
                while (it4.hasNext()) {
                    ((IconView) it4.next()).toggleCheckBox();
                }
                return true;
            }
        }
        return false;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void reapplyUI() {
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void refresh(int i6) {
        h().i0(i6);
        List<Honey> honeys = getHoneys();
        ArrayList arrayList = new ArrayList();
        for (Object obj : honeys) {
            if (obj instanceof HoneyPot) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((HoneyPot) it.next()).refresh(i6);
        }
    }

    @Override // com.honeyspace.sdk.ItemSearchable
    public final void resetLocatedApp() {
        if (h().f6651f1 != -1) {
            ga.c cVar = this.f16424v;
            if (cVar == null) {
                gi.k.Z("applistContainerBinding");
                throw null;
            }
            cVar.f12091e.a(h().f6651f1);
        }
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final void showAndHideIndicator() {
        Scrollable.DefaultImpls.showAndHideIndicator(this);
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final void showIndicator() {
        Scrollable.DefaultImpls.showIndicator(this);
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final void skipScroll() {
        ApplistFastRecyclerView applistFastRecyclerView = this.A;
        if (applistFastRecyclerView != null) {
            applistFastRecyclerView.skipScroll();
        } else {
            gi.k.Z("applistFastRecyclerView");
            throw null;
        }
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void updateData(HoneyData honeyData) {
        gi.k.m(honeyData, "honeyData");
        super.updateData(honeyData);
        List<Object> data = honeyData.getData();
        Object obj = data != null ? data.get(0) : null;
        gi.k.k(obj, "null cannot be cast to non-null type kotlin.String");
        String str = (String) obj;
        this.f16427z = str;
        switch (str.hashCode()) {
            case -1796249317:
                if (str.equals(OverlayAppsHelper.DATA_CANCEL_TO_LOAD)) {
                    h().f6682q1 = true;
                    break;
                }
                break;
            case -934641255:
                if (str.equals(OverlayAppsHelper.DATA_RELOAD)) {
                    this.f16425x = true;
                    l();
                    break;
                }
                break;
            case -906336856:
                if (str.equals(OverlayAppsHelper.DATA_SEARCH)) {
                    ApplistViewModel applistViewModelH = h();
                    List<Object> data2 = honeyData.getData();
                    Object obj2 = data2 != null ? data2.get(1) : null;
                    gi.k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                    String str2 = (String) obj2;
                    applistViewModelH.getClass();
                    LogTagBuildersKt.info(applistViewModelH, "loadSearchResultItems ".concat(str2));
                    applistViewModelH.f6682q1 = true;
                    if (!(str2.length() == 0)) {
                        if (applistViewModelH.L0) {
                            applistViewModelH.L0(false);
                        }
                        applistViewModelH.f6688s1 = true;
                        fa.q qVar = (fa.q) applistViewModelH.f6654h;
                        qVar.getClass();
                        FlowKt.launchIn(FlowKt.onEach(FlowKt.m227catch(FlowKt.flow(new fa.e(qVar, str2, null)), new fa.f(null)), new ma.r0(applistViewModelH, str2, null)), ViewModelKt.getViewModelScope(applistViewModelH));
                    } else {
                        applistViewModelH.u0();
                    }
                    break;
                }
                break;
            case -786958377:
                if (str.equals(OverlayAppsHelper.DATA_RESET_SEARCH)) {
                    h().u0();
                    break;
                }
                break;
        }
    }
}
