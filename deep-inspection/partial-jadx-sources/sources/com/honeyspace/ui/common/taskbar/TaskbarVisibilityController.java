package com.honeyspace.ui.common.taskbar;

import android.content.ComponentName;
import android.content.res.Configuration;
import android.os.Bundle;
import com.android.systemui.shared.system.TaskStackChangeListener;
import com.android.systemui.shared.system.TaskStackChangeListeners;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.AppPickerUtils;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.samsung.android.gtscell.data.FieldName;
import java.util.concurrent.CancellationException;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.ExecutorCoroutineDispatcher;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;
import uh.a;
import um.e;
import um.f;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class TaskbarVisibilityController implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final String EDGE_SETTING_PACKAGE = "com.samsung.app.honeyspace.edge";
    private static final String LAUNCHER_PACKAGE = "com.sec.android.app.launcher";
    private static final String LAUNCHER_PROXY_ACTIVITY = "com.sec.android.app.launcher.proxy.ProxyActivityStarter";
    private static final String LAUNCHER_SETTING_PACKAGE = "com.android.homescreen.settings";
    private static final String LAUNCHER_TEST_ACTIVITY = "com.sec.android.app.launcher.test.TestActivity";
    private static final long TASK_CHANGE_HIDE_DELAY = 100;
    private static final long TASK_CHANGE_SHOW_DELAY = 250;
    private final CombinedDexInfo combinedDexInfo;
    private Configuration configuration;
    private final DeviceStatusSource deviceStatusSource;
    private final GlobalSettingsDataSource globalSettingsDataSource;
    private final HoneySharedData honeySharedData;
    private final CoroutineScope honeySpaceScope;
    private final ExecutorCoroutineDispatcher honeySpaceSingleDispatcher;
    private boolean isGestureTransition;
    private boolean isMinusOnePage;
    private boolean needToHideFlag;
    private final String tag;
    private TaskStackChangeListener taskStackListener;
    private Job visibilityChangeJob;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskbar.TaskbarVisibilityController$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskbar.TaskbarVisibilityController$1", f = "TaskbarVisibilityController.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements f {
        /* synthetic */ boolean Z$0;
        /* synthetic */ boolean Z$1;
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(3, continuation);
        }

        @Override // um.f
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
            return invoke(((Boolean) obj).booleanValue(), ((Boolean) obj2).booleanValue(), (Continuation<? super n>) obj3);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            boolean z2 = this.Z$0;
            boolean z3 = this.Z$1;
            LogTagBuildersKt.info(TaskbarVisibilityController.this, "launcher showing: " + z3 + " recent showing: " + z2);
            TaskbarVisibilityController.this.initMinusOnePage();
            n nVar = n.f17980a;
            if (!z2 && TaskbarVisibilityController.this.isGestureTransition) {
                return nVar;
            }
            if ((z2 || z3) == (TaskbarVisibilityController.this.getTaskState().getValue().intValue() == 1) || TaskbarVisibilityController.this.isDock()) {
                TaskbarVisibilityController taskbarVisibilityController = TaskbarVisibilityController.this;
                TaskbarVisibilityController.updateVisibility$default(taskbarVisibilityController, false, taskbarVisibilityController.getTaskState().getValue().intValue() == 1 ? 100L : 250L, 1, null);
            }
            return nVar;
        }

        public final Object invoke(boolean z2, boolean z3, Continuation<? super n> continuation) {
            AnonymousClass1 anonymousClass1 = TaskbarVisibilityController.this.new AnonymousClass1(continuation);
            anonymousClass1.Z$0 = z2;
            anonymousClass1.Z$1 = z3;
            return anonymousClass1.invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskbar.TaskbarVisibilityController$2, reason: invalid class name */
    public static final class AnonymousClass2 extends k implements e {
        public AnonymousClass2() {
            super(2);
        }

        @Override // um.e
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            invoke(((Boolean) obj).booleanValue(), ((Boolean) obj2).booleanValue());
            return n.f17980a;
        }

        public final void invoke(boolean z2, boolean z3) {
            Integer num = (Integer) TaskbarVisibilityController.this.globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()).getValue();
            boolean z9 = num != null && num.intValue() == 1;
            LogTagBuildersKt.info(TaskbarVisibilityController.this, "gesture transition isGesture:" + z9 + " running:" + z2 + " home:" + z3);
            if (z9) {
                TaskbarVisibilityController.this.isGestureTransition = z2;
                TaskbarVisibilityController.this.initMinusOnePage();
                if (z3) {
                    TaskbarVisibilityController.updateVisibility$default(TaskbarVisibilityController.this, false, 0L, 3, null);
                    return;
                }
                if (!z2) {
                    TaskbarVisibilityController.updateVisibility$default(TaskbarVisibilityController.this, false, 100L, 1, null);
                    return;
                }
                Job job = TaskbarVisibilityController.this.visibilityChangeJob;
                if (job != null) {
                    Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                }
            }
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskbar.TaskbarVisibilityController$updateVisibility$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskbar.TaskbarVisibilityController$updateVisibility$1", f = "TaskbarVisibilityController.kt", i = {0, 0}, l = {181}, m = "invokeSuspend", n = {"oldState", "appPicker"}, s = {"I$0", "Z$0"})
    public static final class C03201 extends SuspendLambda implements e {
        final /* synthetic */ long $delay;
        final /* synthetic */ boolean $isLauncherPackage;
        int I$0;
        boolean Z$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C03201(long j10, boolean z2, Continuation<? super C03201> continuation) {
            super(2, continuation);
            this.$delay = j10;
            this.$isLauncherPackage = z2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskbarVisibilityController.this.new C03201(this.$delay, this.$isLauncherPackage, continuation);
        }

        /* JADX WARN: Code duplicated, block: B:32:0x00b2  */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            int iIntValue;
            boolean zIsAppsPickerOpened;
            boolean z2;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                iIntValue = TaskbarVisibilityController.this.getTaskState().getValue().intValue();
                zIsAppsPickerOpened = AppPickerUtils.INSTANCE.isAppsPickerOpened();
                if (TaskbarVisibilityController.this.getNeedToHide()) {
                    TaskbarVisibilityController.this.getTaskState().setValue(Boxing.boxInt(0));
                } else {
                    long j10 = this.$delay;
                    this.I$0 = iIntValue;
                    this.Z$0 = zIsAppsPickerOpened;
                    this.label = 1;
                    if (DelayKt.delay(j10, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    z2 = zIsAppsPickerOpened;
                }
                TaskbarVisibilityController taskbarVisibilityController = TaskbarVisibilityController.this;
                LogTagBuildersKt.info(taskbarVisibilityController, "updateVisibility(" + this.$delay + ") isDock:" + taskbarVisibilityController.isDock() + " needToHide:" + TaskbarVisibilityController.this.getNeedToHide() + " hideFlag:" + TaskbarVisibilityController.this.needToHideFlag + " launcher:" + TaskbarVisibilityController.this.isResume() + " recent:" + TaskbarVisibilityController.this.isRecent() + " minus:" + TaskbarVisibilityController.this.isMinusOnePage + " homePackage:" + this.$isLauncherPackage + " AppPicker:" + zIsAppsPickerOpened + " :: state " + iIntValue + " -> " + TaskbarVisibilityController.this.getTaskState().getValue());
                return n.f17980a;
            }
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            z2 = this.Z$0;
            iIntValue = this.I$0;
            a.l0(obj);
            if (TaskbarVisibilityController.this.isDock()) {
                TaskbarVisibilityController.this.getTaskState().setValue(Boxing.boxInt(1));
            } else {
                Boolean boolIsResume = TaskbarVisibilityController.this.isResume();
                gi.k.j(boolIsResume);
                if ((boolIsResume.booleanValue() || this.$isLauncherPackage) && !TaskbarVisibilityController.this.isMinusOnePage) {
                    TaskbarVisibilityController.this.getTaskState().setValue(Boxing.boxInt(0));
                } else {
                    Boolean boolIsRecent = TaskbarVisibilityController.this.isRecent();
                    gi.k.j(boolIsRecent);
                    if (boolIsRecent.booleanValue() || z2) {
                        TaskbarVisibilityController.this.getTaskState().setValue(Boxing.boxInt(0));
                    } else {
                        TaskbarVisibilityController.this.getTaskState().setValue(Boxing.boxInt(1));
                    }
                }
            }
            zIsAppsPickerOpened = z2;
            TaskbarVisibilityController taskbarVisibilityController2 = TaskbarVisibilityController.this;
            LogTagBuildersKt.info(taskbarVisibilityController2, "updateVisibility(" + this.$delay + ") isDock:" + taskbarVisibilityController2.isDock() + " needToHide:" + TaskbarVisibilityController.this.getNeedToHide() + " hideFlag:" + TaskbarVisibilityController.this.needToHideFlag + " launcher:" + TaskbarVisibilityController.this.isResume() + " recent:" + TaskbarVisibilityController.this.isRecent() + " minus:" + TaskbarVisibilityController.this.isMinusOnePage + " homePackage:" + this.$isLauncherPackage + " AppPicker:" + zIsAppsPickerOpened + " :: state " + iIntValue + " -> " + TaskbarVisibilityController.this.getTaskState().getValue());
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C03201) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public TaskbarVisibilityController(CoroutineScope coroutineScope, ExecutorCoroutineDispatcher executorCoroutineDispatcher, GlobalSettingsDataSource globalSettingsDataSource, DeviceStatusSource deviceStatusSource, HoneySystemController honeySystemController, HoneySharedData honeySharedData, CombinedDexInfo combinedDexInfo) {
        gi.k.m(coroutineScope, "honeySpaceScope");
        gi.k.m(executorCoroutineDispatcher, "honeySpaceSingleDispatcher");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        gi.k.m(deviceStatusSource, "deviceStatusSource");
        gi.k.m(honeySystemController, "honeySystemController");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(combinedDexInfo, "combinedDexInfo");
        this.honeySpaceScope = coroutineScope;
        this.honeySpaceSingleDispatcher = executorCoroutineDispatcher;
        this.globalSettingsDataSource = globalSettingsDataSource;
        this.deviceStatusSource = deviceStatusSource;
        this.honeySharedData = honeySharedData;
        this.combinedDexInfo = combinedDexInfo;
        this.tag = "TaskbarVisibilityController";
        if (!Rune.Companion.getHOME_SUPPORT_TASKBAR()) {
            getTaskState().setValue(0);
            return;
        }
        MutableStateFlow<Boolean> recentShowing = getRecentShowing();
        if (recentShowing != null) {
            MutableStateFlow<Boolean> launcherShowing = getLauncherShowing();
            gi.k.j(launcherShowing);
            Flow flowFlowCombine = FlowKt.flowCombine(recentShowing, launcherShowing, new AnonymousClass1(null));
            if (flowFlowCombine != null) {
                FlowKt.launchIn(flowFlowCombine, coroutineScope);
            }
        }
        honeySystemController.setGestureTransitionCallback(new AnonymousClass2());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final MutableStateFlow<Boolean> getLauncherShowing() {
        return HoneySharedDataKt.getState(this.honeySharedData, "LauncherShowing");
    }

    private final MutableStateFlow<Boolean> getRecentShowing() {
        return HoneySharedDataKt.getState(this.honeySharedData, "RecentShowing");
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [com.honeyspace.ui.common.taskbar.TaskbarVisibilityController$getTaskStackListener$1] */
    private final C03191 getTaskStackListener() {
        return new TaskStackChangeListener() { // from class: com.honeyspace.ui.common.taskbar.TaskbarVisibilityController.getTaskStackListener.1
            @Override // com.android.systemui.shared.system.TaskStackChangeListener
            public void onOccludeChangeNotice(ComponentName componentName, boolean z2) {
                Job job;
                super.onOccludeChangeNotice(componentName, z2);
                if (DeviceStatusSource.DefaultImpls.isCoverState$default(TaskbarVisibilityController.this.deviceStatusSource, false, 1, null)) {
                    return;
                }
                TaskbarVisibilityController taskbarVisibilityController = TaskbarVisibilityController.this;
                LogTagBuildersKt.info(taskbarVisibilityController, "onOccludeChangeNotice occlude:" + z2 + " cn:" + componentName + " isResume:" + taskbarVisibilityController.isResume());
                if (TaskbarVisibilityController.this.isGestureTransition || TaskbarVisibilityController.this.isDock()) {
                    return;
                }
                if (z2) {
                    TaskbarVisibilityController taskbarVisibilityController2 = TaskbarVisibilityController.this;
                    MutableStateFlow launcherShowing = taskbarVisibilityController2.getLauncherShowing();
                    TaskbarVisibilityController.updateVisibility$default(taskbarVisibilityController2, (launcherShowing != null && !((Boolean) launcherShowing.getValue()).booleanValue()) && TaskbarVisibilityController.this.isLauncherPackage(componentName), 0L, 2, null);
                } else {
                    if (componentName == null || (job = TaskbarVisibilityController.this.visibilityChangeJob) == null) {
                        return;
                    }
                    Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                }
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void initMinusOnePage() {
        Bundle bundle;
        MutableStateFlow state = HoneySharedDataKt.getState(this.honeySharedData, SharedDataConstants.WORKSPACE_SHARED_STATE);
        boolean z2 = false;
        if (state != null && (bundle = (Bundle) state.getValue()) != null && bundle.getBoolean(SharedDataConstants.WORKSPACE_IS_DISCOVER_PAGE_TOTALLY_SHOWN)) {
            z2 = true;
        }
        this.isMinusOnePage = z2;
        LogTagBuildersKt.info(this, "initMinusOnePage: isMinusOnePage = " + z2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isDock() {
        return this.combinedDexInfo.isDockedTaskbar().getValue().booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isLauncherPackage(ComponentName componentName) {
        if (!gi.k.d(componentName != null ? componentName.getPackageName() : null, "com.sec.android.app.launcher") || gi.k.d(componentName.getClassName(), LAUNCHER_TEST_ACTIVITY) || gi.k.d(componentName.getClassName(), LAUNCHER_PROXY_ACTIVITY)) {
            return false;
        }
        String className = componentName.getClassName();
        gi.k.l(className, "cn.className");
        if (dn.n.h0(className, LAUNCHER_SETTING_PACKAGE, false)) {
            return false;
        }
        String className2 = componentName.getClassName();
        gi.k.l(className2, "cn.className");
        return !dn.n.h0(className2, EDGE_SETTING_PACKAGE, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Boolean isRecent() {
        MutableStateFlow<Boolean> recentShowing = getRecentShowing();
        if (recentShowing != null) {
            return recentShowing.getValue();
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Boolean isResume() {
        MutableStateFlow<Boolean> launcherShowing = getLauncherShowing();
        if (launcherShowing != null) {
            return launcherShowing.getValue();
        }
        return null;
    }

    public static /* synthetic */ void updateVisibility$default(TaskbarVisibilityController taskbarVisibilityController, boolean z2, long j10, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            z2 = false;
        }
        if ((i6 & 2) != 0) {
            j10 = 0;
        }
        taskbarVisibilityController.updateVisibility(z2, j10);
    }

    public final void configurationChanged(Configuration configuration) {
        gi.k.m(configuration, FieldName.CONFIG);
        if (gi.k.d(configuration, this.configuration)) {
            return;
        }
        Configuration configuration2 = this.configuration;
        this.configuration = configuration;
        if (gi.k.d(Integer.valueOf(configuration.semDisplayDeviceType), configuration2 != null ? Integer.valueOf(configuration2.semDisplayDeviceType) : null)) {
            return;
        }
        LogTagBuildersKt.info(this, "configurationChanged configuration:" + this.configuration);
        updateVisibility$default(this, false, 0L, 3, null);
    }

    public final void destroy() {
        TaskStackChangeListeners.getInstance().unregisterTaskStackListener(this.taskStackListener);
        this.taskStackListener = null;
    }

    public final Configuration getConfiguration() {
        return this.configuration;
    }

    public final boolean getNeedToHide() {
        if (this.needToHideFlag) {
            return true;
        }
        Configuration configuration = this.configuration;
        return configuration != null && configuration.semDisplayDeviceType == 5;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final MutableStateFlow<Integer> getTaskState() {
        MutableStateFlow<Integer> state = HoneySharedDataKt.getState(this.honeySharedData, "TaskbarState");
        gi.k.j(state);
        return state;
    }

    public final void init() {
        if (!Rune.Companion.getHOME_SUPPORT_TASKBAR()) {
            getTaskState().setValue(0);
        } else if (this.taskStackListener == null) {
            this.taskStackListener = getTaskStackListener();
            TaskStackChangeListeners.getInstance().registerTaskStackListener(this.taskStackListener);
        }
    }

    public final void setConfiguration(Configuration configuration) {
        this.configuration = configuration;
    }

    public final void updateMinusOnePageVisibility(boolean z2) {
        if (this.isMinusOnePage == z2) {
            return;
        }
        LogTagBuildersKt.info(this, "updateMinusOnePageVisibility isMinusOnePage:" + z2);
        this.isMinusOnePage = z2;
        updateVisibility$default(this, false, 0L, 3, null);
    }

    public final void updateTaskbarEvent(long j10) {
        boolean z2 = (297669 & j10) != 0;
        if (this.needToHideFlag != z2) {
            LogTagBuildersKt.info(this, "updateTaskbarEvent needToHide:" + z2 + " stateFlags:" + j10);
            this.needToHideFlag = z2;
            updateVisibility$default(this, false, 0L, 3, null);
        }
    }

    public final void updateVisibility(boolean z2, long j10) {
        Job job = this.visibilityChangeJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.visibilityChangeJob = BuildersKt__Builders_commonKt.launch$default(this.honeySpaceScope, this.honeySpaceSingleDispatcher, null, new C03201(j10, z2, null), 2, null);
    }
}
