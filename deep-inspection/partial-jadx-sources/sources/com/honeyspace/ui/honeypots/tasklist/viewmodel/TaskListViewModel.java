package com.honeyspace.ui.honeypots.tasklist.viewmodel;

import android.app.Activity;
import android.content.Context;
import android.content.pm.ActivityInfo;
import android.content.res.Resources;
import android.hardware.Sensor;
import android.hardware.SensorManager;
import android.support.v4.media.e;
import android.view.Window;
import android.view.WindowManager;
import androidx.lifecycle.MediatorLiveData;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import cn.n;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.recents.utilities.Utilities;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.android.systemui.shared.system.PackageManagerWrapper;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.NavigationMode;
import com.honeyspace.recents.OverviewEventHandler;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.sdk.systemui.SystemUiProxy;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.util.GroupTask;
import com.honeyspace.ui.common.util.SplitBounds;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import fe.d;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import jc.q1;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.f;
import nm.m;
import sf.b;
import sf.g;
import t.a;
import ue.a0;
import ue.b0;
import ue.c0;
import ue.k0;
import ue.l0;
import ue.o0;
import ue.p;
import ue.p0;
import ue.q;
import ue.q0;
import ue.r;
import ue.s;
import ue.s0;
import ue.t;
import ue.t0;
import ue.u;
import ue.u0;
import ue.v;
import ue.v0;
import ue.w;
import ue.x;
import ue.y;
import ue.z;
import w8.h0;

/* JADX INFO: loaded from: classes2.dex */
public final class TaskListViewModel extends ViewModel implements LogTag {
    public static final SettingsKey A0;
    public static final SettingsKey B0;
    public static final SettingsKey C0;
    public static final SettingsKey D0;
    public static final SettingsKey E0;
    public static final SettingsKey F0;
    public final MutableLiveData A;
    public final MutableLiveData B;
    public final MutableLiveData C;
    public final MutableLiveData D;
    public final MutableLiveData E;
    public final ArrayList F;
    public final MutableLiveData G;
    public final MutableLiveData H;
    public final MutableLiveData I;
    public final MutableLiveData J;
    public final MutableStateFlow K;
    public final MutableLiveData L;
    public final MutableLiveData M;
    public final MutableLiveData N;
    public final MutableLiveData O;
    public final MutableLiveData P;
    public final MutableLiveData Q;
    public boolean R;
    public final int S;
    public final boolean T;
    public final v0 U;
    public final MutableLiveData V;
    public final MutableLiveData W;
    public final MediatorLiveData X;
    public int Y;
    public int Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public int f7312a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public int f7313b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public boolean f7314c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public boolean f7315d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final d f7316e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public boolean f7317e0;
    public final MutableStateFlow f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public final Flow f7318g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneySystemController f7319h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public boolean f7320h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Context f7321i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public final MutableLiveData f7322i0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final SystemUiProxy f7323j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public final MutableLiveData f7324j0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneySharedData f7325k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public final int f7326k0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final HoneyScreenManager f7327l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public final MutableLiveData f7328l0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final GlobalSettingsDataSource f7329m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public final MutableLiveData f7330m0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final CoroutineDispatcher f7331n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public final MutableLiveData f7332n0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final CoroutineDispatcher f7333o;

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public final MutableLiveData f7334o0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final OverviewEventHandler f7335p;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public final MutableLiveData f7336p0;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final PreferenceDataSource f7337q;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public final MutableLiveData f7338q0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final String f7339r;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public final MutableLiveData f7340r0;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final MutableLiveData f7341s;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public final MutableLiveData f7342s0;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final MutableLiveData f7343t;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public final MutableLiveData f7344t0;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final MutableLiveData f7345u;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public final MutableLiveData f7346u0;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final MutableLiveData f7347v;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public int f7348v0;
    public final MutableLiveData w;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public final SensorManager f7349w0;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final MutableLiveData f7350x;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public final Sensor f7351x0;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final MutableLiveData f7352y;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public boolean f7353y0;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final MutableLiveData f7354z;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public final p0 f7355z0;

    static {
        SettingsKey.Type type = SettingsKey.Type.SYSTEM;
        SettingsKey.Data data = SettingsKey.Data.INT;
        A0 = new SettingsKey(type, "accelerometer_rotation", data, 0);
        SettingsKey.Type type2 = SettingsKey.Type.SECURE;
        B0 = new SettingsKey(type2, "key_toggle_plugin", data, 0);
        C0 = new SettingsKey(type2, "key_layout_type", data, Integer.valueOf(ModelFeature.Companion.isTabletModel() ? 1 : 0));
        D0 = new SettingsKey(type2, "task_changer_key_app_label", data, 0);
        E0 = new SettingsKey(type2, "task_changer_key_mini_mode", data, 0);
        F0 = new SettingsKey(type2, "key_center_running_task", data, 0);
    }

    @Inject
    public TaskListViewModel(d dVar, b bVar, v0 v0Var, v0 v0Var2, HoneySystemController honeySystemController, @ApplicationContext Context context, SystemUiProxy systemUiProxy, HoneySharedData honeySharedData, HoneyScreenManager honeyScreenManager, GlobalSettingsDataSource globalSettingsDataSource, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, OverviewEventHandler overviewEventHandler, g gVar, PreferenceDataSource preferenceDataSource) {
        k.m(dVar, "taskListRepository");
        k.m(bVar, "subViewsFullscreenProgress");
        k.m(v0Var, "internalTaskLock");
        v0 v0Var3 = v0Var2;
        k.m(v0Var3, "drzTaskLock");
        k.m(honeySystemController, "systemController");
        k.m(context, "context");
        k.m(systemUiProxy, "systemUiProxy");
        k.m(honeySharedData, "honeySharedData");
        k.m(honeyScreenManager, "honeyScreenManager");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        k.m(coroutineDispatcher, "defaultDispatcher");
        k.m(coroutineDispatcher2, "mainDispatcher");
        k.m(overviewEventHandler, "overviewEventHandler");
        k.m(gVar, "taskSwiping");
        k.m(preferenceDataSource, "preferenceDataSource");
        this.f7316e = dVar;
        this.f7319h = honeySystemController;
        this.f7321i = context;
        this.f7323j = systemUiProxy;
        this.f7325k = honeySharedData;
        this.f7327l = honeyScreenManager;
        this.f7329m = globalSettingsDataSource;
        this.f7331n = coroutineDispatcher;
        this.f7333o = coroutineDispatcher2;
        this.f7335p = overviewEventHandler;
        this.f7337q = preferenceDataSource;
        this.f7339r = "TaskListViewModel";
        this.f7341s = new MutableLiveData();
        Float fValueOf = Float.valueOf(1.0f);
        MutableLiveData mutableLiveData = new MutableLiveData(fValueOf);
        this.f7343t = mutableLiveData;
        this.f7345u = mutableLiveData;
        Boolean bool = Boolean.FALSE;
        MutableLiveData mutableLiveData2 = new MutableLiveData(bool);
        this.f7347v = mutableLiveData2;
        this.w = mutableLiveData2;
        MutableLiveData mutableLiveData3 = new MutableLiveData(fValueOf);
        this.f7350x = mutableLiveData3;
        this.f7352y = mutableLiveData3;
        MutableLiveData mutableLiveData4 = new MutableLiveData(fValueOf);
        this.f7354z = mutableLiveData4;
        this.A = mutableLiveData4;
        MutableLiveData mutableLiveData5 = new MutableLiveData(fValueOf);
        this.B = mutableLiveData5;
        this.C = mutableLiveData5;
        Float fValueOf2 = Float.valueOf(0.0f);
        MutableLiveData mutableLiveData6 = new MutableLiveData(fValueOf2);
        this.D = mutableLiveData6;
        this.E = mutableLiveData6;
        this.F = new ArrayList();
        Boolean bool2 = Boolean.TRUE;
        MutableLiveData mutableLiveData7 = new MutableLiveData(bool2);
        this.G = mutableLiveData7;
        this.H = mutableLiveData7;
        boolean z2 = false;
        MutableLiveData mutableLiveData8 = new MutableLiveData(new f(0, 0));
        this.I = mutableLiveData8;
        this.J = mutableLiveData8;
        this.K = StateFlowKt.MutableStateFlow(new f(0, 0));
        MutableLiveData mutableLiveData9 = new MutableLiveData(bool);
        this.L = mutableLiveData9;
        this.M = mutableLiveData9;
        MutableLiveData mutableLiveData10 = new MutableLiveData(0);
        this.N = mutableLiveData10;
        this.O = mutableLiveData10;
        MutableLiveData mutableLiveData11 = new MutableLiveData(bool);
        this.P = mutableLiveData11;
        this.Q = mutableLiveData11;
        int maxLongLiveApps = ActivityManagerWrapper.getInstance().getMaxLongLiveApps();
        this.S = maxLongLiveApps;
        boolean z3 = maxLongLiveApps > 0;
        this.T = z3;
        v0Var3 = z3 ? v0Var3 : v0Var;
        this.U = v0Var3;
        MutableLiveData mutableLiveData12 = new MutableLiveData(bool2);
        this.V = mutableLiveData12;
        this.W = mutableLiveData12;
        MediatorLiveData mediatorLiveData = new MediatorLiveData();
        this.X = mediatorLiveData;
        this.Z = -1;
        this.f7314c0 = true;
        this.f0 = StateFlowKt.MutableStateFlow(bool);
        this.f7318g0 = FlowKt.callbackFlow(new s0(this, null));
        MutableLiveData mutableLiveData13 = new MutableLiveData(bool);
        this.f7322i0 = mutableLiveData13;
        this.f7324j0 = mutableLiveData13;
        boolean zIsTabletModel = ModelFeature.Companion.isTabletModel();
        this.f7326k0 = zIsTabletModel ? 1 : 0;
        MutableLiveData mutableLiveData14 = new MutableLiveData(Integer.valueOf(zIsTabletModel ? 1 : 0));
        this.f7328l0 = mutableLiveData14;
        this.f7330m0 = mutableLiveData14;
        MutableLiveData mutableLiveData15 = new MutableLiveData(bool);
        this.f7332n0 = mutableLiveData15;
        this.f7334o0 = mutableLiveData15;
        MutableLiveData mutableLiveData16 = new MutableLiveData(bool);
        this.f7336p0 = mutableLiveData16;
        this.f7338q0 = mutableLiveData16;
        MutableLiveData mutableLiveData17 = new MutableLiveData(bool);
        this.f7340r0 = mutableLiveData17;
        this.f7342s0 = mutableLiveData17;
        MutableLiveData mutableLiveData18 = new MutableLiveData(fValueOf2);
        this.f7344t0 = mutableLiveData18;
        this.f7346u0 = mutableLiveData18;
        this.f7348v0 = -1;
        Object systemService = context.getSystemService("sensor");
        k.k(systemService, "null cannot be cast to non-null type android.hardware.SensorManager");
        SensorManager sensorManager = (SensorManager) systemService;
        this.f7349w0 = sensorManager;
        this.f7351x0 = sensorManager.getDefaultSensor(27);
        this.f7355z0 = new p0(this);
        FlowKt.launchIn(FlowKt.onEach(bVar, new t(this, null)), ViewModelKt.getViewModelScope(this));
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new u(this, null), 3, null);
        FlowKt.launchIn(FlowKt.onEach(preferenceDataSource.getHomeUp().getEnabled(), new v(this, null)), ViewModelKt.getViewModelScope(this));
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(B0), new w(this, null)), ViewModelKt.getViewModelScope(this));
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(C0), new x(this, null)), ViewModelKt.getViewModelScope(this));
        w();
        GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_HINT()), new y(this, null)), ViewModelKt.getViewModelScope(this));
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()), new z(this, null)), ViewModelKt.getViewModelScope(this));
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_TYPE()), new a0(this, null)), ViewModelKt.getViewModelScope(this));
        FlowKt.launchIn(FlowKt.onEach(gVar, new b0(this, null)), ViewModelKt.getViewModelScope(this));
        k();
        Integer num = (Integer) globalSettingsDataSource.get(globalSettingKeys.getREDUCE_TRANSPARENCY_ENABLED()).getValue();
        if (num != null && num.intValue() == 1) {
            z2 = true;
        }
        mutableLiveData17.setValue(Boolean.valueOf(z2));
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(globalSettingKeys.getREDUCE_TRANSPARENCY_ENABLED()), new p(this, null)), ViewModelKt.getViewModelScope(this));
        mediatorLiveData.addSource(mutableLiveData17, new com.honeyspace.ui.common.d(24, new q1(6, this)));
        v0Var3.e(new q(this));
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(D0), new r(this, null)), ViewModelKt.getViewModelScope(this));
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(E0), new s(this, null)), ViewModelKt.getViewModelScope(this));
    }

    public static final void a(TaskListViewModel taskListViewModel, List list) {
        String string;
        taskListViewModel.getClass();
        Integer num = (Integer) taskListViewModel.f7329m.get(GlobalSettingKeys.INSTANCE.getWALLPAPER_THEME_STATE()).getValue();
        int i6 = 1;
        int i10 = 0;
        boolean z2 = num != null && num.intValue() == 1;
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator it = list.iterator();
        while (it.hasNext()) {
            GroupTask groupTask = (GroupTask) it.next();
            LogTagBuildersKt.info(taskListViewModel, String.valueOf(groupTask));
            ArrayList arrayList2 = new ArrayList();
            arrayList2.addAll(groupTask.getTasks());
            SplitBounds splitBounds = groupTask.getSplitBounds();
            MutableLiveData mutableLiveData = new MutableLiveData(Boolean.valueOf(taskListViewModel.U.a(arrayList2)));
            boolean z3 = taskListViewModel.T;
            int i11 = (z2 || z3) ? i6 : i10;
            int color = ((Task) arrayList2.get(i10)).colorPrimary;
            Context context = taskListViewModel.f7321i;
            if (i11 != 0) {
                color = context.getResources().getColor(R.color.task_lock_button_icon_color, null);
            } else if (Utilities.computeContrastBetweenColors(color, -1) <= 2.0f) {
                color = TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR;
            }
            MutableLiveData mutableLiveData2 = new MutableLiveData(Integer.valueOf(color));
            Resources resources = context.getResources();
            k.l(resources, "context.resources");
            if (z3) {
                string = resources.getString(R.string.recents_accessibility_task_option_drz_task_lock);
                k.l(string, "{\n            res.getStr…_drz_task_lock)\n        }");
            } else {
                string = resources.getString(R.string.recents_accessibility_task_option_task_lock);
                k.l(string, "{\n            res.getStr…tion_task_lock)\n        }");
            }
            arrayList.add(new ee.b(arrayList2, splitBounds, new h0(mutableLiveData, mutableLiveData2, string), groupTask.isRunning(), groupTask.isCoverLauncherTask()));
            i6 = 1;
            i10 = 0;
        }
        taskListViewModel.f7341s.postValue(m.X0(arrayList));
        LogTagBuildersKt.info(taskListViewModel, "applyTaskListData: " + arrayList.size());
    }

    public static final void b(TaskListViewModel taskListViewModel, boolean z2) {
        Integer num;
        Integer num2;
        LogTagBuildersKt.info(taskListViewModel, "taskChangerEnabled: " + z2 + ", homeUp: " + taskListViewModel.f7320h0);
        SettingsKey settingsKey = C0;
        GlobalSettingsDataSource globalSettingsDataSource = taskListViewModel.f7329m;
        Object value = globalSettingsDataSource.get(settingsKey).getValue();
        k.k(value, "null cannot be cast to non-null type kotlin.Int");
        taskListViewModel.f7328l0.setValue(z2 ? Integer.valueOf(((Integer) value).intValue()) : Integer.valueOf(taskListViewModel.f7326k0));
        boolean z3 = false;
        taskListViewModel.f7332n0.setValue(Boolean.valueOf(z2 && (num2 = (Integer) globalSettingsDataSource.get(D0).getValue()) != null && num2.intValue() == 1));
        MutableLiveData mutableLiveData = taskListViewModel.f7336p0;
        if (z2 && (num = (Integer) globalSettingsDataSource.get(E0).getValue()) != null && num.intValue() == 1 && taskListViewModel.j()) {
            z3 = true;
        }
        mutableLiveData.setValue(Boolean.valueOf(z3));
    }

    public static void h(Context context) {
        Window window;
        k.m(context, "context");
        Activity activity = context instanceof Activity ? (Activity) context : null;
        if (activity == null || (window = activity.getWindow()) == null) {
            return;
        }
        WindowManager.LayoutParams attributes = window.getAttributes();
        attributes.semAddExtensionFlags(67108864);
        window.setAttributes(attributes);
    }

    public static void l(TaskListViewModel taskListViewModel, List list, int i6, int i10) {
        if ((i10 & 1) != 0) {
            list = null;
        }
        if ((i10 & 2) != 0) {
            i6 = -1;
        }
        taskListViewModel.f7314c0 = false;
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(taskListViewModel), null, null, new k0(list, taskListViewModel, i6, null), 3, null);
    }

    public static /* synthetic */ void r(TaskListViewModel taskListViewModel, int i6, int i10) {
        boolean z2 = (i10 & 1) != 0;
        if ((i10 & 2) != 0) {
            i6 = 0;
        }
        taskListViewModel.q(i6, z2);
    }

    public final void c(ee.b bVar, boolean z2) {
        if (bVar != null) {
            List list = bVar.f9705a;
            Task.TaskKey taskKey = ((Task) list.get(0)).key;
            k.l(taskKey, "tasks[0].key");
            Context context = this.f7321i;
            k.m(context, "context");
            ActivityInfo activityInfo = PackageManagerWrapper.getInstance().getActivityInfo(taskKey.getComponent(), taskKey.userId);
            String string = activityInfo == null ? null : activityInfo.loadLabel(context.getPackageManager()).toString();
            if (string == null) {
                string = "";
            }
            v0 v0Var = this.U;
            v0Var.g(string);
            v0Var.c(list, z2);
        }
    }

    public final ArrayList d(List list) {
        k.m(list, "tasks");
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : list) {
            ee.b bVar = (ee.b) obj;
            boolean z2 = false;
            if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() && bVar.f9705a.size() >= 3 && ((Task) bVar.f9705a.get(2)).key.f4893id != -1) {
                if (this.f7321i.getResources().getConfiguration().semDisplayDeviceType == 5) {
                    z2 = true;
                }
            }
            if (true ^ z2) {
                arrayList2.add(obj);
            }
        }
        Iterator it = arrayList2.iterator();
        while (it.hasNext()) {
            arrayList.add((ee.b) it.next());
        }
        u(arrayList, true);
        return arrayList;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final c0 e() {
        Integer num;
        boolean z2 = true;
        boolean z3 = this.f7321i.getResources().getConfiguration().orientation == 2;
        ModelFeature.Companion companion = ModelFeature.Companion;
        boolean z9 = (companion.isTabletModel() || (companion.isFoldModel() && i())) ? false : true;
        if (!z3 || !z9) {
            MutableLiveData mutableLiveData = this.f7330m0;
            Integer num2 = (Integer) mutableLiveData.getValue();
            if ((num2 == null || num2.intValue() != 3) && ((num = (Integer) mutableLiveData.getValue()) == null || num.intValue() != 4)) {
                z2 = false;
            }
        }
        MutableLiveData mutableLiveData2 = this.f7342s0;
        if (z2) {
            Boolean bool = (Boolean) mutableLiveData2.getValue();
            if (bool == null ? false : bool.booleanValue()) {
                return c0.f23818g;
            }
        }
        if (z2) {
            return c0.f23816e;
        }
        Boolean bool2 = (Boolean) mutableLiveData2.getValue();
        return bool2 != null ? bool2.booleanValue() : false ? c0.f23817f : c0.f23815d;
    }

    public final MutableLiveData f() {
        MutableLiveData mutableLiveData = this.f7341s;
        k.k(mutableLiveData, "null cannot be cast to non-null type androidx.lifecycle.LiveData<kotlin.collections.List<com.honeyspace.ui.honeypots.tasklist.domain.model.TaskData>>");
        return mutableLiveData;
    }

    public final void g() {
        this.f7327l.gotoScreen(HomeScreen.Normal.INSTANCE);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7339r;
    }

    public final boolean i() {
        return this.f7321i.getResources().getConfiguration().semDisplayDeviceType == 0;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final boolean j() {
        Integer num;
        MutableLiveData mutableLiveData = this.f7330m0;
        Integer num2 = (Integer) mutableLiveData.getValue();
        return (num2 == null || num2.intValue() != 3) && ((num = (Integer) mutableLiveData.getValue()) == null || num.intValue() != 4);
    }

    public final void k() {
        LogTagBuildersKt.info(this, "keepPrevOrientation");
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), this.f7331n, null, new t0(this, null), 2, null);
        Activity activity = this.f7335p.getCurrentActivity().get();
        if (activity != null) {
            activity.setRequestedOrientation(14);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void m() {
        T value = this.W.getValue();
        k.k(value, "null cannot be cast to non-null type kotlin.Boolean");
        boolean zBooleanValue = ((Boolean) value).booleanValue();
        LogTagBuildersKt.info(this, "openRecents : " + zBooleanValue);
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new l0(this, zBooleanValue, null), 3, null);
    }

    public final void n(List list, boolean z2) {
        k.m(list, "tasks");
        List list2 = (List) this.f7341s.getValue();
        if (list2 != null) {
            list2.removeIf(new com.honeyspace.ui.common.widget.d(29, new a(list, 3)));
            u(list2, false);
        }
        if (z2 && !this.U.a(list)) {
            BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), this.f7331n, null, new o0(list, this, null), 2, null);
        }
        Iterator it = list.iterator();
        while (it.hasNext()) {
            if (this.Z == ((Task) it.next()).key.f4893id) {
                x(-1);
            }
        }
    }

    public final void o() {
        LogTagBuildersKt.info(this, "resetOrientation");
        Activity activity = this.f7335p.getCurrentActivity().get();
        if (activity == null || activity.getRequestedOrientation() == 2) {
            return;
        }
        Object value = this.f7329m.get(A0).getValue();
        k.k(value, "null cannot be cast to non-null type kotlin.Int");
        boolean z2 = ((Integer) value).intValue() == 1;
        LogTagBuildersKt.info(this, "autoRotation = " + z2);
        if (z2) {
            activity.setRequestedOrientation(2);
        }
    }

    public final void p(boolean z2) {
        MutableLiveData mutableLiveData = this.f7347v;
        if (k.d(mutableLiveData.getValue(), Boolean.valueOf(z2))) {
            return;
        }
        LogTagBuildersKt.info(this, "setGestureActive, active = " + z2);
        mutableLiveData.setValue(Boolean.valueOf(z2));
    }

    public final void q(int i6, boolean z2) {
        Window window;
        LogTagBuildersKt.info(this, "startHome : " + z2);
        x(-1);
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new q0(this, i6, z2, null), 3, null);
        Activity activity = this.f7335p.getCurrentActivity().get();
        if (activity == null || (window = activity.getWindow()) == null) {
            return;
        }
        WindowManager.LayoutParams attributes = window.getAttributes();
        attributes.semClearExtensionFlags(67108864);
        window.setAttributes(attributes);
    }

    public final void s(int i6, boolean z2, String str) {
        this.f7323j.startScreenPinning(i6, z2, str);
    }

    public final void t() {
        f fVar;
        GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
        SettingsKey<Integer> navigation_bar_gesture_hint = globalSettingKeys.getNAVIGATION_BAR_GESTURE_HINT();
        GlobalSettingsDataSource globalSettingsDataSource = this.f7329m;
        Object value = globalSettingsDataSource.get(navigation_bar_gesture_hint).getValue();
        k.k(value, "null cannot be cast to non-null type kotlin.Int");
        boolean z2 = false;
        boolean z3 = ((Integer) value).intValue() == 1;
        Object value2 = globalSettingsDataSource.get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()).getValue();
        k.k(value2, "null cannot be cast to non-null type kotlin.Int");
        boolean z9 = ((Integer) value2).intValue() == 1;
        Object value3 = globalSettingsDataSource.get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_TYPE()).getValue();
        k.k(value3, "null cannot be cast to non-null type kotlin.Int");
        boolean z10 = z9 && z3 && (((Integer) value3).intValue() == NavigationMode.SIDE_BOTTOM_GESTURE.ordinal());
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isTabletModel()) {
            MutableStateFlow state = HoneySharedDataKt.getState(this.f7325k, "IsNewDex");
            if (state != null && ((Boolean) state.getValue()).booleanValue()) {
                z2 = true;
            }
            fVar = z2 ? new f(Integer.valueOf(R.integer.clear_all_top_margin_tablet_new_dex), Integer.valueOf(R.integer.clear_all_top_margin_no_suggested_apps_tablet_new_dex)) : new f(Integer.valueOf(R.integer.clear_all_top_margin_tablet), Integer.valueOf(R.integer.clear_all_top_margin_no_suggested_apps_tablet));
        } else if (!companion.isFoldModel()) {
            fVar = z10 ? new f(Integer.valueOf(R.integer.clear_all_top_margin_with_gesture_hint), Integer.valueOf(R.integer.clear_all_top_margin_no_suggested_apps)) : new f(Integer.valueOf(R.integer.clear_all_top_margin), Integer.valueOf(R.integer.clear_all_top_margin_no_suggested_apps));
        } else if (i()) {
            fVar = new f(Integer.valueOf(R.integer.clear_all_top_margin_fold_main), Integer.valueOf(R.integer.clear_all_top_margin_no_suggested_apps_fold_main));
        } else {
            fVar = z10 ? new f(Integer.valueOf(R.integer.clear_all_top_margin_with_gesture_hint_fold_front), Integer.valueOf(R.integer.clear_all_top_margin_no_suggested_apps_with_gesture_hint_fold_front)) : new f(Integer.valueOf(R.integer.clear_all_top_margin_fold_front), Integer.valueOf(R.integer.clear_all_top_margin_no_suggested_apps_fold_front));
        }
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new u0(this, fVar, null), 3, null);
    }

    public final void u(List list, boolean z2) {
        ArrayList arrayList = this.F;
        arrayList.clear();
        arrayList.addAll(list);
        if ((!arrayList.isEmpty()) || z2) {
            y();
        }
    }

    public final void v(float f10) {
        if (k.d(this.f7347v.getValue(), Boolean.TRUE)) {
            if (!(f10 == 0.0f)) {
                LogTagBuildersKt.warn(this, "updatePropertyOnTask return, progress = " + f10);
                return;
            }
        }
        this.f7354z.setValue(Float.valueOf(f10));
        this.f7350x.setValue(Float.valueOf(f10));
        float f11 = 1.0f - f10;
        this.B.setValue(Float.valueOf(f11));
        this.D.setValue(Float.valueOf(f11));
    }

    public final void w() {
        f fVar;
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isTabletModel()) {
            fVar = new f(Integer.valueOf(R.dimen.clear_all_button_min_width_tablet), Integer.valueOf(R.dimen.clear_all_button_max_width_tablet));
        } else if (companion.isFoldModel()) {
            fVar = i() ? new f(Integer.valueOf(R.dimen.clear_all_button_min_width_fold_main), Integer.valueOf(R.dimen.clear_all_button_max_width_fold_main)) : new f(Integer.valueOf(R.dimen.clear_all_button_min_width_fold_front), Integer.valueOf(R.dimen.clear_all_button_max_width_fold_front));
        } else {
            fVar = new f(Integer.valueOf(R.dimen.clear_all_button_min_width), Integer.valueOf(R.dimen.clear_all_button_max_width));
        }
        this.I.setValue(fVar);
        t();
    }

    public final void x(int i6) {
        LogTagBuildersKt.info(this, "updateRunningTaskId: " + i6);
        this.Z = i6;
    }

    public final void y() {
        MutableLiveData mutableLiveData = this.G;
        ArrayList arrayList = this.F;
        Iterator it = arrayList.iterator();
        int i6 = 0;
        while (it.hasNext()) {
            if (this.U.a(((ee.b) it.next()).f9705a)) {
                i6++;
            }
        }
        int size = arrayList.size();
        Object value = this.Q.getValue();
        StringBuilder sbS = e.s("isClearAll: ", size, ", ", i6, ", ");
        sbS.append(value);
        LogTagBuildersKt.info(this, sbS.toString());
        mutableLiveData.setValue(Boolean.valueOf(arrayList.size() - i6 > 0));
        this.L.setValue(Boolean.valueOf(arrayList.size() == 0));
        this.X.setValue(e());
    }
}
