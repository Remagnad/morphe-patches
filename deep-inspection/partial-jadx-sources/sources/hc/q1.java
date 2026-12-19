package hc;

import android.content.ComponentName;
import android.content.Context;
import android.graphics.Point;
import android.graphics.PointF;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.Trace;
import android.view.KeyEvent;
import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModelKt;
import androidx.lifecycle.ViewModelLazy;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.performance.BinderChecker;
import com.honeyspace.common.ui.taskbar.TaskbarController;
import com.honeyspace.common.utils.ExtensionFloat;
import com.honeyspace.common.utils.whitebg.WhiteBgColorUpdater;
import com.honeyspace.sdk.ActivityResultInfo;
import com.honeyspace.sdk.AppTransitionListener;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.KeyEventActionReceiver;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.ModelItemSupplier;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.sdk.transition.CloseTarget;
import com.honeyspace.sdk.transition.SearchableView;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.LocatedAppBouncing;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.MultiSelectPanel;
import com.honeyspace.ui.common.databinding.MultiSelectPanelBinding;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.taskbar.HotseatAndTaskbarSALoggingHelper;
import com.honeyspace.ui.common.tips.TaskbarTips;
import com.honeyspace.ui.common.trace.TraceUtils;
import com.honeyspace.ui.common.util.InterpolatorUtil;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatContainer;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatSharedViewModel;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import com.samsung.android.honeyboard.plugins.board.BoardRequestInfo;
import com.sec.android.app.launcher.R;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.WeakHashMap;
import java.util.concurrent.CancellationException;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class q1 extends e implements AppTransitionListener, KeyEventActionReceiver {
    public final ViewModelLazy A;
    public final ViewModelLazy B;
    public HoneyState C;
    public HotseatCellLayout D;
    public h0 E;

    @Inject
    public ClipDataHelper clipDataHelper;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final HoneySharedData f13443l;

    @Inject
    public LocatedAppBouncing locatedAppBouncing;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final QuickOptionUtil f13444m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final HoneySystemSource f13445n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ShortcutDataSource f13446o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final HoneyActionController f13447p;

    @Inject
    public PreferenceDataSource preferenceDataSource;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final CombinedDexInfo f13448q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final WhiteBgColorUpdater f13449r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final DeviceStatusSource f13450s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final cc.f f13451t;

    @Inject
    public TaskbarTips taskbarTips;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final VibratorUtil f13452u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final HotseatAndTaskbarSALoggingHelper f13453v;
    public final SALogging w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final TaskbarController f13454x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final TaskbarUtil f13455y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final String f13456z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public q1(Context context, HoneySharedData honeySharedData, QuickOptionUtil quickOptionUtil, HoneySystemSource honeySystemSource, ShortcutDataSource shortcutDataSource, HoneyActionController honeyActionController, CombinedDexInfo combinedDexInfo, WhiteBgColorUpdater whiteBgColorUpdater, DeviceStatusSource deviceStatusSource, cc.f fVar, VibratorUtil vibratorUtil, HotseatAndTaskbarSALoggingHelper hotseatAndTaskbarSALoggingHelper, SALogging sALogging, TaskbarController taskbarController, TaskbarUtil taskbarUtil) {
        super(context, honeySharedData, combinedDexInfo);
        gi.k.m(context, "context");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(quickOptionUtil, "quickOptionUtil");
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(shortcutDataSource, "shortcutDataSource");
        gi.k.m(honeyActionController, "honeyActionController");
        gi.k.m(combinedDexInfo, "combinedDexInfo");
        gi.k.m(whiteBgColorUpdater, "whiteBgColorUpdater");
        gi.k.m(deviceStatusSource, "deviceStatusSource");
        gi.k.m(fVar, "taskUtil");
        gi.k.m(vibratorUtil, "vibratorUtil");
        gi.k.m(hotseatAndTaskbarSALoggingHelper, "hotseatAndTaskbarSALoggingHelper");
        gi.k.m(sALogging, "saLogging");
        gi.k.m(taskbarController, "taskbarController");
        gi.k.m(taskbarUtil, "taskbarUtil");
        this.f13443l = honeySharedData;
        this.f13444m = quickOptionUtil;
        this.f13445n = honeySystemSource;
        this.f13446o = shortcutDataSource;
        this.f13447p = honeyActionController;
        this.f13448q = combinedDexInfo;
        this.f13449r = whiteBgColorUpdater;
        this.f13450s = deviceStatusSource;
        this.f13451t = fVar;
        this.f13452u = vibratorUtil;
        this.f13453v = hotseatAndTaskbarSALoggingHelper;
        this.w = sALogging;
        this.f13454x = taskbarController;
        this.f13455y = taskbarUtil;
        this.f13456z = android.support.v4.media.e.l("HotseatPot@", System.identityHashCode(this));
        o1 o1Var = new o1(this);
        this.A = new ViewModelLazy(kotlin.jvm.internal.a0.a(HotseatViewModel.class), new r9.l(this, 10), o1Var, null, 8, null);
        n1 n1Var = new n1(this);
        ka.r1 r1Var = new ka.r1(this, 3);
        this.B = new ViewModelLazy(kotlin.jvm.internal.a0.a(HotseatSharedViewModel.class), r1Var, n1Var, null, 8, null);
        this.C = HomeScreen.Normal.INSTANCE;
    }

    public static final HotseatSharedViewModel f(q1 q1Var) {
        return (HotseatSharedViewModel) q1Var.B.getValue();
    }

    public static final void j(q1 q1Var) {
        fc.m mVar = (fc.m) q1Var.k().K().getValue();
        if (mVar != null) {
            if (!q1Var.k().X) {
                MutableStateFlow mutableStateFlow = q1Var.k().Z;
                fc.l lVar = mVar.f11010h;
                mutableStateFlow.setValue(Integer.valueOf(((lVar.g() - ((Number) lVar.c().getValue()).intValue()) - ((Number) lVar.d().getValue()).intValue()) / Math.max(q1Var.k().P.size(), 1)));
            }
            h0 h0Var = q1Var.E;
            if (h0Var == null) {
                gi.k.Z("hotseatAdapter");
                throw null;
            }
            h0Var.r();
            h0 h0Var2 = q1Var.E;
            if (h0Var2 != null) {
                h0Var2.p(mVar.f11011i.getIconSize());
            } else {
                gi.k.Z("hotseatAdapter");
                throw null;
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r13v10 */
    /* JADX WARN: Type inference failed for: r13v11 */
    /* JADX WARN: Type inference failed for: r13v12 */
    /* JADX WARN: Type inference failed for: r13v13 */
    /* JADX WARN: Type inference failed for: r13v5, types: [com.honeyspace.common.log.LogTag, ic.a] */
    @Override // hc.e
    public final void a(boolean z2) {
        ?? tVar;
        if (m()) {
            if (z2) {
                HotseatCellLayout hotseatCellLayout = this.D;
                if (hotseatCellLayout == null) {
                    gi.k.Z("hotseatCellLayout");
                    throw null;
                }
                HotseatViewModel hotseatViewModelK = k();
                Context context = getContext();
                ClipDataHelper clipDataHelper = this.clipDataHelper;
                if (clipDataHelper == null) {
                    gi.k.Z("clipDataHelper");
                    throw null;
                }
                tVar = new ic.q(hotseatCellLayout, hotseatViewModelK, context, clipDataHelper);
            } else {
                TaskbarTips taskbarTips = this.taskbarTips;
                if (taskbarTips == null) {
                    gi.k.Z("taskbarTips");
                    throw null;
                }
                tVar = new ic.u(taskbarTips);
            }
        } else if (k().X) {
            TaskbarTips taskbarTips2 = this.taskbarTips;
            if (taskbarTips2 == null) {
                gi.k.Z("taskbarTips");
                throw null;
            }
            tVar = new ic.u(taskbarTips2);
        } else {
            HotseatCellLayout hotseatCellLayout2 = this.D;
            if (hotseatCellLayout2 == null) {
                gi.k.Z("hotseatCellLayout");
                throw null;
            }
            ClipDataHelper clipDataHelper2 = this.clipDataHelper;
            if (clipDataHelper2 == null) {
                gi.k.Z("clipDataHelper");
                throw null;
            }
            tVar = new ic.t(hotseatCellLayout2, clipDataHelper2, this, this.w, getContext(), this.f13443l);
        }
        this.f13249i = tVar;
        h0 h0Var = this.E;
        if (h0Var == null) {
            gi.k.Z("hotseatAdapter");
            throw null;
        }
        ic.a aVar = h0Var.A;
        ic.o oVar = aVar instanceof ic.o ? (ic.o) aVar : null;
        if (oVar != null) {
            Job.DefaultImpls.cancel$default(oVar.f14280z, (CancellationException) null, 1, (Object) null);
        }
        h0Var.A = tVar;
        LogTagBuildersKt.info(h0Var, "updateDragOperator - " + tVar.getTag());
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void changeState(HoneyState honeyState, float f10) {
        gi.k.m(honeyState, "honeyState");
        HotseatViewModel hotseatViewModelK = k();
        HoneyState honeyState2 = this.C;
        hotseatViewModelK.getClass();
        gi.k.m(honeyState2, "currentState");
        boolean zD = gi.k.d(honeyState, HomeScreen.Edit.INSTANCE);
        MutableLiveData mutableLiveData = hotseatViewModelK.V;
        MutableLiveData mutableLiveData2 = hotseatViewModelK.U;
        boolean z2 = false;
        if (zD) {
            float interpolation = InterpolatorUtil.Companion.getDEACCEL_2_INTERPOLATOR().getInterpolation(f10);
            if ((gi.k.d(honeyState2, HomeScreen.WidgetList.INSTANCE) && gi.k.c((Float) mutableLiveData.getValue(), 0.0f)) ? false : true) {
                mutableLiveData2.setValue(Float.valueOf(ExtensionFloat.INSTANCE.comp(interpolation)));
            }
        } else {
            if (gi.k.d(honeyState, HomeScreen.WidgetList.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.Grid.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.FolderSelect.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.AddWidget.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.AddWidgetFolder.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.StackedWidgetEdit.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.EditStackWidgetList.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.CreateStackWidgetList.INSTANCE)) {
                float interpolation2 = InterpolatorUtil.Companion.getDEACCEL_2_INTERPOLATOR().getInterpolation(f10);
                if (!gi.k.c((Float) mutableLiveData.getValue(), 0.0f)) {
                    mutableLiveData2.setValue(Float.valueOf(1.0f - (interpolation2 * 1.0f)));
                }
            } else if (!gi.k.d(honeyState, HomeScreen.OpenFolder.INSTANCE)) {
                if (!(gi.k.d(honeyState, HomeScreen.Transition.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.OpenPopupFolder.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.PopupFolderSelect.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.AddWidgetPopupFolder.INSTANCE))) {
                    HomeScreen.Select select = HomeScreen.Select.INSTANCE;
                    if (gi.k.d(honeyState, select)) {
                        if (!gi.k.c((Float) mutableLiveData2.getValue(), 1.0f)) {
                            mutableLiveData2.setValue(Float.valueOf(1.0f));
                        }
                        hotseatViewModelK.k0(f10, true);
                    } else if (gi.k.d(honeyState, HomeScreen.Drag.INSTANCE)) {
                        if (!gi.k.c((Float) mutableLiveData2.getValue(), 1.0f)) {
                            mutableLiveData2.setValue(Float.valueOf(1.0f));
                        }
                        if (gi.k.d(honeyState2, select)) {
                            hotseatViewModelK.k0(f10, false);
                        }
                    } else if (gi.k.d(honeyState, HomeScreen.Normal.INSTANCE)) {
                        if (!gi.k.c((Float) mutableLiveData2.getValue(), 1.0f)) {
                            mutableLiveData2.setValue(Float.valueOf(1.0f * f10));
                        }
                        if (gi.k.d(honeyState2, select)) {
                            hotseatViewModelK.k0(f10, false);
                        }
                    } else {
                        mutableLiveData2.setValue(Float.valueOf(1.0f * f10));
                    }
                } else if (!gi.k.c((Float) mutableLiveData2.getValue(), 1.0f)) {
                    mutableLiveData2.setValue(Float.valueOf(1.0f));
                }
            } else if ((honeyState2 instanceof HomeScreen.AddWidgetFolder) || (honeyState2 instanceof HomeScreen.FolderSelect)) {
                mutableLiveData2.setValue(Float.valueOf(0.0f));
            } else {
                float interpolation3 = InterpolatorUtil.Companion.getDEACCEL_2_INTERPOLATOR().getInterpolation(f10);
                if (gi.k.c((Float) mutableLiveData2.getValue(), 0.0f) && interpolation3 < 1.0f) {
                    z2 = true;
                }
                if (z2 || !gi.k.c((Float) mutableLiveData2.getValue(), 0.0f)) {
                    mutableLiveData2.setValue(Float.valueOf(1.0f - (interpolation3 * 1.0f)));
                }
            }
        }
        Iterator<T> it = getHoneys().iterator();
        while (it.hasNext()) {
            ((Honey) it.next()).changeState(honeyState, f10);
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final View createView() {
        h0 h0Var;
        Flow flowOnEach;
        MutableSharedFlow event;
        Flow flowOnEach2;
        ViewModelLazy viewModelLazy = this.B;
        HotseatAndTaskbarSALoggingHelper hotseatAndTaskbarSALoggingHelper = this.f13453v;
        try {
            Trace.beginSection("Hotseat createView");
            ec.a aVar = (ec.a) DataBindingUtil.inflate(getLayoutInflater(), R.layout.hotseat_pot_view, null, false);
            int id2 = getHoneyData().getId();
            boolean z2 = k().X;
            HotseatContainer hotseatContainer = aVar.f9665e;
            HotseatCellLayout hotseatCellLayout = aVar.f9666h;
            LogTagBuildersKt.info(this, "createView itemId=" + id2 + ", isTaskbarChild=" + z2 + ", hotseatContainer=" + hotseatContainer);
            HotseatViewModel hotseatViewModelK = k();
            Point point = new Point(l().getWorkspaceCellX().getValue().intValue(), l().getWorkspaceCellY().getValue().intValue());
            StateFlow<Integer> workspaceCellXForCover = l().getWorkspaceCellXForCover();
            int iIntValue = workspaceCellXForCover != null ? workspaceCellXForCover.getValue().intValue() : l().getWorkspaceCellX().getValue().intValue();
            StateFlow<Integer> workspaceCellYForCover = l().getWorkspaceCellYForCover();
            Point point2 = new Point(iIntValue, workspaceCellYForCover != null ? workspaceCellYForCover.getValue().intValue() : l().getWorkspaceCellY().getValue().intValue());
            int i6 = 1;
            if (n()) {
                hotseatViewModelK.f7003p0 = true;
            }
            int id3 = getHoneyData().getId();
            if (hotseatViewModelK.L != id3) {
                hotseatViewModelK.L = id3;
                HotseatViewModel.U(hotseatViewModelK, id3);
            }
            hotseatViewModelK.e0(new fc.m(getContext(), l().getHotseatCount().getValue().intValue(), point, point2, this.f13448q, hotseatViewModelK.X, this.f13450s, hotseatViewModelK.f7003p0, hotseatViewModelK.D()));
            if (!n()) {
                hotseatViewModelK.M();
                hotseatViewModelK.f7005q0 = new u0(this);
                if (ModelFeature.Companion.isFoldModel() && !k().X) {
                    HotseatViewModel hotseatViewModelK2 = k();
                    xa.i iVar = new xa.i(this, i6);
                    hotseatViewModelK2.getClass();
                    hotseatViewModelK2.f7009s0 = iVar;
                    HotseatViewModel hotseatViewModelK3 = k();
                    dc.o oVar = new dc.o(i6, this);
                    hotseatViewModelK3.getClass();
                    hotseatViewModelK3.f7011t0 = oVar;
                }
            }
            aVar.c(hotseatViewModelK);
            HotseatViewModel hotseatViewModelK4 = k();
            QuickOptionUtil quickOptionUtil = this.f13444m;
            HoneySharedData honeySharedData = this.f13443l;
            HoneySystemSource honeySystemSource = this.f13445n;
            ShortcutDataSource shortcutDataSource = this.f13446o;
            HoneyScreenManager honeyScreenManager = getHoneyScreenManager();
            HoneyActionController honeyActionController = this.f13447p;
            LocatedAppBouncing locatedAppBouncing = this.locatedAppBouncing;
            if (locatedAppBouncing == null) {
                gi.k.Z("locatedAppBouncing");
                throw null;
            }
            gi.k.l(hotseatCellLayout, "hotseatLayout");
            TaskbarTips taskbarTips = this.taskbarTips;
            if (taskbarTips == null) {
                gi.k.Z("taskbarTips");
                throw null;
            }
            h0 h0Var2 = new h0(this, hotseatViewModelK4, quickOptionUtil, honeySharedData, honeySystemSource, shortcutDataSource, honeyScreenManager, honeyActionController, locatedAppBouncing, hotseatCellLayout, taskbarTips, this.f13448q, this.f13450s, this.f13452u, this.f13451t, (HotseatSharedViewModel) viewModelLazy.getValue(), this.f13455y);
            if (m() && k().X) {
                h0Var = h0Var2;
                h0Var.B = new b(k().F, this.f13444m, getContext());
            } else {
                h0Var = h0Var2;
            }
            this.E = h0Var;
            HotseatContainer hotseatContainer2 = aVar.f9665e;
            hotseatContainer2.setup(k());
            hotseatContainer2.setOnDragListener(new s0(0, this));
            h0 h0Var3 = this.E;
            if (h0Var3 == null) {
                gi.k.Z("hotseatAdapter");
                throw null;
            }
            hotseatCellLayout.setAdapter(h0Var3);
            hotseatCellLayout.setParentHoney(this);
            hotseatCellLayout.setViewModel(k());
            hotseatCellLayout.setTaskbarController(this.f13454x);
            this.D = hotseatCellLayout;
            FlowKt.launchIn(FlowKt.onEach(k().O, new v0(this, ((HotseatSharedViewModel) viewModelLazy.getValue()).f6976i, null)), getHoneyPotScope());
            HotseatSharedViewModel hotseatSharedViewModel = (HotseatSharedViewModel) viewModelLazy.getValue();
            hotseatSharedViewModel.f6976i = hotseatSharedViewModel.f6974e.getCurrentDisplay();
            FlowKt.launchIn(FlowKt.onEach(k().f6980b0, new w0(this, null)), getHoneyPotScope());
            FlowKt.launchIn(FlowKt.onEach(FlowKt.drop(this.f13449r.getDarkFont(), 1), new x0(this, null)), getHoneyPotScope());
            boolean z3 = k().X;
            HoneySharedData honeySharedData2 = this.f13443l;
            if (!z3 && (event = HoneySharedDataKt.getEvent(honeySharedData2, "WorkspaceGridChanged")) != null && (flowOnEach2 = FlowKt.onEach(event, new y0(this, null))) != null) {
                FlowKt.launchIn(flowOnEach2, getHoneyPotScope());
            }
            View root = aVar.getRoot();
            gi.k.l(root, "root");
            WeakHashMap weakHashMap = y0.y0.f25901a;
            if (!y0.n0.c(root) || root.isLayoutRequested()) {
                root.addOnLayoutChangeListener(new androidx.appcompat.widget.o2(4, this));
            } else {
                j(this);
            }
            aVar.setLifecycleOwner(this);
            hotseatAndTaskbarSALoggingHelper.setup(new m0(1, k()), new m0(2, k()));
            hotseatAndTaskbarSALoggingHelper.startHotseat();
            FlowKt.launchIn(FlowKt.onEach(k().f6993k0, new p1(this, null)), getHoneyPotScope());
            MutableSharedFlow event2 = HoneySharedDataKt.getEvent(honeySharedData2, "CloseMultiInstanceRunningApps");
            if (event2 != null && (flowOnEach = FlowKt.onEach(event2, new t0(this, null))) != null) {
                FlowKt.launchIn(flowOnEach, getHoneyPotScope());
            }
            View root2 = aVar.getRoot();
            gi.k.l(root2, "root");
            Trace.endSection();
            return root2;
        } catch (Throwable th2) {
            Trace.endSection();
            throw th2;
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void doOnStateChangeEnd(HoneyState honeyState) {
        gi.k.m(honeyState, "honeyState");
        super.doOnStateChangeEnd(honeyState);
        HotseatViewModel hotseatViewModelK = k();
        hotseatViewModelK.getClass();
        LogTagBuildersKt.info(hotseatViewModelK, "doOnStateChangeEnd " + honeyState);
        hotseatViewModelK.f6997m0 = false;
        hotseatViewModelK.f6999n0 = honeyState;
        this.C = honeyState;
        if (gi.k.d(honeyState, HomeScreen.Select.INSTANCE)) {
            o();
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void doOnStateChangeStart(HoneyState honeyState, long j10, boolean z2) {
        gi.k.m(honeyState, "honeyState");
        super.doOnStateChangeStart(honeyState, j10, z2);
        HotseatViewModel hotseatViewModelK = k();
        hotseatViewModelK.getClass();
        LogTagBuildersKt.info(hotseatViewModelK, "doOnStateChangeStart " + honeyState);
        hotseatViewModelK.f6997m0 = true;
        hotseatViewModelK.f6999n0 = honeyState;
        boolean zD = gi.k.d(honeyState, HomeScreen.Select.INSTANCE);
        MutableLiveData mutableLiveData = hotseatViewModelK.Q;
        if (zD) {
            mutableLiveData.setValue(new MultiSelectMode(true, true));
        } else {
            if (gi.k.d(honeyState, HomeScreen.Normal.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.Drag.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.Edit.INSTANCE)) {
                mutableLiveData.setValue(new MultiSelectMode(false, true));
            }
        }
        if (gi.k.d(hotseatViewModelK.f6999n0, HomeScreen.Normal.INSTANCE)) {
            hotseatViewModelK.f6990j.runPendingPackageOperation(hotseatViewModelK.M, ViewModelKt.getViewModelScope(hotseatViewModelK), new jc.r(0, hotseatViewModelK));
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void dump(String str, PrintWriter printWriter, boolean z2) {
        gi.k.m(str, "prefix");
        gi.k.m(printWriter, "writer");
        HotseatViewModel hotseatViewModelK = k();
        hotseatViewModelK.getClass();
        ArrayList arrayList = hotseatViewModelK.P;
        if (z2) {
            StringBuilder sb2 = new StringBuilder(str.concat("  Hotseat ="));
            for (fc.i iVar : nm.m.R0(arrayList, new hb.a0(11))) {
                if (iVar instanceof fc.c) {
                    AppItem appItem = ((fc.c) iVar).f10975j;
                    CharSequence value = appItem.getLabel().getValue();
                    sb2.append(" " + ((Object) value) + "/" + appItem.getComponent().getComponentName().getClassName() + ",");
                } else if (iVar instanceof fc.f) {
                    sb2.append(" " + ((Object) ((fc.f) iVar).f10981j.getLabel().getValue()) + ",");
                }
            }
            printWriter.println(dn.o.N0(sb2));
        } else {
            StringBuilder sb3 = new StringBuilder(" - ");
            sb3.append(ItemType.APP.getValue());
            sb3.append(": ");
            ArrayList arrayList2 = new ArrayList();
            for (Object obj : arrayList) {
                if (obj instanceof fc.c) {
                    arrayList2.add(obj);
                }
            }
            sb3.append(arrayList2.size());
            sb3.append(" ");
            sb3.append(ItemType.FOLDER.getValue());
            sb3.append(": ");
            ArrayList arrayList3 = new ArrayList();
            for (Object obj2 : arrayList) {
                if (obj2 instanceof fc.f) {
                    arrayList3.add(obj2);
                }
            }
            sb3.append(arrayList3.size());
            sb3.append(" ");
            sb3.append(ItemType.DEEP_SHORTCUT.getValue());
            sb3.append(": ");
            ArrayList arrayList4 = new ArrayList();
            for (Object obj3 : arrayList) {
                if (obj3 instanceof fc.e) {
                    arrayList4.add(obj3);
                }
            }
            sb3.append(arrayList4.size());
            sb3.append(" ");
            sb3.append(ItemType.SHORTCUT.getValue());
            sb3.append(": ");
            ArrayList arrayList5 = new ArrayList();
            for (Object obj4 : arrayList) {
                if (obj4 instanceof fc.h) {
                    arrayList5.add(obj4);
                }
            }
            sb3.append(arrayList5.size());
            sb3.append(" ");
            sb3.append(ItemType.PAIR_APPS.getValue());
            sb3.append(": ");
            ArrayList arrayList6 = new ArrayList();
            for (Object obj5 : arrayList) {
                if (obj5 instanceof fc.g) {
                    arrayList6.add(obj5);
                }
            }
            sb3.append(arrayList6.size());
            String string = sb3.toString();
            gi.k.l(string, "toString()");
            printWriter.println(str + "Hotseat Items" + string);
            printWriter.println(str + "  honeys:" + hotseatViewModelK.A0.i());
            Iterator it = nm.m.R0(arrayList, new hb.a0(12)).iterator();
            while (it.hasNext()) {
                printWriter.println(str + BinderChecker.LINE_PREFIX + ((fc.i) it.next()).a());
            }
        }
        ArrayList arrayList7 = new ArrayList();
        for (Object obj6 : arrayList) {
            if (obj6 instanceof fc.f) {
                arrayList7.add(obj6);
            }
        }
        if (!arrayList7.isEmpty()) {
            printWriter.println(str.concat("  Folder"));
        }
        List<Honey> honeys = getHoneys();
        ArrayList arrayList8 = new ArrayList();
        for (Object obj7 : honeys) {
            if (obj7 instanceof HoneyPot) {
                arrayList8.add(obj7);
            }
        }
        Iterator it2 = arrayList8.iterator();
        while (it2.hasNext()) {
            ((HoneyPot) it2.next()).dump(str, printWriter, z2);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v1 */
    /* JADX WARN: Type inference failed for: r4v10 */
    /* JADX WARN: Type inference failed for: r4v2, types: [android.view.View] */
    /* JADX WARN: Type inference failed for: r4v3 */
    /* JADX WARN: Type inference failed for: r4v7 */
    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.transition.CloseTarget
    public final CloseTarget.Value findCloseTarget(CloseTarget.Key key, boolean z2) {
        gi.k.m(key, "key");
        int i6 = 0;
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
        ModelItemSupplier targetItemSupplier$default = CloseTarget.DefaultImpls.getTargetItemSupplier$default(this, k().P, key, null, 4, null);
        if (targetItemSupplier$default == null) {
            return null;
        }
        h0 h0Var = this.E;
        if (h0Var == null) {
            gi.k.Z("hotseatAdapter");
            throw null;
        }
        ComponentName componentName = targetItemSupplier$default instanceof fc.c ? ((fc.c) targetItemSupplier$default).f10975j.getComponent().getComponentName() : null;
        HotseatCellLayout hotseatCellLayout = h0Var.f13309p;
        int childCount = hotseatCellLayout.getChildCount();
        ?? r10 = 0;
        while (i6 < childCount) {
            KeyEvent.Callback childAt = hotseatCellLayout.getChildAt(i6);
            gi.k.l(childAt, "getChildAt(index)");
            if (childAt instanceof SearchableView) {
                SearchableView searchableView = (SearchableView) childAt;
                if (searchableView.getItemId() == targetItemSupplier$default.getItem().getId()) {
                    LogTagBuildersKt.info(h0Var, "findCloseTarget : " + searchableView.getItemId() + ", " + componentName);
                    r10 = childAt;
                }
            }
            i6++;
            r10 = r10;
        }
        if (r10 != 0) {
            return new CloseTarget.Value(r10, componentName, targetItemSupplier$default instanceof fc.h);
        }
        return null;
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f13456z;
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
        k().W(activityResultInfo);
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void invokeSkipScroll() {
        Honey parent = getParent();
        HoneyPot honeyPot = parent instanceof HoneyPot ? (HoneyPot) parent : null;
        if (honeyPot != null) {
            honeyPot.invokeSkipScroll();
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final boolean isTapVacantCellEvent(PointF pointF) {
        gi.k.m(pointF, "pointF");
        HotseatCellLayout hotseatCellLayout = this.D;
        if (hotseatCellLayout == null) {
            gi.k.Z("hotseatCellLayout");
            throw null;
        }
        boolean zIsTabletModel = ModelFeature.Companion.isTabletModel();
        for (View view : k9.a.B(hotseatCellLayout)) {
            Rect rect = new Rect();
            gi.k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
            IconView iconView = (IconView) view;
            view.getGlobalVisibleRect(rect);
            boolean z2 = iconView.getContext().getResources().getConfiguration().orientation == 2;
            int i6 = rect.left;
            int iWidth = (!z2 || zIsTabletModel) ? (rect.width() - iconView.iconSize()) / 2 : hotseatCellLayout.getChildCount() <= 1 ? (rect.width() - (iconView.iconSize() + ((int) iconView.getLabelLength()))) / 2 : 0;
            int i10 = i6 + iWidth;
            int iIconSize = iconView.iconSize() + i10 + ((!z2 || zIsTabletModel) ? 0 : iconView.getIconStyle().getDrawablePadding() + ((int) iconView.getLabelLength()));
            int iHeight = ((rect.height() - iconView.iconSize()) / 2) + rect.top;
            int iIconSize2 = iconView.iconSize() + iHeight;
            float f10 = pointF.x;
            if (f10 > i10 && f10 < iIconSize) {
                float f11 = pointF.y;
                if (f11 > iHeight && f11 < iIconSize2) {
                    return false;
                }
            }
        }
        return true;
    }

    public final HotseatViewModel k() {
        return (HotseatViewModel) this.A.getValue();
    }

    public final PreferenceDataSource l() {
        PreferenceDataSource preferenceDataSource = this.preferenceDataSource;
        if (preferenceDataSource != null) {
            return preferenceDataSource;
        }
        gi.k.Z("preferenceDataSource");
        throw null;
    }

    public final boolean m() {
        return this.f13448q.isDockedTaskbar().getValue().booleanValue();
    }

    public final boolean n() {
        HoneyData honeyData;
        Bundle bundleData;
        Honey root = getRoot();
        HoneyPot honeyPot = root instanceof HoneyPot ? (HoneyPot) root : null;
        return (honeyPot == null || (honeyData = honeyPot.getHoneyData()) == null || (bundleData = honeyData.getBundleData()) == null || !bundleData.getBoolean(BoardRequestInfo.VALUE_BOARD_SEARCH_PREVIEW_TYPE_PREVIEW)) ? false : true;
    }

    public final void o() {
        int id2;
        HoneyData data;
        FrameLayout frameLayout = (FrameLayout) getRoot().getView().findViewById(R.id.multi_select_panel);
        if (frameLayout != null) {
            MultiSelectPanelBinding multiSelectPanelBinding = (MultiSelectPanelBinding) DataBindingUtil.getBinding(frameLayout);
            MultiSelectPanel vm2 = multiSelectPanelBinding != null ? multiSelectPanelBinding.getVm() : null;
            if (vm2 == null) {
                return;
            }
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
                View view = ((Honey) it3.next()).getView();
                gi.k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                arrayList3.add((IconView) view);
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

    @Override // hc.e, com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void onCreate() {
        super.onCreate();
        HotseatViewModel hotseatViewModelK = k();
        Honey parent = getParent();
        hotseatViewModelK.X = !gi.k.d(parent != null ? parent.getType() : null, HoneyType.HOME_SCREEN.getType());
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.ui.common.entity.HoneyUIComponent, com.honeyspace.sdk.Honey
    public final void onDestroy() {
        TraceUtils.INSTANCE.setTag("hotseat onDestroy", new c(2, this));
    }

    @Override // com.honeyspace.sdk.KeyEventActionReceiver
    public final void onHomeKeyClick() {
        HotseatViewModel hotseatViewModelK = k();
        if (hotseatViewModelK.f6984e0 != null) {
            LogTagBuildersKt.info(hotseatViewModelK, "clearPendingItem()");
            HotseatViewModel.j0(hotseatViewModelK, true, false, null, true, null, false, 54);
            hotseatViewModelK.f6984e0 = null;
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

    @Override // com.honeyspace.sdk.KeyEventActionReceiver
    public final void onSearchKeyClick() {
        KeyEventActionReceiver.DefaultImpls.onSearchKeyClick(this);
    }

    @Override // com.honeyspace.sdk.AppTransitionListener
    public final void onTransitionAnimEnd() {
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
        Iterator<T> it = getHoneys().iterator();
        while (it.hasNext()) {
            ((Honey) it.next()).onUiModeUpdated();
        }
    }

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void onUpdateWindowBounds() {
        LogTagBuildersKt.info(this, "onUpdateWindowBounds");
        p(null);
    }

    @Override // hc.e, com.honeyspace.ui.common.entity.HoneyPot
    public final void onViewCreated() {
        Flow flowOnEach;
        Flow flowOnEach2;
        Flow flowOnEach3;
        Flow flowOnEach4;
        Flow flowOnEach5;
        Flow flowOnEach6;
        Flow flowOnEach7;
        Flow flowOnEach8;
        Flow flowOnEach9;
        Flow flowOnEach10;
        Flow flowOnEach11;
        Flow flowOnEach12;
        super.onViewCreated();
        if (!n()) {
            FlowKt.launchIn(FlowKt.onEach(k().f6981c0, new h1(this, null)), getHoneyPotScope());
            boolean z2 = !k().X || m();
            HoneySharedData honeySharedData = this.f13443l;
            if (z2) {
                MutableSharedFlow event = HoneySharedDataKt.getEvent(honeySharedData, "CreateHomeFolder");
                if (event != null && (flowOnEach12 = FlowKt.onEach(event, new e1(this, null))) != null) {
                    FlowKt.launchIn(flowOnEach12, getHoneyPotScope());
                }
                MutableSharedFlow event2 = HoneySharedDataKt.getEvent(honeySharedData, "RemoveFromHome");
                if (event2 != null && (flowOnEach11 = FlowKt.onEach(event2, new l1(this, null))) != null) {
                    FlowKt.launchIn(flowOnEach11, getHoneyPotScope());
                }
                MutableSharedFlow event3 = HoneySharedDataKt.getEvent(honeySharedData, "LocateApp");
                if (event3 != null && (flowOnEach10 = FlowKt.onEach(event3, new g1(this, null))) != null) {
                    FlowKt.launchIn(flowOnEach10, getHoneyPotScope());
                }
                MutableSharedFlow event4 = HoneySharedDataKt.getEvent(honeySharedData, "HideApps");
                if (event4 != null && (flowOnEach9 = FlowKt.onEach(event4, new f1(this, null))) != null) {
                    FlowKt.launchIn(flowOnEach9, getHoneyPotScope());
                }
                MutableSharedFlow event5 = HoneySharedDataKt.getEvent(honeySharedData, "AddFolderItem");
                if (event5 != null && (flowOnEach8 = FlowKt.onEach(event5, new b1(this, null))) != null) {
                    FlowKt.launchIn(flowOnEach8, getHoneyPotScope());
                }
                MutableSharedFlow event6 = HoneySharedDataKt.getEvent(honeySharedData, "RemoveFolder");
                if (event6 != null && (flowOnEach7 = FlowKt.onEach(event6, new k1(this, null))) != null) {
                    FlowKt.launchIn(flowOnEach7, getHoneyPotScope());
                }
                MutableSharedFlow event7 = HoneySharedDataKt.getEvent(honeySharedData, "AccessibilityMoveItem");
                if (event7 != null && (flowOnEach6 = FlowKt.onEach(event7, new a1(this, null))) != null) {
                    FlowKt.launchIn(flowOnEach6, getHoneyPotScope());
                }
                MutableSharedFlow event8 = HoneySharedDataKt.getEvent(honeySharedData, "UniversalMoveItem");
                if (event8 != null && (flowOnEach5 = FlowKt.onEach(event8, new m1(this, null))) != null) {
                    FlowKt.launchIn(flowOnEach5, getHoneyPotScope());
                }
            }
            MutableSharedFlow event9 = HoneySharedDataKt.getEvent(honeySharedData, "OpenQuickOption");
            if (event9 != null && (flowOnEach4 = FlowKt.onEach(event9, new i1(this, null))) != null) {
                FlowKt.launchIn(flowOnEach4, getHoneyPotScope());
            }
            MutableSharedFlow event10 = HoneySharedDataKt.getEvent(honeySharedData, "CloseQuickOption");
            if (event10 != null && (flowOnEach3 = FlowKt.onEach(event10, new c1(this, null))) != null) {
                FlowKt.launchIn(flowOnEach3, getHoneyPotScope());
            }
            MutableSharedFlow event11 = HoneySharedDataKt.getEvent(honeySharedData, "OpenQuickOption");
            if (event11 != null && (flowOnEach2 = FlowKt.onEach(event11, new j1(this, null))) != null) {
                FlowKt.launchIn(flowOnEach2, getHoneyPotScope());
            }
            MutableSharedFlow event12 = HoneySharedDataKt.getEvent(honeySharedData, "CloseQuickOption");
            if (event12 != null && (flowOnEach = FlowKt.onEach(event12, new d1(this, null))) != null) {
                FlowKt.launchIn(flowOnEach, getHoneyPotScope());
            }
        }
        HotseatCellLayout hotseatCellLayout = this.D;
        if (hotseatCellLayout != null) {
            hotseatCellLayout.setViewCreated(true);
        } else {
            gi.k.Z("hotseatCellLayout");
            throw null;
        }
    }

    public final void p(Point point) {
        Point point2;
        HotseatViewModel hotseatViewModelK = k();
        boolean z2 = hotseatViewModelK.f7003p0;
        DeviceStatusSource deviceStatusSource = this.f13450s;
        Point point3 = (!deviceStatusSource.isMainState(z2) || point == null) ? new Point(l().getWorkspaceCellX().getValue().intValue(), l().getWorkspaceCellY().getValue().intValue()) : point;
        if (!deviceStatusSource.isCoverState(hotseatViewModelK.f7003p0) || point == null) {
            StateFlow<Integer> workspaceCellXForCover = l().getWorkspaceCellXForCover();
            int iIntValue = workspaceCellXForCover != null ? workspaceCellXForCover.getValue().intValue() : l().getWorkspaceCellX().getValue().intValue();
            StateFlow<Integer> workspaceCellYForCover = l().getWorkspaceCellYForCover();
            point2 = new Point(iIntValue, workspaceCellYForCover != null ? workspaceCellYForCover.getValue().intValue() : l().getWorkspaceCellY().getValue().intValue());
        } else {
            point2 = point;
        }
        Context context = getContext();
        HotseatCellLayout hotseatCellLayout = this.D;
        if (hotseatCellLayout == null) {
            gi.k.Z("hotseatCellLayout");
            throw null;
        }
        hotseatViewModelK.e0(new fc.m(context, hotseatCellLayout.getCellX(), point3, point2, this.f13448q, hotseatViewModelK.X, this.f13450s, n(), hotseatViewModelK.D()));
        if (hotseatViewModelK.X) {
            return;
        }
        HotseatCellLayout hotseatCellLayout2 = this.D;
        if (hotseatCellLayout2 != null) {
            hotseatCellLayout2.y(false);
        } else {
            gi.k.Z("hotseatCellLayout");
            throw null;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.entity.HoneyPot
    public final void refresh(int i6) {
        LogTagBuildersKt.info(this, "refresh()");
        HotseatViewModel hotseatViewModelK = k();
        if (i6 != 1) {
            hotseatViewModelK.getClass();
        } else if (((Boolean) hotseatViewModelK.f6993k0.getValue()).booleanValue()) {
            LogTagBuildersKt.info(hotseatViewModelK, "pending refresh - loading");
            hotseatViewModelK.f7013u0 = new jc.t0(hotseatViewModelK);
        } else {
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModelK), null, null, new jc.u0(hotseatViewModelK, null), 3, null);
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

    @Override // com.honeyspace.ui.common.entity.HoneyPot, com.honeyspace.sdk.Honey
    public final void updateData(HoneyData honeyData) {
        List<Object> data;
        IconStyle iconStyle;
        gi.k.m(honeyData, "honeyData");
        LogTagBuildersKt.info(this, "updateData");
        HotseatCellLayout hotseatCellLayout = this.D;
        if (hotseatCellLayout == null) {
            gi.k.Z("hotseatCellLayout");
            throw null;
        }
        if (hotseatCellLayout.getDragging() && k().Q()) {
            return;
        }
        if (k().X && k().S() && (data = honeyData.getData()) != null) {
            Object obj = data.get(0);
            gi.k.k(obj, "null cannot be cast to non-null type kotlin.Int");
            int iIntValue = ((Integer) obj).intValue();
            Object obj2 = data.get(1);
            gi.k.k(obj2, "null cannot be cast to non-null type kotlin.Int");
            int iIntValue2 = ((Integer) obj2).intValue();
            LogTagBuildersKt.info(this, "updateData iconSize = " + iIntValue + ", itemWidth = " + iIntValue2);
            fc.m mVar = (fc.m) k().K().getValue();
            IconStyle iconStyle2 = mVar != null ? mVar.f11011i : null;
            fc.m mVar2 = (fc.m) k().K().getValue();
            if (mVar2 != null) {
                if (iconStyle2 == null || (iconStyle = iconStyle2.copy((32766 & 1) != 0 ? iconStyle2.iconSize : iIntValue, (32766 & 2) != 0 ? iconStyle2.hideLabel : false, (32766 & 4) != 0 ? iconStyle2.orientation : 0, (32766 & 8) != 0 ? iconStyle2.maxLine : 0, (32766 & 16) != 0 ? iconStyle2.textColor : 0, (32766 & 32) != 0 ? iconStyle2.drawablePadding : 0, (32766 & 64) != 0 ? iconStyle2.textSize : 0.0f, (32766 & 128) != 0 ? iconStyle2.hideBadge : false, (32766 & 256) != 0 ? iconStyle2.shadowRadius : 0.0f, (32766 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? iconStyle2.shadowDx : 0.0f, (32766 & 1024) != 0 ? iconStyle2.shadowDy : 0.0f, (32766 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? iconStyle2.shadowColor : 0, (32766 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? iconStyle2.iconPadding : null, (32766 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? iconStyle2.adjustIconSize : false, (32766 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? iconStyle2.applyThemeLabel : false)) == null) {
                    iconStyle = new IconStyle(0, false, 0, 0, 0, 0, 0.0f, false, 0.0f, 0.0f, 0.0f, 0, null, false, false, 32767, null);
                }
                mVar2.f11011i = iconStyle;
            }
            k().Z.setValue(Integer.valueOf(iIntValue2));
            if (m()) {
                h0 h0Var = this.E;
                if (h0Var == null) {
                    gi.k.Z("hotseatAdapter");
                    throw null;
                }
                h0Var.r();
                h0 h0Var2 = this.E;
                if (h0Var2 == null) {
                    gi.k.Z("hotseatAdapter");
                    throw null;
                }
                h0Var2.o(iIntValue);
                h0 h0Var3 = this.E;
                if (h0Var3 == null) {
                    gi.k.Z("hotseatAdapter");
                    throw null;
                }
                h0Var3.p(iIntValue);
            } else {
                HotseatViewModel.U(k(), honeyData.getId());
            }
        }
        super.updateData(honeyData);
    }
}
