package com.honeyspace.ui.honeypots.history.viewmodel;

import android.app.ActivityOptions;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Message;
import android.os.PowerManager;
import android.view.Display;
import android.view.View;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.android.systemui.shared.system.TaskStackChangeListeners;
import com.android.wm.shell.splitscreen.h;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.taskbar.TaskbarController;
import com.honeyspace.common.utils.TaskStateChecker;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.RecentTaskDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.model.PackageEventOperator;
import com.honeyspace.ui.common.tips.TaskbarRecentTips;
import com.honeyspace.ui.common.util.GroupTask;
import com.honeyspace.ui.common.util.SplitBounds;
import com.honeyspace.ui.common.util.TaskbarUtil;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.ArrayList;
import java.util.concurrent.CancellationException;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mb.a;
import pb.b;
import pb.c;
import pb.d;
import pb.e;
import pb.f;
import pb.j;
import pb.l;

/* JADX INFO: loaded from: classes2.dex */
public final class HistoryViewModel extends ViewModel implements LogTag {
    public boolean A;
    public Job B;
    public boolean C;
    public int D;
    public boolean E;
    public final MutableStateFlow F;
    public final StateFlow G;
    public final PowerManager H;
    public final l I;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f6849e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineDispatcher f6850h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CoroutineDispatcher f6851i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneySharedData f6852j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final a f6853k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final GlobalSettingsDataSource f6854l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final HoneyActionController f6855m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final PackageEventOperator f6856n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final PreferenceDataSource f6857o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final TaskbarController f6858p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final String f6859q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final MutableLiveData f6860r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final MutableLiveData f6861s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final MutableLiveData f6862t;

    @Inject
    public TaskbarRecentTips taskbarRecentTips;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final MutableLiveData f6863u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final ArrayList f6864v;
    public final MutableStateFlow w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f6865x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final MutableLiveData f6866y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final SharedPreferences f6867z;

    @Inject
    public HistoryViewModel(@ApplicationContext Context context, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, HoneySharedData honeySharedData, a aVar, GlobalSettingsDataSource globalSettingsDataSource, HoneyActionController honeyActionController, PackageEventOperator<lb.a> packageEventOperator, PreferenceDataSource preferenceDataSource, TaskbarController taskbarController, RecentTaskDataSource recentTaskDataSource) {
        k.m(context, "context");
        k.m(coroutineDispatcher, "ioDispatcher");
        k.m(coroutineDispatcher2, "mainDispatcher");
        k.m(honeySharedData, "honeySharedData");
        k.m(aVar, "historyRepository");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        k.m(honeyActionController, "honeyActionController");
        k.m(packageEventOperator, "packageEventOperator");
        k.m(preferenceDataSource, "preferenceDataSource");
        k.m(taskbarController, "taskbarController");
        k.m(recentTaskDataSource, "recentTaskDataSource");
        this.f6849e = context;
        this.f6850h = coroutineDispatcher;
        this.f6851i = coroutineDispatcher2;
        this.f6852j = honeySharedData;
        this.f6853k = aVar;
        this.f6854l = globalSettingsDataSource;
        this.f6855m = honeyActionController;
        this.f6856n = packageEventOperator;
        this.f6857o = preferenceDataSource;
        this.f6858p = taskbarController;
        this.f6859q = "HistoryViewModel";
        MutableLiveData mutableLiveData = new MutableLiveData();
        this.f6860r = mutableLiveData;
        this.f6861s = mutableLiveData;
        MutableLiveData mutableLiveData2 = new MutableLiveData(Boolean.FALSE);
        this.f6862t = mutableLiveData2;
        this.f6863u = mutableLiveData2;
        ArrayList arrayList = new ArrayList();
        this.f6864v = arrayList;
        this.w = StateFlowKt.MutableStateFlow(100);
        GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
        Object value = globalSettingsDataSource.get(globalSettingKeys.getTASK_BAR_MAX_RECENT_COUNT()).getValue();
        k.j(value);
        this.f6865x = ((Number) value).intValue();
        this.f6866y = new MutableLiveData(new IconStyle(0, false, 0, 0, 0, 0, 0.0f, false, 0.0f, 0.0f, 0.0f, 0, null, false, false, 32767, null));
        SharedPreferences sharedPreferences = context.getSharedPreferences("com.sec.android.app.launcher.prefs", 0);
        this.f6867z = sharedPreferences;
        this.A = true;
        this.C = sharedPreferences.getBoolean(TaskbarUtil.PREFS_IS_TASK_BAR_RECENT_TIPS_SHOWN, false);
        this.D = sharedPreferences.getInt(TaskbarUtil.PREFS_TASK_BAR_RECENT_CLICK_COUNT, 0);
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(globalSettingsDataSource.get(globalSettingKeys.getTASK_BAR_RECENT_ENABLED()).getValue());
        this.F = MutableStateFlow;
        this.G = FlowKt.asStateFlow(MutableStateFlow);
        Object systemService = context.getSystemService("power");
        k.k(systemService, "null cannot be cast to non-null type android.os.PowerManager");
        this.H = (PowerManager) systemService;
        this.I = new l(this);
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(globalSettingKeys.getTASK_BAR_RECENT_ENABLED()), new pb.a(this, null)), ViewModelKt.getViewModelScope(this));
        MutableStateFlow state = HoneySharedDataKt.getState(honeySharedData, "TaskbarState");
        k.j(state);
        FlowKt.launchIn(FlowKt.onEach(state, new b(this, null)), ViewModelKt.getViewModelScope(this));
        FlowKt.launchIn(FlowKt.onEach(globalSettingsDataSource.get(globalSettingKeys.getTASK_BAR_MAX_RECENT_COUNT()), new c(this, null)), ViewModelKt.getViewModelScope(this));
        FlowKt.launchIn(FlowKt.onEach(FlowKt.drop(globalSettingsDataSource.get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()), 1), new d(this, null)), ViewModelKt.getViewModelScope(this));
        FlowKt.launchIn(FlowKt.onEach(FlowKt.drop(preferenceDataSource.getAppsButton(), 1), new e(this, null)), ViewModelKt.getViewModelScope(this));
        FlowKt.launchIn(FlowKt.onEach(recentTaskDataSource.getCachedList(), new f(this, null)), ViewModelKt.getViewModelScope(this));
        PackageEventOperator.registerAppBadgeEvent$default(packageEventOperator, arrayList, ViewModelKt.getViewModelScope(this), "HistoryViewModel", 0, 8, null);
        packageEventOperator.registerAppTimerEvent(arrayList, ViewModelKt.getViewModelScope(this));
    }

    public static final boolean a(HistoryViewModel historyViewModel, lb.a aVar) {
        IconItem iconItem = aVar.f16822e;
        if (iconItem instanceof AppItem) {
            TaskStateChecker taskStateChecker = TaskStateChecker.INSTANCE;
            String packageName = ((AppItem) iconItem).getComponent().getComponentName().getPackageName();
            k.l(packageName, "item.item.component.componentName.packageName");
            if (!taskStateChecker.isShowingPackage(packageName, ((AppItem) aVar.f16822e).getComponent().getUserId())) {
                return false;
            }
        } else {
            if (!(iconItem instanceof PairAppsItem)) {
                return false;
            }
            PairAppsItem pairAppsItem = (PairAppsItem) iconItem;
            int i6 = 0;
            for (PairAppsItem.PairAppChildren pairAppChildren : pairAppsItem.getChildren()) {
                TaskStateChecker taskStateChecker2 = TaskStateChecker.INSTANCE;
                String packageName2 = pairAppChildren.getComponentKey().getComponentName().getPackageName();
                k.l(packageName2, "children.componentKey.componentName.packageName");
                if (taskStateChecker2.isShowingPackage(packageName2, pairAppChildren.getComponentKey().getUserId())) {
                    i6++;
                }
            }
            if (i6 != pairAppsItem.getChildren().size()) {
                return false;
            }
        }
        return true;
    }

    public static /* synthetic */ void e(HistoryViewModel historyViewModel, long j10, String str, int i6) {
        if ((i6 & 1) != 0) {
            j10 = 200;
        }
        if ((i6 & 2) != 0) {
            str = "Update";
        }
        historyViewModel.d(str, j10);
    }

    public final int b() {
        int i6;
        int size = (this.f6857o.getAppsButton().getValue().booleanValue() ? 1 : 0) + ((jb.d) this.f6853k).a().size();
        Object value = this.f6854l.get(GlobalSettingKeys.INSTANCE.getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()).getValue();
        k.j(value);
        if (((Number) value).intValue() == 1) {
            i6 = ModelFeature.Companion.isTabletModel() ? 18 : 12;
        } else {
            i6 = ModelFeature.Companion.isTabletModel() ? 16 : 10;
        }
        return Math.max(Math.min(this.f6865x, i6 - size), 2);
    }

    public final void c(View view, lb.a aVar) {
        Task task1;
        Task.TaskKey taskKey;
        Task task2;
        Task.TaskKey taskKey2;
        Task task3;
        Task.TaskKey taskKey3;
        Message messageCreateStartIntentMessage$default;
        k.m(view, "view");
        k.m(aVar, ParserConstants.TAG_ITEM);
        Intent intent = null;
        try {
            IconItem iconItemA = aVar.a();
            if (iconItemA instanceof PairAppsItem) {
                um.f startPairActivity = this.f6855m.getStartPairActivity();
                if (aVar.b() == null) {
                    messageCreateStartIntentMessage$default = PairAppsItem.createStartIntentMessage$default((PairAppsItem) iconItemA, true, false, 2, null);
                } else {
                    GroupTask groupTaskB = aVar.b();
                    k.j(groupTaskB);
                    SplitBounds splitBounds = groupTaskB.getSplitBounds();
                    Message messageObtain = Message.obtain();
                    messageObtain.what = 6;
                    messageObtain.setData(h.a(splitBounds.getLeftTopTaskId(), splitBounds.getRightBottomTaskId(), splitBounds.getCellTaskId(), splitBounds.getAppsStackedVertically(), splitBounds.getCellPosition(), splitBounds.getAppsStackedVertically() ? splitBounds.getTopTaskPercent() : splitBounds.getLeftTaskPercent(), splitBounds.getAppsStackedVertically() ? splitBounds.getCellLeftTaskPercent() : splitBounds.getCellTopTaskPercent()).b());
                    messageCreateStartIntentMessage$default = messageObtain;
                }
                k.l(messageCreateStartIntentMessage$default, "if (item.taskInfo == nul…                        }");
                startPairActivity.invoke(messageCreateStartIntentMessage$default, iconItemA, view);
            } else {
                ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
                Display display = this.f6849e.getDisplay();
                activityOptionsMakeBasic.setLaunchDisplayId(display != null ? display.getDisplayId() : 0);
                activityOptionsMakeBasic.setPendingIntentBackgroundActivityStartMode(1);
                GroupTask groupTaskB2 = aVar.b();
                if (groupTaskB2 != null && (task3 = groupTaskB2.getTask1()) != null && (taskKey3 = task3.key) != null) {
                    LogTagBuildersKt.info(this, "startActivityFromRecents " + taskKey3 + ", result:" + ActivityManagerWrapper.getInstance().startActivityFromRecents(taskKey3.f4893id, activityOptionsMakeBasic));
                }
            }
            this.f6858p.taskbarPerformed();
        } catch (ActivityNotFoundException e3) {
            GroupTask groupTaskB3 = aVar.b();
            if (groupTaskB3 != null && (task2 = groupTaskB3.getTask1()) != null && (taskKey2 = task2.key) != null) {
                intent = taskKey2.baseIntent;
            }
            LogTagBuildersKt.errorInfo(this, "Unable to launch. intent = " + intent + " " + e3);
        } catch (SecurityException e10) {
            GroupTask groupTaskB4 = aVar.b();
            if (groupTaskB4 != null && (task1 = groupTaskB4.getTask1()) != null && (taskKey = task1.key) != null) {
                intent = taskKey.baseIntent;
            }
            LogTagBuildersKt.errorInfo(this, "Unable to launch. intent = " + intent + " " + e10);
        }
    }

    public final void d(String str, long j10) {
        k.m(str, "reason");
        Job job = this.B;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        HoneySharedData honeySharedData = this.f6852j;
        MutableStateFlow state = HoneySharedDataKt.getState(honeySharedData, "LauncherShowing");
        if (!(state != null && ((Boolean) state.getValue()).booleanValue())) {
            MutableStateFlow state2 = HoneySharedDataKt.getState(honeySharedData, "RecentShowing");
            if (!(state2 != null && ((Boolean) state2.getValue()).booleanValue()) && this.H.isInteractive()) {
                MutableStateFlow state3 = HoneySharedDataKt.getState(honeySharedData, "TaskbarState");
                k.j(state3);
                if (((Number) state3.getValue()).intValue() != 0) {
                    this.B = BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), this.f6850h, null, new j(this, j10, str, null), 2, null);
                    return;
                }
            }
        }
        LogTagBuildersKt.info(this, "task bar is not showing. skip load history items");
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f6859q;
    }

    @Override // androidx.lifecycle.ViewModel
    public final void onCleared() {
        super.onCleared();
        TaskStackChangeListeners.getInstance().unregisterTaskStackListener(this.I);
    }
}
