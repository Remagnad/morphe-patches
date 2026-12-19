package of;

import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.content.Context;
import android.content.IntentFilter;
import android.graphics.Insets;
import android.graphics.Point;
import android.graphics.PointF;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.Window;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ObservableArrayList;
import androidx.databinding.ObservableInt;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LiveData;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.Transformations;
import androidx.lifecycle.ViewModelKt;
import androidx.lifecycle.ViewModelLazy;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneyComponent;
import com.honeyspace.common.di.HoneySpaceType;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.performance.DeJankUtils;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.whitebg.WhiteBgColorUpdater;
import com.honeyspace.sdk.ActivityResultInfo;
import com.honeyspace.sdk.AppTransitionListener;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.HoneyWindowController;
import com.honeyspace.sdk.KeyEventActionReceiver;
import com.honeyspace.sdk.NavigationModeSource;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.ModelItemSupplier;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.transition.CloseTarget;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.LocatedAppBouncing;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.MultiSelectPanel;
import com.honeyspace.ui.common.SPayHandler;
import com.honeyspace.ui.common.ScreenChangeListener;
import com.honeyspace.ui.common.Scrollable;
import com.honeyspace.ui.common.ScrollableHomeItem;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.databinding.MultiSelectPanelBinding;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.entity.UiLifecycleObserver;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import com.honeyspace.ui.common.model.ContainerDataRetriever;
import com.honeyspace.ui.common.pagereorder.PageReorder;
import com.honeyspace.ui.common.trace.TraceUtils;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHost;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostHolder;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostView;
import com.honeyspace.ui.common.widget.ResizableFrameHolder;
import com.honeyspace.ui.common.widget.WidgetFocusOutlineHolder;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayoutContainer;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceContainer;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceSharedViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceSpaceSharedViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import com.samsung.android.honeyboard.plugins.board.BoardRequestInfo;
import com.sec.android.app.launcher.R;
import dagger.hilt.EntryPoints;
import gi.k;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import lf.s;
import of.b5;
import of.o2;

/* JADX INFO: loaded from: classes2.dex */
public final class b5 extends HoneyPot implements Scrollable, ScreenChangeListener, KeyEventActionReceiver, AppTransitionListener {
    public final TaskbarUtil A;
    public final String B;
    public final ViewModelLazy C;
    public final ViewModelLazy D;
    public final ViewModelLazy E;
    public final ViewModelLazy F;
    public HoneyAppWidgetHost G;
    public WorkspaceFastRecyclerView H;
    public HoneyState I;
    public kf.m J;
    public DeJankUtils.DeJankRunnable K;
    public final mm.j L;

    @Inject
    public ContainerDataRetriever containerDataRetriever;

    @Inject
    public DeJankUtils deJankUtils;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySharedData f18962e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneyAppWidgetHostHolder f18963h;

    @Inject
    public HoneyWindowController honeyWindowController;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyActionController f18964i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneySystemSource f18965j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final WidgetSizeUtil f18966k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ResizableFrameHolder f18967l;

    @Inject
    public LocatedAppBouncing locatedAppBouncing;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final WidgetFocusOutlineHolder f18968m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final QuickOptionUtil f18969n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final WhiteBgColorUpdater f18970o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ShortcutDataSource f18971p;

    @Inject
    public PageReorder pageReorder;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final IntelligentPlatformManager f18972q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final CommonSettingsDataSource f18973r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final CoverSyncHelper f18974s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final CoroutineDispatcher f18975t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final VibratorUtil f18976u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final CombinedDexInfo f18977v;
    public final HoneySystemController w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final PreferenceDataSource f18978x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final NavigationModeSource f18979y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final DeviceStatusSource f18980z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    @Inject
    public b5(Context context, HoneySharedData honeySharedData, HoneyAppWidgetHostHolder honeyAppWidgetHostHolder, HoneyActionController honeyActionController, HoneySystemSource honeySystemSource, WidgetSizeUtil widgetSizeUtil, ResizableFrameHolder resizableFrameHolder, WidgetFocusOutlineHolder widgetFocusOutlineHolder, QuickOptionUtil quickOptionUtil, WhiteBgColorUpdater whiteBgColorUpdater, ShortcutDataSource shortcutDataSource, IntelligentPlatformManager intelligentPlatformManager, CommonSettingsDataSource commonSettingsDataSource, CoverSyncHelper coverSyncHelper, CoroutineDispatcher coroutineDispatcher, VibratorUtil vibratorUtil, CombinedDexInfo combinedDexInfo, HoneySystemController honeySystemController, PreferenceDataSource preferenceDataSource, NavigationModeSource navigationModeSource, DeviceStatusSource deviceStatusSource, TaskbarUtil taskbarUtil) {
        super(context, null, 2, 0 == true ? 1 : 0);
        gi.k.m(context, "context");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(honeyAppWidgetHostHolder, "appWidgetHostHolder");
        gi.k.m(honeyActionController, "honeyActionController");
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(widgetSizeUtil, "widgetSizeUtil");
        gi.k.m(resizableFrameHolder, "resizableFrameHolder");
        gi.k.m(widgetFocusOutlineHolder, "widgetFocusOutlineHolder");
        gi.k.m(quickOptionUtil, "quickOptionUtil");
        gi.k.m(whiteBgColorUpdater, "whiteBgColorUpdater");
        gi.k.m(shortcutDataSource, "shortcutDataSource");
        gi.k.m(intelligentPlatformManager, "intelligentPlatformManager");
        gi.k.m(commonSettingsDataSource, "commonSettingsDataSource");
        gi.k.m(coverSyncHelper, "coverSyncHelper");
        gi.k.m(coroutineDispatcher, "defaultDispatcher");
        gi.k.m(vibratorUtil, "vibratorUtil");
        gi.k.m(combinedDexInfo, "combinedDexInfo");
        gi.k.m(honeySystemController, "honeySystemController");
        gi.k.m(preferenceDataSource, "preferenceDataSource");
        gi.k.m(navigationModeSource, "navigationModeSource");
        gi.k.m(deviceStatusSource, "deviceStatusSource");
        gi.k.m(taskbarUtil, "taskbarUtil");
        this.f18962e = honeySharedData;
        this.f18963h = honeyAppWidgetHostHolder;
        this.f18964i = honeyActionController;
        this.f18965j = honeySystemSource;
        this.f18966k = widgetSizeUtil;
        this.f18967l = resizableFrameHolder;
        this.f18968m = widgetFocusOutlineHolder;
        this.f18969n = quickOptionUtil;
        this.f18970o = whiteBgColorUpdater;
        this.f18971p = shortcutDataSource;
        this.f18972q = intelligentPlatformManager;
        this.f18973r = commonSettingsDataSource;
        this.f18974s = coverSyncHelper;
        this.f18975t = coroutineDispatcher;
        this.f18976u = vibratorUtil;
        this.f18977v = combinedDexInfo;
        this.w = honeySystemController;
        this.f18978x = preferenceDataSource;
        this.f18979y = navigationModeSource;
        this.f18980z = deviceStatusSource;
        this.A = taskbarUtil;
        this.B = "WorkspacePot";
        v4 v4Var = new v4(this);
        um.a aVar = null;
        int i6 = 8;
        kotlin.jvm.internal.f fVar = null;
        this.C = new ViewModelLazy(kotlin.jvm.internal.a0.a(WorkspaceViewModel.class), new r9.l(this, 24), v4Var, aVar, i6, fVar);
        w4 w4Var = new w4(this);
        this.D = new ViewModelLazy(kotlin.jvm.internal.a0.a(WorkspaceFastRecyclerViewModel.class), new r9.l(this, 25), w4Var, aVar, i6, fVar);
        t4 t4Var = new t4(this);
        this.E = new ViewModelLazy(kotlin.jvm.internal.a0.a(WorkspaceSharedViewModel.class), new ka.r1(this, 6), t4Var, aVar, i6, fVar);
        u4 u4Var = new u4(this);
        ka.r1 r1Var = new ka.r1(this, 7);
        this.F = new ViewModelLazy(kotlin.jvm.internal.a0.a(WorkspaceSpaceSharedViewModel.class), r1Var, u4Var, null, 8, null);
        this.G = honeyAppWidgetHostHolder.getCurrentHost();
        this.I = HomeScreen.Normal.INSTANCE;
        this.L = gi.k.G(new ie.a1(context, 17));
    }

    public static final void c(b5 b5Var, int i6) {
        b5Var.getClass();
        if (i6 != 1) {
            if ((i6 == 2 || i6 == 3) && b5Var.getHoneyScreenManager().getCurrentHoneyScreen() == HoneyScreen.Name.HOME) {
                WhiteBgColorUpdater whiteBgColorUpdater = b5Var.f18970o;
                HoneyWindowController honeyWindowController = b5Var.honeyWindowController;
                if (honeyWindowController == null) {
                    gi.k.Z("honeyWindowController");
                    throw null;
                }
                Window windowInfo = honeyWindowController.getWindowInfo(b5Var.getContext());
                WhiteBgColorUpdater.changeWhiteBgSystemUIColor$default(whiteBgColorUpdater, windowInfo != null ? windowInfo.getDecorView() : null, i6, false, false, HoneyType.WORKSPACE.getType(), 12, null);
                return;
            }
            return;
        }
        WorkspaceViewModel workspaceViewModelK = b5Var.k();
        jc.q1 q1Var = new jc.q1(12, b5Var);
        workspaceViewModelK.getClass();
        lf.s sVar = workspaceViewModelK.X;
        if (sVar != null) {
            q1Var.invoke(sVar.f17052p);
            Iterator<T> it = workspaceViewModelK.f7578e0.iterator();
            while (it.hasNext()) {
                BaseItem item = ((lf.i0) it.next()).getItem();
                IconItem iconItem = item instanceof IconItem ? (IconItem) item : null;
                if (iconItem != null) {
                    MutableLiveData<IconStyle> style = iconItem.getStyle();
                    IconStyle iconStyle = sVar.f17052p;
                    style.setValue(iconStyle.copy((32766 & 1) != 0 ? iconStyle.iconSize : 0, (32766 & 2) != 0 ? iconStyle.hideLabel : false, (32766 & 4) != 0 ? iconStyle.orientation : 0, (32766 & 8) != 0 ? iconStyle.maxLine : 0, (32766 & 16) != 0 ? iconStyle.textColor : 0, (32766 & 32) != 0 ? iconStyle.drawablePadding : 0, (32766 & 64) != 0 ? iconStyle.textSize : 0.0f, (32766 & 128) != 0 ? iconStyle.hideBadge : false, (32766 & 256) != 0 ? iconStyle.shadowRadius : 0.0f, (32766 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? iconStyle.shadowDx : 0.0f, (32766 & 1024) != 0 ? iconStyle.shadowDy : 0.0f, (32766 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? iconStyle.shadowColor : 0, (32766 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? iconStyle.iconPadding : null, (32766 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? iconStyle.adjustIconSize : false, (32766 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? iconStyle.applyThemeLabel : false));
                }
            }
        }
    }

    public static final void d(b5 b5Var, boolean z2) {
        BuildersKt__Builders_commonKt.launch$default(b5Var.getHoneyPotScope(), b5Var.f18975t, null, new a5(b5Var, z2, null), 2, null);
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void announceForShow() {
        WorkspaceFastRecyclerView workspaceFastRecyclerView = this.H;
        if (workspaceFastRecyclerView != null) {
            workspaceFastRecyclerView.announcePageInfo(true, false);
        } else {
            gi.k.Z("workspaceFastRecyclerView");
            throw null;
        }
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final void cancelScroll() {
        WorkspaceFastRecyclerView workspaceFastRecyclerView = this.H;
        if (workspaceFastRecyclerView != null) {
            workspaceFastRecyclerView.cancelScroll();
        } else {
            gi.k.Z("workspaceFastRecyclerView");
            throw null;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void changeState(HoneyState honeyState, float f10) {
        gi.k.m(honeyState, "honeyState");
        WorkspaceViewModel workspaceViewModelK = k();
        HoneyState honeyState2 = this.I;
        workspaceViewModelK.getClass();
        gi.k.m(honeyState2, "current");
        HomeScreen.Edit edit = HomeScreen.Edit.INSTANCE;
        if (gi.k.d(honeyState, edit)) {
            workspaceViewModelK.V0(f10, true);
            workspaceViewModelK.T0(true, f10, false);
        } else {
            HomeScreen.Grid grid = HomeScreen.Grid.INSTANCE;
            if (gi.k.d(honeyState, grid)) {
                workspaceViewModelK.V0(f10, false);
                workspaceViewModelK.X0(f10, true);
                workspaceViewModelK.T0(true, f10, false);
            } else {
                HomeScreen.Normal normal = HomeScreen.Normal.INSTANCE;
                if (gi.k.d(honeyState, normal)) {
                    workspaceViewModelK.T0(true, f10, false);
                    if (gi.k.d(honeyState2, normal) ? true : gi.k.d(honeyState2, edit)) {
                        workspaceViewModelK.V0(f10, false);
                    } else if (gi.k.d(honeyState2, grid)) {
                        workspaceViewModelK.X0(f10, false);
                    } else if (gi.k.d(honeyState2, HomeScreen.Select.INSTANCE)) {
                        workspaceViewModelK.Y0(f10, false);
                    }
                } else if (gi.k.d(honeyState, HomeScreen.Drag.INSTANCE)) {
                    workspaceViewModelK.T0(true, f10, false);
                    if (gi.k.d(honeyState2, HomeScreen.Select.INSTANCE)) {
                        workspaceViewModelK.Y0(f10, false);
                    }
                } else if (gi.k.d(honeyState, HomeScreen.WidgetList.INSTANCE)) {
                    workspaceViewModelK.T0(false, f10, true);
                } else {
                    boolean zD = gi.k.d(honeyState, HomeScreen.OpenFolder.INSTANCE);
                    MutableLiveData mutableLiveData = workspaceViewModelK.F0;
                    if (!zD) {
                        if (gi.k.d(honeyState, HomeScreen.AddWidgetFolder.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.FolderSelect.INSTANCE)) {
                            workspaceViewModelK.T0(false, f10, false);
                        } else {
                            if (gi.k.d(honeyState, HomeScreen.StackedWidgetEdit.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.CreateStackWidgetList.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.EditStackWidgetList.INSTANCE)) {
                                workspaceViewModelK.T0(false, f10, false);
                            } else if (gi.k.d(honeyState, HomeScreen.Select.INSTANCE)) {
                                workspaceViewModelK.Y0(f10, true);
                            } else if (gi.k.d(honeyState, HomeScreen.Transition.INSTANCE)) {
                                mutableLiveData.setValue(Float.valueOf(1.0f));
                            }
                        }
                    } else if (!gi.k.c((Float) mutableLiveData.getValue(), 0.0f) || (!(honeyState2 instanceof HomeScreen.AddWidgetFolder) && !(honeyState2 instanceof HomeScreen.FolderSelect))) {
                        workspaceViewModelK.T0(false, f10, false);
                    }
                }
            }
        }
        Iterator<T> it = getHoneys().iterator();
        while (it.hasNext()) {
            ((Honey) it.next()).changeState(honeyState, f10);
        }
        if (f10 == 1.0f) {
            WorkspaceFastRecyclerView workspaceFastRecyclerView = this.H;
            if (workspaceFastRecyclerView != null) {
                workspaceFastRecyclerView.r(honeyState);
            } else {
                gi.k.Z("workspaceFastRecyclerView");
                throw null;
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        b5 b5Var;
        int i6;
        Flow flowOnEach;
        MutableSharedFlow event;
        Flow flowOnEach2;
        Flow flowOnEach3;
        Flow flowOnEach4;
        LogTagBuildersKt.info(this, "createView itemId=" + getHoneyData().getId());
        if (l()) {
            LogTagBuildersKt.info(this, "createView preview");
            this.G = this.f18963h.createPreviewHost();
            ((WorkspaceSpaceSharedViewModel) this.F.getValue()).f7567h = getContext().getResources().getConfiguration().orientation;
        }
        kf.m mVar = (kf.m) DataBindingUtil.inflate(getLayoutInflater(), R.layout.workspace_pot_view, null, false);
        gi.k.l(mVar, "this");
        this.J = mVar;
        WorkspaceViewModel workspaceViewModelK = k();
        LogTagBuildersKt.info(workspaceViewModelK, "VMCHECK - Workspace(" + workspaceViewModelK.hashCode() + ")");
        Point pointG = g();
        Integer numValueOf = (pointG == null && (pointG = (Point) k().D1.getValue()) == null) ? null : Integer.valueOf(pointG.x);
        Point pointG2 = g();
        LogTagBuildersKt.info(workspaceViewModelK, "init grid (" + numValueOf + ", " + ((pointG2 == null && (pointG2 = (Point) k().D1.getValue()) == null) ? null : Integer.valueOf(pointG2.y)) + ")");
        if (l()) {
            workspaceViewModelK.X1 = true;
        }
        o(g());
        lf.s sVar = workspaceViewModelK.X;
        workspaceViewModelK.J0(sVar != null ? sVar.f17052p : null);
        if (!workspaceViewModelK.X1) {
            FlowKt.launchIn(FlowKt.onEach(((jf.q) workspaceViewModelK.f7588j).F, new pf.p1(workspaceViewModelK, null)), ViewModelKt.getViewModelScope(workspaceViewModelK));
            FlowKt.launchIn(FlowKt.onEach(workspaceViewModelK.f7631y.getEvent(), new pf.m1(workspaceViewModelK, null)), ViewModelKt.getViewModelScope(workspaceViewModelK));
            String[] strArr = {PairAppsItem.ACTION_ADD_PAIRAPP_SHORTCUT_LAUNCHER};
            BroadcastDispatcher broadcastDispatcher = workspaceViewModelK.f7594l;
            FlowKt.launchIn(FlowKt.onEach(broadcastDispatcher.invoke(strArr), new pf.q1(workspaceViewModelK, null)), ViewModelKt.getViewModelScope(workspaceViewModelK));
            HoneySharedData honeySharedData = workspaceViewModelK.f7600n;
            MutableSharedFlow event2 = HoneySharedDataKt.getEvent(honeySharedData, "UpdateOMCItems");
            if (event2 != null && (flowOnEach4 = FlowKt.onEach(event2, new pf.o1(workspaceViewModelK, null))) != null) {
                FlowKt.launchIn(flowOnEach4, ViewModelKt.getViewModelScope(workspaceViewModelK));
            }
            FlowKt.launchIn(FlowKt.onEach(broadcastDispatcher.invoke("android.content.pm.action.SESSION_COMMITTED"), new pf.r1(workspaceViewModelK, null)), ViewModelKt.getViewModelScope(workspaceViewModelK));
            MutableSharedFlow event3 = HoneySharedDataKt.getEvent(honeySharedData, "ChangeDialer");
            if (event3 != null && (flowOnEach3 = FlowKt.onEach(event3, new pf.k1(workspaceViewModelK, null))) != null) {
                FlowKt.launchIn(flowOnEach3, ViewModelKt.getViewModelScope(workspaceViewModelK));
            }
            FlowKt.launchIn(FlowKt.onEach(workspaceViewModelK.G.getPackageInstallerSessionEvent(), new pf.n1(workspaceViewModelK, null)), ViewModelKt.getViewModelScope(workspaceViewModelK));
            if (Rune.Companion.getSUPPORT_FOLDER_LOCK() && workspaceViewModelK.f7603o.isHomeOnlySpace() && (event = HoneySharedDataKt.getEvent(honeySharedData, "AddLockedAppFromFolder")) != null && (flowOnEach2 = FlowKt.onEach(event, new pf.j1(workspaceViewModelK, null))) != null) {
                FlowKt.launchIn(flowOnEach2, ViewModelKt.getViewModelScope(workspaceViewModelK));
            }
        }
        workspaceViewModelK.O = getHoneyData().getId();
        DisplayType displayType = j().f7562o;
        WorkspaceSharedViewModel workspaceSharedViewModelJ = j();
        int iP = workspaceViewModelK.P();
        DisplayType displayType2 = workspaceSharedViewModelJ.f7562o;
        DisplayType currentDisplay = workspaceSharedViewModelJ.f7554e.getCurrentDisplay();
        workspaceSharedViewModelJ.f7562o = currentDisplay;
        if (displayType2 != currentDisplay) {
            workspaceSharedViewModelJ.f7556i = iP;
            workspaceSharedViewModelJ.f7557j = iP;
            LogTagBuildersKt.info(workspaceSharedViewModelJ, "updateDisplayType, set current rank=" + iP);
        }
        int i10 = j().f7556i;
        HoneyState honeyState = j().f7560m;
        pf.l lVar = j().f7561n;
        boolean z2 = displayType != j().f7562o;
        int i11 = j().f7563p;
        boolean z3 = (i11 == 0 || i11 == getContext().getResources().getConfiguration().orientation) ? false : true;
        gi.k.m(honeyState, "currentHoneyState");
        TraceUtils.INSTANCE.setTag(android.support.v4.media.e.l("worksapce load start ", i10), new pf.v1(workspaceViewModelK, honeyState, lVar, i10, z2, z3));
        j().f7563p = getContext().getResources().getConfiguration().orientation;
        int i12 = 2;
        int i13 = 3;
        if (!workspaceViewModelK.X1) {
            workspaceViewModelK.Q1 = new w2(workspaceViewModelK, this, mVar);
            workspaceViewModelK.R1 = new x2(this);
            workspaceViewModelK.S1 = new eb.b2(i12, mVar);
            workspaceViewModelK.f7614r1 = new y2(0, this);
            workspaceViewModelK.f7617s1 = new z(2, this);
            workspaceViewModelK.u1 = new o0(1, this);
            workspaceViewModelK.f7625v1 = new z(3, this);
            workspaceViewModelK.f7627w1 = new z2(this);
            workspaceViewModelK.f7630x1 = new z(4, this);
            workspaceViewModelK.f7633y1 = new gf.a(7, mVar);
            workspaceViewModelK.f7636z1 = new j0(2, this);
            workspaceViewModelK.e0().f20144o = new b(workspaceViewModelK, 4);
            if (Rune.Companion.getWIDGET_IMAGE_CACHE() && !workspaceViewModelK.X1) {
                try {
                    workspaceViewModelK.f7577e.registerReceiver(workspaceViewModelK.A1, new IntentFilter("android.intent.action.ACTION_SHUTDOWN"));
                } catch (Exception e3) {
                    LogTagBuildersKt.errorInfo(workspaceViewModelK, "exception occurred while registering shutdown receiver : " + e3);
                }
            }
            FlowKt.launchIn(FlowKt.onEach(FlowKt.drop(workspaceViewModelK.K0, 1), new s2(mVar, null)), getHoneyPotScope());
            FlowKt.launchIn(FlowKt.onEach(workspaceViewModelK.f7616s0, new t2(this, null)), getHoneyPotScope());
            FlowKt.launchIn(FlowKt.onEach(workspaceViewModelK.T0, new u2(workspaceViewModelK, mVar, null)), getHoneyPotScope());
            workspaceViewModelK.f7605o1 = j().f7558k;
            workspaceViewModelK.f7608p1 = j().f7559l;
        }
        FlowKt.launchIn(FlowKt.onEach(workspaceViewModelK.f7626w0, new v2(mVar, null)), getHoneyPotScope());
        workspaceViewModelK.H1 = f();
        mVar.c(workspaceViewModelK);
        WorkspaceViewModel workspaceViewModelK2 = k();
        WorkspaceContainer workspaceContainer = mVar.f16527l;
        workspaceContainer.getClass();
        gi.k.m(workspaceViewModelK2, "viewModel");
        NavigationModeSource navigationModeSource = this.f18979y;
        gi.k.m(navigationModeSource, "navigationModeSource");
        workspaceContainer.f7521e = workspaceViewModelK2;
        workspaceContainer.f7522h = navigationModeSource;
        WorkspaceFastRecyclerView workspaceFastRecyclerView = mVar.f16525j;
        workspaceFastRecyclerView.invalidate();
        if (ModelFeature.Companion.isFoldModel() && !l()) {
            WorkspaceViewModel workspaceViewModelK3 = k();
            xa.i iVar = new xa.i(this, i12);
            workspaceViewModelK3.getClass();
            workspaceViewModelK3.T = iVar;
            WorkspaceViewModel workspaceViewModelK4 = k();
            dc.o oVar = new dc.o(i13, this);
            workspaceViewModelK4.getClass();
            workspaceViewModelK4.U = oVar;
        }
        WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModelH = h();
        workspaceFastRecyclerViewModelH.setPreview(l());
        FlowKt.launchIn(FlowKt.onEach(workspaceFastRecyclerViewModelH.getDefaultRank(), new a3(workspaceFastRecyclerViewModelH, null)), getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(workspaceFastRecyclerViewModelH.getCurrentPage(), new b3(this, workspaceFastRecyclerViewModelH, null)), getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(workspaceFastRecyclerViewModelH.f7551t, new c3(workspaceFastRecyclerViewModelH, this, mVar, null)), getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(workspaceFastRecyclerViewModelH.getNextPage(), new d3(this, null)), getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(workspaceFastRecyclerViewModelH.getPageCount(), new e3(workspaceFastRecyclerViewModelH, null)), getHoneyPotScope());
        workspaceFastRecyclerView.setFrViewModel(workspaceFastRecyclerViewModelH);
        FlowKt.launchIn(FlowKt.onEach(workspaceFastRecyclerViewModelH.getLoading(), new f3(mVar, null)), getHoneyPotScope());
        mVar.d(workspaceFastRecyclerViewModelH);
        if (!l()) {
            PreferenceDataSource preferenceDataSource = this.f18978x;
            FlowKt.launchIn(FlowKt.onEach(FlowKt.drop(preferenceDataSource.getHomeUp().getWorkspaceGrid(), 1), new o3(this, null)), getHoneyPotScope());
            FlowKt.launchIn(FlowKt.onEach(preferenceDataSource.getHomeUp().getIconView(), new p3(this, null)), getHoneyPotScope());
            FlowKt.launchIn(FlowKt.flowOn(FlowKt.flowCombine(preferenceDataSource.getHomeUp().getPageLooping(), this.f18973r.getMediaPage(), new q3(this, null)), this.f18975t), getHoneyPotScope());
        }
        HoneyComponent hiltComponent = getHiltComponent();
        if (hiltComponent != null) {
            gl.o oVar2 = (gl.o) ((c5) EntryPoints.get(hiltComponent, c5.class));
            gl.q qVar = oVar2.f12314f;
            workspaceFastRecyclerView.honeyScreenManager = (HoneyScreenManager) qVar.P0.get();
            gl.t tVar = oVar2.f12313e;
            workspaceFastRecyclerView.accessibilityUtils = (AccessibilityUtils) tVar.f12478g0.get();
            workspaceFastRecyclerView.minusOnePageUtils = (MinusOnePageUtils) tVar.N0.get();
            workspaceFastRecyclerView.widgetSizeUtil = (WidgetSizeUtil) qVar.M1.get();
        }
        getDaggerComponent();
        workspaceFastRecyclerView.observePageMoved(this);
        this.H = workspaceFastRecyclerView;
        WorkspaceViewModel workspaceViewModelK5 = k();
        WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModelH2 = h();
        HoneyAppWidgetHost honeyAppWidgetHost = this.G;
        HoneyActionController honeyActionController = this.f18964i;
        HoneySystemSource honeySystemSource = this.f18965j;
        WidgetSizeUtil widgetSizeUtil = this.f18966k;
        ResizableFrameHolder resizableFrameHolder = this.f18967l;
        WidgetFocusOutlineHolder widgetFocusOutlineHolder = this.f18968m;
        QuickOptionUtil quickOptionUtil = this.f18969n;
        PageReorder pageReorderF = f();
        ShortcutDataSource shortcutDataSource = this.f18971p;
        LocatedAppBouncing locatedAppBouncing = this.locatedAppBouncing;
        if (locatedAppBouncing == null) {
            gi.k.Z("locatedAppBouncing");
            throw null;
        }
        workspaceFastRecyclerView.setAdapter(new n2(workspaceViewModelK5, workspaceFastRecyclerViewModelH2, honeyAppWidgetHost, this, honeyActionController, honeySystemSource, widgetSizeUtil, resizableFrameHolder, widgetFocusOutlineHolder, this, quickOptionUtil, pageReorderF, shortcutDataSource, locatedAppBouncing, this.f18976u, this.f18962e, this.f18973r, j(), this.f18974s));
        PageReorder pageReorderF2 = f();
        if (Boolean.valueOf(l()).booleanValue()) {
            pageReorderF2 = null;
        }
        if (pageReorderF2 != null) {
            i6 = 1;
            b5Var = this;
            pageReorderF2.setNotifyPageReorder(new y2(1, b5Var));
        } else {
            b5Var = this;
            i6 = 1;
            pageReorderF2 = null;
        }
        ((kf.n) mVar).f16530o = pageReorderF2;
        if (l()) {
            WindowBounds windowBounds = (WindowBounds) b5Var.L.getValue();
            Insets insets = windowBounds != null ? windowBounds.getInsets() : null;
            if (insets != null) {
                int i14 = insets.left;
                int i15 = insets.top;
                int i16 = insets.right;
                int i17 = insets.bottom;
                workspaceFastRecyclerView.getInsets().left = i14;
                workspaceFastRecyclerView.getInsets().top = i15;
                workspaceFastRecyclerView.getInsets().right = i16;
                workspaceFastRecyclerView.getInsets().bottom = i17;
            }
        }
        FlowKt.launchIn(FlowKt.onEach(k().f7584h0, new q2(b5Var, mVar, null)), getHoneyPotScope());
        FlowKt.launchIn(FlowKt.onEach(k().f7592k0, new r2(b5Var, mVar, null)), getHoneyPotScope());
        fd.d0 d0Var = new fd.d0(i6, b5Var, mVar);
        LiveData liveDataDistinctUntilChanged = Transformations.distinctUntilChanged(k().f7598m0);
        gi.k.l(liveDataDistinctUntilChanged, "distinctUntilChanged(this)");
        liveDataDistinctUntilChanged.observe(b5Var, d0Var);
        if (!l()) {
            WhiteBgColorUpdater whiteBgColorUpdater = b5Var.f18970o;
            FlowKt.launchIn(FlowKt.onEach(whiteBgColorUpdater.getDarkFont(), new g3(b5Var, null)), getHoneyPotScope());
            FlowKt.launchIn(FlowKt.onEach(whiteBgColorUpdater.getDarkStatusBar(), new h3(b5Var, null)), getHoneyPotScope());
            FlowKt.launchIn(FlowKt.onEach(whiteBgColorUpdater.getDarkNavigationBar(), new i3(b5Var, null)), getHoneyPotScope());
            FlowKt.launchIn(FlowKt.onEach(k().F1, new k4(b5Var, null)), getHoneyPotScope());
            FlowKt.launchIn(FlowKt.onEach(k().G1, new h4(b5Var, null)), getHoneyPotScope());
            MutableSharedFlow event4 = HoneySharedDataKt.getEvent(b5Var.f18962e, "CreateHomeFolder");
            if (event4 != null && (flowOnEach = FlowKt.onEach(event4, new z3(b5Var, null))) != null) {
                FlowKt.launchIn(flowOnEach, getHoneyPotScope());
            }
            k().f7575d0.observe(b5Var, new com.honeyspace.ui.common.d(29, new h1(2, mVar, b5Var)));
            FlowKt.launchIn(FlowKt.onEach(k().f7584h0, new y4(b5Var, null)), getHoneyPotScope());
        }
        j().f7561n = null;
        mVar.setLifecycleOwner(b5Var);
        View root = mVar.getRoot();
        gi.k.l(root, "root");
        return root;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void doOnStateChangeEnd(HoneyState honeyState) {
        gi.k.m(honeyState, "honeyState");
        super.doOnStateChangeEnd(honeyState);
        HoneyState honeyState2 = this.I;
        HomeScreen.Transition transition = HomeScreen.Transition.INSTANCE;
        if (gi.k.d(honeyState2, transition) && gi.k.d(honeyState, HomeScreen.Normal.INSTANCE)) {
            m();
        }
        WorkspaceViewModel workspaceViewModelK = k();
        HoneyState honeyState3 = this.I;
        workspaceViewModelK.getClass();
        gi.k.m(honeyState3, "prevState");
        LogTagBuildersKt.info(workspaceViewModelK, "endStateChange state: " + honeyState3 + " -> " + honeyState);
        workspaceViewModelK.L1 = false;
        workspaceViewModelK.N1 = honeyState;
        if (gi.k.d(honeyState, transition)) {
            workspaceViewModelK.E0();
        } else {
            boolean zD = gi.k.d(honeyState, HomeScreen.Normal.INSTANCE);
            ObservableInt observableInt = workspaceViewModelK.f7580f1;
            if (zD) {
                workspaceViewModelK.E0();
                observableInt.set(0);
                workspaceViewModelK.G0();
            } else if (gi.k.d(honeyState, HomeScreen.Edit.INSTANCE)) {
                observableInt.set(0);
            }
        }
        HomeScreen.Grid grid = HomeScreen.Grid.INSTANCE;
        if (gi.k.d(honeyState3, grid) && !gi.k.d(honeyState, grid)) {
            workspaceViewModelK.N0.setValue(nm.u.s0(workspaceViewModelK.P0, workspaceViewModelK.N1));
        }
        this.I = honeyState;
        if (gi.k.d(honeyState, HomeScreen.Select.INSTANCE)) {
            n();
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void doOnStateChangeStart(HoneyState honeyState, long j10, boolean z2) {
        gi.k.m(honeyState, "honeyState");
        super.doOnStateChangeStart(honeyState, j10, z2);
        PageReorder.notifyStateChange$default(f(), honeyState, false, 2, null);
        WorkspaceViewModel workspaceViewModelK = k();
        workspaceViewModelK.getClass();
        LogTagBuildersKt.info(workspaceViewModelK, "startStateChange state: " + honeyState);
        workspaceViewModelK.L1 = true;
        workspaceViewModelK.M1 = honeyState;
        workspaceViewModelK.h1 = false;
        boolean zD = gi.k.d(honeyState, HomeScreen.Select.INSTANCE);
        MutableLiveData mutableLiveData = workspaceViewModelK.f7575d0;
        MutableLiveData mutableLiveData2 = workspaceViewModelK.f7576d1;
        if (zD) {
            mutableLiveData.setValue(new MultiSelectMode(true, true));
            mutableLiveData2.setValue(0);
        } else if (gi.k.d(honeyState, HomeScreen.Normal.INSTANCE)) {
            mutableLiveData.setValue(new MultiSelectMode(false, true));
            workspaceViewModelK.E0();
            mutableLiveData2.setValue(4);
        } else if (gi.k.d(honeyState, HomeScreen.Drag.INSTANCE)) {
            mutableLiveData.setValue(new MultiSelectMode(false, true));
            workspaceViewModelK.E0();
            mutableLiveData2.setValue(0);
        } else {
            boolean zD2 = gi.k.d(honeyState, HomeScreen.Grid.INSTANCE);
            MutableStateFlow mutableStateFlow = workspaceViewModelK.J0;
            if (zD2) {
                mutableLiveData.setValue(new MultiSelectMode(false, true));
                mutableStateFlow.setValue(8);
                if (!z2 || workspaceViewModelK.E1 == null) {
                    workspaceViewModelK.M0();
                }
                mutableLiveData2.setValue(0);
            } else if (gi.k.d(honeyState, HomeScreen.Edit.INSTANCE)) {
                mutableStateFlow.setValue(0);
                mutableLiveData2.setValue(4);
            } else if (gi.k.d(honeyState, HomeScreen.CreateStackWidgetList.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.StackedWidgetEdit.INSTANCE)) {
                ResizableFrameHolder.clearResizeFrameIfExists$default(workspaceViewModelK.C, null, 1, null);
                mutableLiveData2.setValue(4);
            } else if (gi.k.d(honeyState, HomeScreen.OpenFolder.INSTANCE)) {
                mutableLiveData2.setValue(4);
                MutableStateFlow state = HoneySharedDataKt.getState(workspaceViewModelK.f7600n, "IsShowDropTargetBar");
                gi.k.j(state);
                state.setValue(Boolean.FALSE);
            } else {
                mutableLiveData2.setValue(4);
            }
        }
        HoneyState honeyState2 = workspaceViewModelK.N1;
        HomeScreen.Grid grid = HomeScreen.Grid.INSTANCE;
        if (gi.k.d(honeyState2, grid) && !gi.k.d(workspaceViewModelK.N1, honeyState)) {
            workspaceViewModelK.Q0();
        }
        SPayHandler sPayHandler = workspaceViewModelK.payHandler;
        if (sPayHandler == null) {
            gi.k.Z("payHandler");
            throw null;
        }
        sPayHandler.setCurrentHoneyState(honeyState);
        SPayHandler sPayHandler2 = workspaceViewModelK.payHandler;
        if (sPayHandler2 == null) {
            gi.k.Z("payHandler");
            throw null;
        }
        HomeScreen.Normal normal = HomeScreen.Normal.INSTANCE;
        SPayHandler.updateSpayHandler$default(sPayHandler2, gi.k.d(honeyState, normal), false, 2, null);
        workspaceViewModelK.S0(honeyState);
        if (gi.k.d(this.I, grid) && gi.k.d(honeyState, normal)) {
            WorkspaceFastRecyclerView workspaceFastRecyclerView = this.H;
            if (workspaceFastRecyclerView == null) {
                gi.k.Z("workspaceFastRecyclerView");
                throw null;
            }
            workspaceFastRecyclerView.cancelScroll();
        }
        HomeScreen.Edit edit = HomeScreen.Edit.INSTANCE;
        if (gi.k.d(honeyState, edit) && z2) {
            WorkspaceFastRecyclerView workspaceFastRecyclerView2 = this.H;
            if (workspaceFastRecyclerView2 == null) {
                gi.k.Z("workspaceFastRecyclerView");
                throw null;
            }
            workspaceFastRecyclerView2.snapToPage(j().f7557j);
        }
        HomeScreen.Drag drag = HomeScreen.Drag.INSTANCE;
        if (gi.k.d(honeyState, drag)) {
            h().setState(11);
        } else if (gi.k.d(honeyState, edit) ? true : gi.k.d(honeyState, grid)) {
            h().setState(1);
        } else if (gi.k.d(honeyState, normal)) {
            h().setState(0);
        }
        e();
        if (gi.k.d(honeyState, drag)) {
            List<Honey> honeys = getHoneys();
            ArrayList<Honey> arrayList = new ArrayList();
            for (Object obj : honeys) {
                if (((Honey) obj) instanceof Scrollable) {
                    arrayList.add(obj);
                }
            }
            for (Honey honey : arrayList) {
                gi.k.k(honey, "null cannot be cast to non-null type com.honeyspace.ui.common.Scrollable");
                ((Scrollable) honey).showIndicator();
            }
        } else {
            List<Honey> honeys2 = getHoneys();
            ArrayList<Honey> arrayList2 = new ArrayList();
            for (Object obj2 : honeys2) {
                if (((Honey) obj2) instanceof Scrollable) {
                    arrayList2.add(obj2);
                }
            }
            for (Honey honey2 : arrayList2) {
                gi.k.k(honey2, "null cannot be cast to non-null type com.honeyspace.ui.common.Scrollable");
                ((Scrollable) honey2).hideIndicator();
            }
        }
        if (gi.k.d(honeyState, HomeScreen.Normal.INSTANCE)) {
            WorkspaceFastRecyclerView workspaceFastRecyclerView3 = this.H;
            if (workspaceFastRecyclerView3 == null) {
                gi.k.Z("workspaceFastRecyclerView");
                throw null;
            }
            workspaceFastRecyclerView3.changeSyncOnGuideVisibility(0);
        } else {
            WorkspaceFastRecyclerView workspaceFastRecyclerView4 = this.H;
            if (workspaceFastRecyclerView4 == null) {
                gi.k.Z("workspaceFastRecyclerView");
                throw null;
            }
            workspaceFastRecyclerView4.changeSyncOnGuideVisibility(8);
        }
        WorkspaceFastRecyclerView workspaceFastRecyclerView5 = this.H;
        if (workspaceFastRecyclerView5 == null) {
            gi.k.Z("workspaceFastRecyclerView");
            throw null;
        }
        if (workspaceFastRecyclerView5.getEnableLoopPage()) {
            WorkspaceFastRecyclerView workspaceFastRecyclerView6 = this.H;
            if (workspaceFastRecyclerView6 == null) {
                gi.k.Z("workspaceFastRecyclerView");
                throw null;
            }
            workspaceFastRecyclerView6.resetScroll();
        }
    }

    /* JADX WARN: Code duplicated, block: B:8:0x0051  */
    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void dump(String str, PrintWriter printWriter, boolean z2) {
        String value;
        String string;
        int i6;
        WorkspaceViewModel workspaceViewModel;
        String str2;
        Iterator it;
        String str3;
        String className;
        int iZ;
        gi.k.m(str, "prefix");
        gi.k.m(printWriter, "writer");
        int iIntValue = h().getDefaultRank().getValue().intValue();
        WorkspaceViewModel workspaceViewModelK = k();
        workspaceViewModelK.getClass();
        String str4 = "";
        if (workspaceViewModelK.f7634z.supportSearchLauncherService()) {
            CommonSettingsDataSource commonSettingsDataSource = workspaceViewModelK.f7612r;
            if (commonSettingsDataSource.getMediaPage().getValue().booleanValue()) {
                value = commonSettingsDataSource.getMediaPageContents().getValue();
            } else {
                value = "";
            }
        } else {
            value = "";
        }
        printWriter.println(str + "Minus One Page = " + value);
        ObservableArrayList observableArrayList = workspaceViewModelK.f0;
        if (z2) {
            string = "";
        } else {
            StringBuilder sb2 = new StringBuilder(" - ");
            sb2.append(ItemType.APP.getValue());
            sb2.append(": ");
            ArrayList arrayList = new ArrayList();
            for (Object obj : observableArrayList) {
                if (obj instanceof lf.b0) {
                    arrayList.add(obj);
                }
            }
            sb2.append(arrayList.size());
            sb2.append(" ");
            sb2.append(ItemType.WIDGET.getValue());
            sb2.append(": ");
            ArrayList arrayList2 = new ArrayList();
            for (Object obj2 : observableArrayList) {
                if (obj2 instanceof lf.h0) {
                    arrayList2.add(obj2);
                }
            }
            sb2.append(arrayList2.size());
            sb2.append(" ");
            sb2.append(ItemType.FOLDER.getValue());
            sb2.append(": ");
            ArrayList arrayList3 = new ArrayList();
            for (Object obj3 : observableArrayList) {
                if (obj3 instanceof lf.d0) {
                    arrayList3.add(obj3);
                }
            }
            sb2.append(arrayList3.size());
            sb2.append(" ");
            sb2.append(ItemType.DEEP_SHORTCUT.getValue());
            sb2.append(": ");
            ArrayList arrayList4 = new ArrayList();
            for (Object obj4 : observableArrayList) {
                if (obj4 instanceof lf.c0) {
                    arrayList4.add(obj4);
                }
            }
            sb2.append(arrayList4.size());
            sb2.append(" ");
            sb2.append(ItemType.SHORTCUT.getValue());
            sb2.append(": ");
            ArrayList arrayList5 = new ArrayList();
            for (Object obj5 : observableArrayList) {
                if (obj5 instanceof lf.f0) {
                    arrayList5.add(obj5);
                }
            }
            sb2.append(arrayList5.size());
            sb2.append(" ");
            sb2.append(ItemType.STACKED_WIDGET.getValue());
            sb2.append(": ");
            ArrayList arrayList6 = new ArrayList();
            for (Object obj6 : observableArrayList) {
                if (obj6 instanceof lf.g0) {
                    arrayList6.add(obj6);
                }
            }
            sb2.append(arrayList6.size());
            sb2.append(" ");
            sb2.append(ItemType.PAIR_APPS.getValue());
            sb2.append(": ");
            ArrayList arrayList7 = new ArrayList();
            for (Object obj7 : observableArrayList) {
                if (obj7 instanceof lf.e0) {
                    arrayList7.add(obj7);
                }
            }
            sb2.append(arrayList7.size());
            string = sb2.toString();
            gi.k.l(string, "toString()");
        }
        printWriter.println(str + "Workspace Items" + string);
        int i10 = 0;
        int i11 = 1;
        Iterator it2 = nm.m.R0(observableArrayList, gi.k.p(new pf.v0(workspaceViewModelK, i10), f1.w, f1.f19053x)).iterator();
        while (it2.hasNext()) {
            lf.i0 i0Var = (lf.i0) it2.next();
            if (workspaceViewModelK.Z(i0Var.c()) >= i10 && i10 <= (iZ = workspaceViewModelK.Z(i0Var.c()))) {
                int i12 = i10;
                while (true) {
                    printWriter.println(str + "  Homescreen " + i10 + (iIntValue == i10 ? " = Default" : str4));
                    i12 += i11;
                    if (i10 == iZ) {
                        break;
                    } else {
                        i10++;
                    }
                }
                i10 = i12;
            }
            if (z2) {
                boolean z3 = i0Var instanceof lf.b0;
                if (z3 || (i0Var instanceof lf.d0) || (i0Var instanceof lf.h0)) {
                    if (z3) {
                        AppItem appItem = ((lf.b0) i0Var).f16896m;
                        CharSequence value2 = appItem.getLabel().getValue();
                        i6 = iIntValue;
                        str2 = str4;
                        str3 = ((Object) value2) + "/" + appItem.getComponent().getComponentName().getClassName() + " = type(APP) cell(" + i0Var.d() + "," + i0Var.e() + ")";
                        workspaceViewModel = workspaceViewModelK;
                        it = it2;
                    } else {
                        i6 = iIntValue;
                        str2 = str4;
                        if (i0Var instanceof lf.h0) {
                            Context context = workspaceViewModelK.f7577e;
                            lf.h0 h0Var = (lf.h0) i0Var;
                            AppWidgetProviderInfo appWidgetInfo = ((AppWidgetManager) context.getSystemService(AppWidgetManager.class)).getAppWidgetInfo(h0Var.f16951n);
                            String strLoadLabel = appWidgetInfo != null ? appWidgetInfo.loadLabel(context.getPackageManager()) : null;
                            if (strLoadLabel == null) {
                                strLoadLabel = str2;
                            }
                            ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(h0Var.f16952o);
                            if (componentNameUnflattenFromString == null || (className = componentNameUnflattenFromString.getClassName()) == null) {
                                className = str2;
                            }
                            workspaceViewModel = workspaceViewModelK;
                            it = it2;
                            str3 = strLoadLabel + "/" + className + " = type(WIDGET) cell(" + i0Var.d() + "," + i0Var.e() + ") span(" + i0Var.getSpanX() + "," + i0Var.getSpanY() + ")";
                        } else {
                            workspaceViewModel = workspaceViewModelK;
                            it = it2;
                            if (i0Var instanceof lf.d0) {
                                CharSequence value3 = ((lf.d0) i0Var).f16911m.getLabel().getValue();
                                str3 = ((Object) value3) + " = type(FOLDER) cell(" + i0Var.d() + "," + i0Var.e() + ")";
                            } else {
                                str3 = str2;
                            }
                        }
                    }
                    printWriter.println(str + "    " + str3);
                } else {
                    i6 = iIntValue;
                    workspaceViewModel = workspaceViewModelK;
                    str2 = str4;
                    it = it2;
                }
            } else {
                i6 = iIntValue;
                workspaceViewModel = workspaceViewModelK;
                str2 = str4;
                it = it2;
                printWriter.println(str + "    " + i0Var.b());
            }
            iIntValue = i6;
            str4 = str2;
            workspaceViewModelK = workspaceViewModel;
            it2 = it;
            i11 = 1;
        }
        ArrayList arrayList8 = new ArrayList();
        for (Object obj8 : observableArrayList) {
            if (obj8 instanceof lf.d0) {
                arrayList8.add(obj8);
            }
        }
        if (!arrayList8.isEmpty()) {
            printWriter.println(str.concat("  Folder"));
        }
        List<Honey> honeys = getHoneys();
        ArrayList arrayList9 = new ArrayList();
        for (Object obj9 : honeys) {
            if (obj9 instanceof HoneyPot) {
                arrayList9.add(obj9);
            }
        }
        Iterator it3 = arrayList9.iterator();
        while (it3.hasNext()) {
            ((HoneyPot) it3.next()).dump(str, printWriter, z2);
        }
    }

    public final void e() {
        List<Honey> honeys = getHoneys();
        ArrayList<Scrollable> arrayList = new ArrayList(cn.n.u0(honeys, 10));
        for (Honey honey : honeys) {
            arrayList.add(honey instanceof Scrollable ? (Scrollable) honey : null);
        }
        for (Scrollable scrollable : arrayList) {
            if (scrollable != null) {
                scrollable.cancelScroll();
            }
        }
    }

    public final PageReorder f() {
        PageReorder pageReorder = this.pageReorder;
        if (pageReorder != null) {
            return pageReorder;
        }
        gi.k.Z("pageReorder");
        throw null;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.transition.CloseTarget
    public final CloseTarget.Value findCloseTarget(CloseTarget.Key key, boolean z2) {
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
        an.c pageRangeCenterOnScreen = h().getPageRangeCenterOnScreen();
        ObservableArrayList observableArrayList = k().f0;
        ArrayList arrayList2 = new ArrayList();
        for (Object obj2 : observableArrayList) {
            if (pageRangeCenterOnScreen.v(k().Z(((lf.i0) obj2).c()))) {
                arrayList2.add(obj2);
            }
        }
        ContainerDataRetriever containerDataRetriever = this.containerDataRetriever;
        if (containerDataRetriever == null) {
            gi.k.Z("containerDataRetriever");
            throw null;
        }
        ModelItemSupplier targetItemSupplier = getTargetItemSupplier(arrayList2, key, ContainerDataRetriever.getAppItems$default(containerDataRetriever, HoneyType.HOTSEAT.getType(), null, false, 6, null));
        if (targetItemSupplier == null) {
            return null;
        }
        WorkspaceFastRecyclerView workspaceFastRecyclerView = this.H;
        if (workspaceFastRecyclerView == null) {
            gi.k.Z("workspaceFastRecyclerView");
            throw null;
        }
        FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter = workspaceFastRecyclerView.getAdapter();
        if (adapter != null) {
            return adapter.findCloseTarget(targetItemSupplier, pageRangeCenterOnScreen);
        }
        return null;
    }

    public final Point g() {
        pf.l lVar;
        Point point;
        WorkspaceSharedViewModel workspaceSharedViewModelJ = j();
        if (!(gi.k.d(workspaceSharedViewModelJ.f7560m, HomeScreen.Grid.INSTANCE) && workspaceSharedViewModelJ.f7561n != null) || (lVar = j().f7561n) == null || (point = lVar.f20159b) == null) {
            return null;
        }
        LogTagBuildersKt.info(this, "init grid to shared grid : " + point.x + " " + point.y);
        BuildersKt__Builders_commonKt.launch$default(getHoneyPotScope(), null, null, new j3(this, point, null), 3, null);
        return point;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View getMonitoringView() {
        WorkspaceFastRecyclerView workspaceFastRecyclerView = this.H;
        if (workspaceFastRecyclerView != null) {
            return workspaceFastRecyclerView;
        }
        gi.k.Z("workspaceFastRecyclerView");
        throw null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final int getScrollableStatus(PointF pointF) {
        gi.k.m(pointF, "pointF");
        WorkspaceFastRecyclerView workspaceFastRecyclerView = this.H;
        if (workspaceFastRecyclerView == null) {
            gi.k.Z("workspaceFastRecyclerView");
            throw null;
        }
        int currentPage = workspaceFastRecyclerView.getCurrentPage();
        HashSet hashSet = new HashSet();
        hashSet.add(Integer.valueOf(currentPage));
        if (workspaceFastRecyclerView.getSupportCoverSyncPage()) {
            hashSet.add(Integer.valueOf(currentPage + 1));
        }
        Iterator it = hashSet.iterator();
        while (true) {
            int i6 = 0;
            if (!it.hasNext()) {
                return 0;
            }
            View childAt = workspaceFastRecyclerView.getChildAt(((Number) it.next()).intValue());
            WorkspaceCellLayoutContainer workspaceCellLayoutContainer = childAt instanceof WorkspaceCellLayoutContainer ? (WorkspaceCellLayoutContainer) childAt : null;
            if (workspaceCellLayoutContainer != null) {
                an.c cVarX0 = k9.c.X0(0, workspaceCellLayoutContainer.getChildCount());
                ArrayList arrayList = new ArrayList(cn.n.u0(cVarX0, 10));
                an.b it2 = cVarX0.iterator();
                while (it2.f538i) {
                    arrayList.add(workspaceCellLayoutContainer.getChildAt(it2.a()));
                }
                ArrayList arrayList2 = new ArrayList();
                for (Object obj : arrayList) {
                    if (obj instanceof WorkspaceCellLayout) {
                        arrayList2.add(obj);
                    }
                }
                Iterator it3 = arrayList2.iterator();
                while (it3.hasNext()) {
                    cn.f fVar = new cn.f(cn.m.z0(k9.a.B((WorkspaceCellLayout) it3.next()), new h1(i6, workspaceFastRecyclerView, pointF)));
                    while (fVar.hasNext()) {
                        View view = (View) fVar.next();
                        if (view instanceof HoneyAppWidgetHostView) {
                            return ((HoneyAppWidgetHostView) view).isScrollable() ? 1 : 0;
                        }
                        if (view instanceof ScrollableHomeItem) {
                            return ((ScrollableHomeItem) view).isCurrentWidgetVerticallyScrollable() ? 3 : 2;
                        }
                    }
                }
            }
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.B;
    }

    public final WorkspaceFastRecyclerViewModel h() {
        return (WorkspaceFastRecyclerViewModel) this.D.getValue();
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
            return;
        }
        if (activityResultInfo.getRequestCode() == 5) {
            List<Honey> honeys2 = getHoneys();
            ArrayList<Honey> arrayList2 = new ArrayList();
            for (Object obj2 : honeys2) {
                if (gi.k.d(((Honey) obj2).getType(), HoneyType.STACKEDWIDGET.getType())) {
                    arrayList2.add(obj2);
                }
            }
            for (Honey honey2 : arrayList2) {
                HoneyPot honeyPot2 = honey2 instanceof HoneyPot ? (HoneyPot) honey2 : null;
                if (honeyPot2 != null) {
                    honeyPot2.handleActivityResult(activityResultInfo);
                }
            }
        }
        k().v0(activityResultInfo, h().getDefaultRank().getValue().intValue());
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final void hideIndicator() {
        Scrollable.DefaultImpls.hideIndicator(this);
    }

    public final Bundle i() {
        MutableStateFlow state = HoneySharedDataKt.getState(this.f18962e, SharedDataConstants.WORKSPACE_SHARED_STATE);
        if (state != null) {
            return (Bundle) state.getValue();
        }
        return null;
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final boolean isChildItemScrolling() {
        Object next;
        Honey honey;
        Iterator<T> it = getHoneys().iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            honey = (Honey) next;
        } while (!((honey instanceof Scrollable) && ((Scrollable) honey).isScrolling()));
        return ((Honey) next) != null;
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final boolean isScrolling() {
        WorkspaceFastRecyclerView workspaceFastRecyclerView = this.H;
        if (workspaceFastRecyclerView != null) {
            return workspaceFastRecyclerView.getSupportLoopPage() ? workspaceFastRecyclerView.isScrollingForLooping() : workspaceFastRecyclerView.isScrolling();
        }
        gi.k.Z("workspaceFastRecyclerView");
        throw null;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final boolean isTapVacantCellEvent(PointF pointF) {
        gi.k.m(pointF, "pointF");
        WorkspaceFastRecyclerView workspaceFastRecyclerView = this.H;
        if (workspaceFastRecyclerView != null) {
            return workspaceFastRecyclerView.e(workspaceFastRecyclerView.getCurrentPage(), pointF);
        }
        gi.k.Z("workspaceFastRecyclerView");
        throw null;
    }

    public final WorkspaceSharedViewModel j() {
        return (WorkspaceSharedViewModel) this.E.getValue();
    }

    public final WorkspaceViewModel k() {
        return (WorkspaceViewModel) this.C.getValue();
    }

    public final boolean l() {
        Honey root = getRoot();
        gi.k.k(root, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyPot");
        Bundle bundleData = ((HoneyPot) root).getHoneyData().getBundleData();
        return bundleData != null && bundleData.getBoolean(BoardRequestInfo.VALUE_BOARD_SEARCH_PREVIEW_TYPE_PREVIEW);
    }

    public final void m() {
        Object next;
        Honey honey;
        HoneyPot honeyPot;
        HoneyData honeyData;
        ObservableArrayList observableArrayList = k().f0;
        ArrayList<lf.i0> arrayList = new ArrayList();
        Iterator<T> it = observableArrayList.iterator();
        while (true) {
            boolean z2 = false;
            if (!it.hasNext()) {
                break;
            }
            Object next2 = it.next();
            lf.i0 i0Var = (lf.i0) next2;
            if (i0Var.c() == ((jf.q) h().f7539h).s(((Number) h().f7551t.getValue()).intValue(), false) && (i0Var instanceof lf.g0)) {
                z2 = true;
            }
            if (z2) {
                arrayList.add(next2);
            }
        }
        for (lf.i0 i0Var2 : arrayList) {
            Iterator<T> it2 = getHoneys().iterator();
            do {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                } else {
                    next = it2.next();
                    honey = (Honey) next;
                    honeyPot = honey instanceof HoneyPot ? (HoneyPot) honey : null;
                }
            } while (!((honeyPot != null && (honeyData = honeyPot.getHoneyData()) != null && honeyData.getId() == i0Var2.getId()) && (honey instanceof Scrollable)));
            Scrollable scrollable = next instanceof Scrollable ? (Scrollable) next : null;
            if (scrollable != null) {
                scrollable.showAndHideIndicator();
            }
        }
    }

    public final void n() {
        View view;
        FrameLayout frameLayout;
        int id2;
        HoneyData data;
        Honey parent = getParent();
        if (parent == null || (view = parent.getView()) == null || (frameLayout = (FrameLayout) view.findViewById(R.id.multi_select_panel)) == null) {
            return;
        }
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
                    } else {
                        id2 = ((BaseItem) it2.next()).getId();
                        data = honey.getData();
                    }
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
            ArrayList<IconView> arrayList4 = new ArrayList();
            for (Object obj2 : arrayList3) {
                if (!((IconView) obj2).isChecked()) {
                    arrayList4.add(obj2);
                }
            }
            for (IconView iconView : arrayList4) {
                vm2.addItemView(iconView);
                iconView.toggleCheckBox();
            }
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void notifyOnShown() {
        if (gi.k.d(k().N(), HomeScreen.Grid.INSTANCE)) {
            k().h1 = false;
            k().f7580f1.set(0);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void o(Point point) {
        int iB0;
        WorkspaceViewModel workspaceViewModelK = k();
        Context context = getContext();
        HoneySpaceType honeySpaceType = workspaceViewModelK.B1;
        MutableLiveData mutableLiveData = workspaceViewModelK.D1;
        if (point != null) {
            iB0 = point.x;
        } else {
            Point point2 = (Point) mutableLiveData.getValue();
            iB0 = point2 != null ? point2.x : workspaceViewModelK.b0();
        }
        lf.s sVar = new lf.s(context, honeySpaceType, iB0, (point == null && (point = (Point) mutableLiveData.getValue()) == null) ? workspaceViewModelK.c0() : point.y, this.f18974s, workspaceViewModelK.p0(), this.A);
        this.f18970o.changeWhiteBgTextColor(sVar.f17052p, 1);
        IconStyle.applyHomeUpSetting$default(sVar.f17052p, this.f18978x.getHomeUp().getIconView().getValue(), false, 2, null);
        workspaceViewModelK.X = sVar;
        MutableStateFlow mutableStateFlow = (MutableStateFlow) workspaceViewModelK.V.getValue();
        lf.r rVar = sVar.f17049m;
        mutableStateFlow.setValue(rVar);
        workspaceViewModelK.C1.setValue(sVar.f17048l);
        workspaceViewModelK.I0(null);
        FlowKt.launchIn(FlowKt.onEach(sVar.f17051o, new pf.u1(sVar, workspaceViewModelK, null)), ViewModelKt.getViewModelScope(workspaceViewModelK));
        workspaceViewModelK.u0();
        workspaceViewModelK.Y = rVar.t();
        workspaceViewModelK.Z = rVar.k();
        workspaceViewModelK.f7568a0 = ((Number) rVar.f17005b0.getValue()).floatValue();
        workspaceViewModelK.f7571b0 = ((Number) rVar.f17011e0.getValue()).floatValue();
        workspaceViewModelK.f7607p0 = ((Number) rVar.f17014g0.getValue()).intValue();
        workspaceViewModelK.f7610q0 = ((Number) rVar.f17016h0.getValue()).intValue();
        String name = rVar.getClass().getName();
        int iQ = rVar.Q();
        int iJ = rVar.j();
        Point pointR = rVar.R();
        String str = pointR.x + ", " + pointR.y;
        LogTagBuildersKt.info(workspaceViewModelK, "updateLayoutStyleInfo: " + (name + ", width = " + iQ + ", height = " + iJ + ", workspaceCellLayoutSize: (" + ((Object) str) + "), fastRecyclerViewPadding: (l = " + rVar.g() + ", t = " + rVar.i() + ", r = " + rVar.h() + ", b = " + rVar.f() + "), pageIndicatorBottomMargin: " + rVar.A()));
        workspaceViewModelK.K0(rVar.R());
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.ui.common.entity.HoneyUIComponent, com.honeyspace.sdk.Honey
    public final void onDestroy() {
        TraceUtils.INSTANCE.setTag("workspace onDestroy", new m3(this));
    }

    @Override // com.honeyspace.sdk.KeyEventActionReceiver
    public final void onHomeKeyClick() {
        if (k().f7605o1 != null) {
            k().z("onHomeKeyClick");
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
    }

    @Override // com.honeyspace.ui.common.ScreenChangeListener
    public final void onScreenChangeStarted() {
        e();
    }

    @Override // com.honeyspace.sdk.KeyEventActionReceiver
    public final void onSearchKeyClick() {
        KeyEventActionReceiver.DefaultImpls.onSearchKeyClick(this);
    }

    @Override // com.honeyspace.sdk.AppTransitionListener
    public final void onTransitionAnimEnd() {
        if (!k().Y1.isEmpty()) {
            new Handler(Looper.getMainLooper()).post(new o2(this, 0));
        }
        List<Honey> honeys = getHoneys();
        ArrayList arrayList = new ArrayList();
        for (Object obj : honeys) {
            if (obj instanceof AppTransitionListener) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ((AppTransitionListener) it.next()).onTransitionAnimEnd();
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void onUiModeUpdated() {
        WorkspaceFastRecyclerView workspaceFastRecyclerView = this.H;
        if (workspaceFastRecyclerView == null) {
            gi.k.Z("workspaceFastRecyclerView");
            throw null;
        }
        workspaceFastRecyclerView.o();
        Iterator<T> it = getHoneys().iterator();
        while (it.hasNext()) {
            ((Honey) it.next()).onUiModeUpdated();
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void onUpdateWindowBounds() {
        LogTagBuildersKt.info(this, "onUpdateWindowBounds");
        Point pointJ0 = k().j0();
        o(null);
        WorkspaceFastRecyclerView workspaceFastRecyclerView = this.H;
        if (workspaceFastRecyclerView == null) {
            gi.k.Z("workspaceFastRecyclerView");
            throw null;
        }
        workspaceFastRecyclerView.applyInsets();
        if (ModelFeature.Companion.isFoldModel()) {
            if (this.f18980z.isMainState(true)) {
                Point pointJ1 = k().j0();
                mm.j jVar = this.L;
                WindowBounds windowBounds = (WindowBounds) jVar.getValue();
                boolean zIsNavigationButtonMode = windowBounds != null ? windowBounds.isNavigationButtonMode() : true;
                WindowBounds windowBounds2 = (WindowBounds) jVar.getValue();
                Insets insets = windowBounds2 != null ? windowBounds2.getInsets() : null;
                gi.k.j(insets);
                boolean z2 = insets.bottom == 0;
                if (gi.k.d(pointJ0, pointJ1) || !zIsNavigationButtonMode || z2) {
                    return;
                }
                WorkspaceFastRecyclerView workspaceFastRecyclerView2 = this.H;
                if (workspaceFastRecyclerView2 != null) {
                    workspaceFastRecyclerView2.t();
                } else {
                    gi.k.Z("workspaceFastRecyclerView");
                    throw null;
                }
            }
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void onViewCreated() {
        Flow flowOnEach;
        Flow flowOnEach2;
        Flow flowOnEach3;
        Flow flowOnEach4;
        Flow flowOnEach5;
        Flow flowOnEach6;
        Flow flowOnEach7;
        Flow flowOnEach8;
        MutableSharedFlow event;
        Flow flowOnEach9;
        Flow flowOnEach10;
        Flow flowOnEach11;
        Flow flowOnEach12;
        Flow flowOnEach13;
        Flow flowOnEach14;
        Flow flowOnEach15;
        Flow flowOnEach16;
        Flow flowOnEach17;
        Flow flowOnEach18;
        Flow flowOnEach19;
        Flow flowOnEach20;
        Flow flowOnEach21;
        Flow flowOnEach22;
        Flow flowOnEach23;
        super.onViewCreated();
        observeUiLifecycle(new UiLifecycleObserver() { // from class: com.honeyspace.ui.honeypots.workspace.presentation.WorkspacePot$onViewCreated$1
            @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
            public final void onPause(LifecycleOwner lifecycleOwner) {
                k.m(lifecycleOwner, "owner");
                b5 b5Var = this.f7537e;
                ResizableFrameHolder.clearResizeFrameIfExists$default(b5Var.f18967l, null, 1, null);
                b5.d(b5Var, false);
            }

            @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
            public final void onResume(LifecycleOwner lifecycleOwner) {
                k.m(lifecycleOwner, "owner");
                b5 b5Var = this.f7537e;
                DeJankUtils.DeJankRunnable deJankRunnable = b5Var.K;
                if (deJankRunnable != null) {
                    deJankRunnable.setRunnable(null);
                }
                b5Var.K = null;
                if (b5Var.w.isRunning(HoneySystemController.RunningTransition.GESTURE)) {
                    DeJankUtils.DeJankRunnable deJankRunnable2 = new DeJankUtils.DeJankRunnable(new o2(b5Var, 1), true, "startWidgetListening");
                    DeJankUtils deJankUtils = b5Var.deJankUtils;
                    if (deJankUtils == null) {
                        k.Z("deJankUtils");
                        throw null;
                    }
                    deJankUtils.postAfterTraversal(deJankRunnable2);
                    b5Var.K = deJankRunnable2;
                } else {
                    b5Var.G.startListening();
                }
                b5.d(b5Var, true);
                if (!b5Var.l()) {
                    ViewModelLazy viewModelLazy = b5Var.F;
                    int i6 = ((WorkspaceSpaceSharedViewModel) viewModelLazy.getValue()).f7567h;
                    if (i6 != -1 && i6 != b5Var.getContext().getResources().getConfiguration().orientation) {
                        LogTagBuildersKt.info(b5Var, "Update layout as preview orientation remains");
                        WorkspaceViewModel workspaceViewModelK = b5Var.k();
                        s sVar = workspaceViewModelK.X;
                        if (sVar != null) {
                            workspaceViewModelK.K0(sVar.f17049m.R());
                            workspaceViewModelK.J0(sVar.f17052p);
                        }
                        workspaceViewModelK.u0();
                        WorkspaceFastRecyclerView workspaceFastRecyclerView = b5Var.H;
                        if (workspaceFastRecyclerView == null) {
                            k.Z("workspaceFastRecyclerView");
                            throw null;
                        }
                        workspaceFastRecyclerView.v(workspaceFastRecyclerView.getViewModel().P(), false);
                    }
                    ((WorkspaceSpaceSharedViewModel) viewModelLazy.getValue()).f7567h = -1;
                }
                if (k.d(b5Var.I, HomeScreen.Normal.INSTANCE)) {
                    b5Var.m();
                }
            }

            @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
            public final void onStop(LifecycleOwner lifecycleOwner) {
                k.m(lifecycleOwner, "owner");
                b5 b5Var = this.f7537e;
                DeJankUtils.DeJankRunnable deJankRunnable = b5Var.K;
                if (deJankRunnable != null) {
                    deJankRunnable.setRunnable(null);
                }
                b5Var.K = null;
                b5Var.G.stopListening();
            }
        });
        if (l()) {
            return;
        }
        HoneySharedData honeySharedData = this.f18962e;
        MutableSharedFlow event2 = HoneySharedDataKt.getEvent(honeySharedData, "UpdateHomeGrid");
        if (event2 != null && (flowOnEach23 = FlowKt.onEach(event2, new s4(this, null))) != null) {
            FlowKt.launchIn(flowOnEach23, getHoneyPotScope());
        }
        MutableSharedFlow event3 = HoneySharedDataKt.getEvent(honeySharedData, "MoveHomePage");
        if (event3 != null && (flowOnEach22 = FlowKt.onEach(event3, new i4(this, null))) != null) {
            FlowKt.launchIn(flowOnEach22, getHoneyPotScope());
        }
        MutableSharedFlow event4 = HoneySharedDataKt.getEvent(honeySharedData, "EnterMinusOneEditPage");
        if (event4 != null && (flowOnEach21 = FlowKt.onEach(event4, new c4(this, null))) != null) {
            FlowKt.launchIn(flowOnEach21, getHoneyPotScope());
        }
        MutableSharedFlow event5 = HoneySharedDataKt.getEvent(honeySharedData, "AddToHome");
        if (event5 != null && (flowOnEach20 = FlowKt.onEach(event5, new v3(this, null))) != null) {
            FlowKt.launchIn(flowOnEach20, getHoneyPotScope());
        }
        MutableSharedFlow event6 = HoneySharedDataKt.getEvent(honeySharedData, "AddWidgetAndShortcut");
        if (event6 != null && (flowOnEach19 = FlowKt.onEach(event6, new w3(this, null))) != null) {
            FlowKt.launchIn(flowOnEach19, getHoneyPotScope());
        }
        MutableSharedFlow event7 = HoneySharedDataKt.getEvent(honeySharedData, "RemoveFromHome");
        if (event7 != null && (flowOnEach18 = FlowKt.onEach(event7, new q4(this, null))) != null) {
            FlowKt.launchIn(flowOnEach18, getHoneyPotScope());
        }
        MutableSharedFlow event8 = HoneySharedDataKt.getEvent(honeySharedData, "CreateStackedWidget");
        if (event8 != null && (flowOnEach17 = FlowKt.onEach(event8, new a4(this, null))) != null) {
            FlowKt.launchIn(flowOnEach17, getHoneyPotScope());
        }
        MutableSharedFlow event9 = HoneySharedDataKt.getEvent(honeySharedData, "LocateApp");
        if (event9 != null && (flowOnEach16 = FlowKt.onEach(event9, new g4(this, null))) != null) {
            FlowKt.launchIn(flowOnEach16, getHoneyPotScope());
        }
        MutableSharedFlow event10 = HoneySharedDataKt.getEvent(honeySharedData, "HideApps");
        if (event10 != null && (flowOnEach15 = FlowKt.onEach(event10, new d4(this, null))) != null) {
            FlowKt.launchIn(flowOnEach15, getHoneyPotScope());
        }
        MutableSharedFlow event11 = HoneySharedDataKt.getEvent(honeySharedData, "AddFolderItem");
        if (event11 != null && (flowOnEach14 = FlowKt.onEach(event11, new u3(this, null))) != null) {
            FlowKt.launchIn(flowOnEach14, getHoneyPotScope());
        }
        MutableSharedFlow event12 = HoneySharedDataKt.getEvent(honeySharedData, "RemoveFolder");
        if (event12 != null && (flowOnEach13 = FlowKt.onEach(event12, new p4(this, null))) != null) {
            FlowKt.launchIn(flowOnEach13, getHoneyPotScope());
        }
        MutableSharedFlow event13 = HoneySharedDataKt.getEvent(honeySharedData, "DeletePageEvent");
        if (event13 != null && (flowOnEach12 = FlowKt.onEach(event13, new b4(this, null))) != null) {
            FlowKt.launchIn(flowOnEach12, getHoneyPotScope());
        }
        FlowKt.launchIn(FlowKt.onEach(k().V0, new o4(this, null)), getHoneyPotScope());
        MutableSharedFlow event14 = HoneySharedDataKt.getEvent(honeySharedData, "CloseRecents");
        if (event14 != null && (flowOnEach11 = FlowKt.onEach(event14, new n4(this, null))) != null) {
            FlowKt.launchIn(flowOnEach11, getHoneyPotScope());
        }
        MutableSharedFlow event15 = HoneySharedDataKt.getEvent(honeySharedData, "InvalidateWorkspace");
        if (event15 != null && (flowOnEach10 = FlowKt.onEach(event15, new f4(this, null))) != null) {
            FlowKt.launchIn(flowOnEach10, getHoneyPotScope());
        }
        if (this.f18977v.isDockedTaskbar().getValue().booleanValue() && (event = HoneySharedDataKt.getEvent(honeySharedData, "OpenDexDockedFolder")) != null && (flowOnEach9 = FlowKt.onEach(event, new j4(this, null))) != null) {
            FlowKt.launchIn(flowOnEach9, getHoneyPotScope());
        }
        MutableSharedFlow event16 = HoneySharedDataKt.getEvent(honeySharedData, "OpenQuickOption");
        if (event16 != null && (flowOnEach8 = FlowKt.onEach(event16, new l4(this, null))) != null) {
            FlowKt.launchIn(flowOnEach8, getHoneyPotScope());
        }
        MutableSharedFlow event17 = HoneySharedDataKt.getEvent(honeySharedData, "CloseQuickOption");
        if (event17 != null && (flowOnEach7 = FlowKt.onEach(event17, new x3(this, null))) != null) {
            FlowKt.launchIn(flowOnEach7, getHoneyPotScope());
        }
        MutableSharedFlow event18 = HoneySharedDataKt.getEvent(honeySharedData, "OpenQuickOption");
        if (event18 != null && (flowOnEach6 = FlowKt.onEach(event18, new m4(this, null))) != null) {
            FlowKt.launchIn(flowOnEach6, getHoneyPotScope());
        }
        MutableSharedFlow event19 = HoneySharedDataKt.getEvent(honeySharedData, "CloseQuickOption");
        if (event19 != null && (flowOnEach5 = FlowKt.onEach(event19, new y3(this, null))) != null) {
            FlowKt.launchIn(flowOnEach5, getHoneyPotScope());
        }
        MutableSharedFlow event20 = HoneySharedDataKt.getEvent(honeySharedData, "AccessibilityMoveItem");
        if (event20 != null && (flowOnEach4 = FlowKt.onEach(event20, new s3(this, null))) != null) {
            FlowKt.launchIn(flowOnEach4, getHoneyPotScope());
        }
        MutableSharedFlow event21 = HoneySharedDataKt.getEvent(honeySharedData, "HotseatChanged");
        if (event21 != null && (flowOnEach3 = FlowKt.onEach(event21, new e4(this, null))) != null) {
            FlowKt.launchIn(flowOnEach3, getHoneyPotScope());
        }
        MutableSharedFlow event22 = HoneySharedDataKt.getEvent(honeySharedData, "UniversalMoveItem");
        if (event22 != null && (flowOnEach2 = FlowKt.onEach(event22, new r4(this, null))) != null) {
            FlowKt.launchIn(flowOnEach2, getHoneyPotScope());
        }
        MutableSharedFlow event23 = HoneySharedDataKt.getEvent(honeySharedData, "OverviewToggleOnHomeTop");
        if (event23 == null || (flowOnEach = FlowKt.onEach(event23, new t3(this, null))) == null) {
            return;
        }
        FlowKt.launchIn(flowOnEach, getHoneyPotScope());
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void refresh(int i6) {
        WorkspaceViewModel workspaceViewModelK = k();
        workspaceViewModelK.getClass();
        LogTagBuildersKt.info(workspaceViewModelK, "refresh " + i6);
        if (i6 == 1) {
            if (((Boolean) workspaceViewModelK.f7584h0.getValue()).booleanValue()) {
                LogTagBuildersKt.info(workspaceViewModelK, "pending refresh - loading");
                workspaceViewModelK.f7570a2 = new pf.d2(workspaceViewModelK);
            } else {
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModelK), null, null, new pf.f2(workspaceViewModelK, null), 3, null);
            }
        }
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
        WorkspaceFastRecyclerView workspaceFastRecyclerView = this.H;
        if (workspaceFastRecyclerView != null) {
            workspaceFastRecyclerView.skipScroll();
        } else {
            gi.k.Z("workspaceFastRecyclerView");
            throw null;
        }
    }
}
