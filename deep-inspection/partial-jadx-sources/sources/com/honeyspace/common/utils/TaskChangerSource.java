package com.honeyspace.common.utils;

import android.content.Context;
import androidx.fragment.app.y;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.f;
import mm.n;
import um.e;
import um.i;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class TaskChangerSource implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final SettingsKey<Integer> KEY_GESTURE_HOME_VIBRATION;
    private static final SettingsKey<Integer> KEY_GESTURE_IN_FULL_SCREEN;
    private static final SettingsKey<Integer> KEY_GESTURE_OVERLAY_WINDOW_EXPANDED;
    private static final SettingsKey<Integer> KEY_GESTURE_SENSITIVITY;
    private static final SettingsKey<Integer> KEY_GESTURE_SENSITIVITY_SETTING;
    private static final SettingsKey<Integer> KEY_QUICK_SWITCH;
    private static final SettingsKey<Integer> KEY_TOGGLE_PLUGIN;
    private static final String SECURE_SETTINGS_GESTURE_HOME_VIBRATION = "task_changer_key_gesture_home_vibration";
    private static final String SECURE_SETTINGS_GESTURE_IN_FULL_SCREEN = "task_changer_key_gesture_in_full_screen";
    private static final String SECURE_SETTINGS_GESTURE_OVERLAY_WINDOW_EXPANDED = "task_changer_key_gesture_overlay_window_expanded";
    private static final String SECURE_SETTINGS_QUICK_SWITCH = "task_changer_key_quick_switch";
    private static final String SECURE_TOGGLE_PLUGIN = "key_toggle_plugin";
    private final MutableStateFlow<HomeUpDataSource.HomeUpFeature> _homeUpEnabled;
    private final MutableStateFlow<Integer> _taskChangerGestureSize;
    private final MutableStateFlow<Boolean> _taskChangerOverlayWindow;
    private final Context context;
    private final StateFlow<Integer> gestureHomeVibration;
    private final StateFlow<Integer> gestureInFullScreen;
    private final StateFlow<Integer> gestureSensitivity;
    private final StateFlow<Integer> gestureSensitivitySetting;
    private final StateFlow<HomeUpDataSource.HomeUpFeature> homeUpEnabled;
    private final StateFlow<Integer> overlayWindow;
    private final StateFlow<Integer> quickSwitch;
    private final CoroutineScope scope;
    private final String tag;
    private final StateFlow<Integer> taskChanger;
    private final StateFlow<Integer> taskChangerGestureSize;
    private final StateFlow<Boolean> taskChangerOverlayWindow;
    private final UserUnlockSource userUnlockSource;

    /* JADX INFO: renamed from: com.honeyspace.common.utils.TaskChangerSource$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.utils.TaskChangerSource$1", f = "TaskChangerSource.kt", i = {}, l = {161, 57}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskChangerSource.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 != 0) {
                if (i6 == 1) {
                    uh.a.l0(obj);
                } else {
                    if (i6 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj);
                }
                throw new y();
            }
            uh.a.l0(obj);
            StateFlow<Boolean> userUnlocked = TaskChangerSource.this.userUnlockSource.getUserUnlocked();
            UserUnlockSource.AnonymousClass2 anonymousClass2 = new UserUnlockSource.AnonymousClass2(null);
            this.label = 1;
            if (FlowKt.first(userUnlocked, anonymousClass2, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            StateFlow<HomeUpDataSource.HomeUpFeature> enabled = TaskChangerSource.this.getPreferenceDataSource().getHomeUp().getEnabled();
            final TaskChangerSource taskChangerSource = TaskChangerSource.this;
            FlowCollector<? super HomeUpDataSource.HomeUpFeature> flowCollector = new FlowCollector() { // from class: com.honeyspace.common.utils.TaskChangerSource.1.1
                @Override // kotlinx.coroutines.flow.FlowCollector
                public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                    return emit((HomeUpDataSource.HomeUpFeature) obj2, (Continuation<? super n>) continuation);
                }

                public final Object emit(HomeUpDataSource.HomeUpFeature homeUpFeature, Continuation<? super n> continuation) {
                    Object objEmit = taskChangerSource._homeUpEnabled.emit(homeUpFeature, continuation);
                    return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : n.f17980a;
                }
            };
            this.label = 2;
            if (enabled.collect(flowCollector, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            throw new y();
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.common.utils.TaskChangerSource$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.utils.TaskChangerSource$2", f = "TaskChangerSource.kt", i = {}, l = {161, 76}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        int label;

        /* JADX INFO: renamed from: com.honeyspace.common.utils.TaskChangerSource$2$1, reason: invalid class name */
        @DebugMetadata(c = "com.honeyspace.common.utils.TaskChangerSource$2$1", f = "TaskChangerSource.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class AnonymousClass1 extends SuspendLambda implements i {
            /* synthetic */ Object L$0;
            /* synthetic */ Object L$1;
            /* synthetic */ Object L$2;
            /* synthetic */ Object L$3;
            /* synthetic */ Object L$4;
            int label;
            final /* synthetic */ TaskChangerSource this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(TaskChangerSource taskChangerSource, Continuation<? super AnonymousClass1> continuation) {
                super(6, continuation);
                this.this$0 = taskChangerSource;
            }

            @Override // um.i
            public final Object invoke(HomeUpDataSource.HomeUpFeature homeUpFeature, Integer num, Integer num2, Integer num3, Integer num4, Continuation<? super f> continuation) {
                AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.this$0, continuation);
                anonymousClass1.L$0 = homeUpFeature;
                anonymousClass1.L$1 = num;
                anonymousClass1.L$2 = num2;
                anonymousClass1.L$3 = num3;
                anonymousClass1.L$4 = num4;
                return anonymousClass1.invokeSuspend(n.f17980a);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                HomeUpDataSource.HomeUpFeature homeUpFeature = (HomeUpDataSource.HomeUpFeature) this.L$0;
                Integer num = (Integer) this.L$1;
                Integer num2 = (Integer) this.L$2;
                Integer num3 = (Integer) this.L$3;
                Integer num4 = (Integer) this.L$4;
                LogTagBuildersKt.info(this.this$0, "update, homeUp=" + homeUpFeature + ", taskChanger=" + num + ", overlay=" + num2 + ", sensitivity=" + num3 + ", setting=" + num4);
                return this.this$0.updateTaskChangerInfo();
            }
        }

        /* JADX INFO: renamed from: com.honeyspace.common.utils.TaskChangerSource$2$2, reason: invalid class name and collision with other inner class name */
        public static final class C00132<T> implements FlowCollector {
            final /* synthetic */ TaskChangerSource this$0;

            public C00132(TaskChangerSource taskChangerSource) {
                this.this$0 = taskChangerSource;
            }

            @Override // kotlinx.coroutines.flow.FlowCollector
            public /* bridge */ /* synthetic */ Object emit(Object obj, Continuation continuation) {
                return emit((f) obj, (Continuation<? super n>) continuation);
            }

            /* JADX WARN: Code duplicated, block: B:7:0x0013  */
            public final Object emit(f fVar, Continuation<? super n> continuation) {
                TaskChangerSource$2$2$emit$1 taskChangerSource$2$2$emit$1;
                boolean zBooleanValue;
                if (continuation instanceof TaskChangerSource$2$2$emit$1) {
                    taskChangerSource$2$2$emit$1 = (TaskChangerSource$2$2$emit$1) continuation;
                    int i6 = taskChangerSource$2$2$emit$1.label;
                    if ((i6 & Integer.MIN_VALUE) != 0) {
                        taskChangerSource$2$2$emit$1.label = i6 - Integer.MIN_VALUE;
                    } else {
                        taskChangerSource$2$2$emit$1 = new TaskChangerSource$2$2$emit$1(this, continuation);
                    }
                } else {
                    taskChangerSource$2$2$emit$1 = new TaskChangerSource$2$2$emit$1(this, continuation);
                }
                Object obj = taskChangerSource$2$2$emit$1.result;
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i10 = taskChangerSource$2$2$emit$1.label;
                if (i10 != 0) {
                    if (i10 == 1) {
                        boolean z2 = taskChangerSource$2$2$emit$1.Z$0;
                        C00132<T> c00132 = (C00132) taskChangerSource$2$2$emit$1.L$0;
                        uh.a.l0(obj);
                        zBooleanValue = z2;
                        this = c00132;
                    } else {
                        if (i10 != 2) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        uh.a.l0(obj);
                    }
                    return n.f17980a;
                }
                uh.a.l0(obj);
                int iIntValue = ((Number) fVar.f17966e).intValue();
                zBooleanValue = ((Boolean) fVar.f17967h).booleanValue();
                MutableStateFlow mutableStateFlow = this.this$0._taskChangerGestureSize;
                Integer numBoxInt = Boxing.boxInt(iIntValue);
                taskChangerSource$2$2$emit$1.L$0 = this;
                taskChangerSource$2$2$emit$1.Z$0 = zBooleanValue;
                taskChangerSource$2$2$emit$1.label = 1;
                if (mutableStateFlow.emit(numBoxInt, taskChangerSource$2$2$emit$1) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                MutableStateFlow mutableStateFlow2 = this.this$0._taskChangerOverlayWindow;
                Boolean boolBoxBoolean = Boxing.boxBoolean(zBooleanValue);
                taskChangerSource$2$2$emit$1.L$0 = null;
                taskChangerSource$2$2$emit$1.label = 2;
                if (mutableStateFlow2.emit(boolBoxBoolean, taskChangerSource$2$2$emit$1) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return n.f17980a;
            }
        }

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskChangerSource.this.new AnonymousClass2(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 != 0) {
                if (i6 == 1) {
                    uh.a.l0(obj);
                } else {
                    if (i6 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj);
                }
                return n.f17980a;
            }
            uh.a.l0(obj);
            StateFlow<Boolean> userUnlocked = TaskChangerSource.this.userUnlockSource.getUserUnlocked();
            UserUnlockSource.AnonymousClass2 anonymousClass2 = new UserUnlockSource.AnonymousClass2(null);
            this.label = 1;
            if (FlowKt.first(userUnlocked, anonymousClass2, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            Flow flowCombine = FlowKt.combine(TaskChangerSource.this.homeUpEnabled, TaskChangerSource.this.getTaskChanger(), TaskChangerSource.this.getOverlayWindow(), TaskChangerSource.this.getGestureSensitivity(), TaskChangerSource.this.getGestureSensitivitySetting(), new AnonymousClass1(TaskChangerSource.this, null));
            C00132 c00132 = new C00132(TaskChangerSource.this);
            this.label = 2;
            if (flowCombine.collect(c00132, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    static {
        SettingsKey.Type type = SettingsKey.Type.SECURE;
        SettingsKey.Data data = SettingsKey.Data.INT;
        KEY_TOGGLE_PLUGIN = new SettingsKey<>(type, SECURE_TOGGLE_PLUGIN, data, 0);
        KEY_QUICK_SWITCH = new SettingsKey<>(type, SECURE_SETTINGS_QUICK_SWITCH, data, 1);
        KEY_GESTURE_IN_FULL_SCREEN = new SettingsKey<>(type, SECURE_SETTINGS_GESTURE_IN_FULL_SCREEN, data, 0);
        KEY_GESTURE_OVERLAY_WINDOW_EXPANDED = new SettingsKey<>(type, SECURE_SETTINGS_GESTURE_OVERLAY_WINDOW_EXPANDED, data, 0);
        KEY_GESTURE_HOME_VIBRATION = new SettingsKey<>(type, SECURE_SETTINGS_GESTURE_HOME_VIBRATION, data, 1);
        KEY_GESTURE_SENSITIVITY = new SettingsKey<>(type, "task_changer_key_gesture_sensitivity", data, -1);
        KEY_GESTURE_SENSITIVITY_SETTING = new SettingsKey<>(type, "task_changer_key_gesture_sensitivity_setting", data, 0);
    }

    @Inject
    public TaskChangerSource(CoroutineScope coroutineScope, @ApplicationContext Context context, GlobalSettingsDataSource globalSettingsDataSource, UserUnlockSource userUnlockSource) {
        k.m(coroutineScope, "scope");
        k.m(context, "context");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        k.m(userUnlockSource, "userUnlockSource");
        this.scope = coroutineScope;
        this.context = context;
        this.userUnlockSource = userUnlockSource;
        this.tag = "TaskChangerSource";
        MutableStateFlow<HomeUpDataSource.HomeUpFeature> MutableStateFlow = StateFlowKt.MutableStateFlow(new HomeUpDataSource.HomeUpFeature(false));
        this._homeUpEnabled = MutableStateFlow;
        this.homeUpEnabled = FlowKt.asStateFlow(MutableStateFlow);
        MutableStateFlow<Integer> MutableStateFlow2 = StateFlowKt.MutableStateFlow(-1);
        this._taskChangerGestureSize = MutableStateFlow2;
        this.taskChangerGestureSize = FlowKt.asStateFlow(MutableStateFlow2);
        MutableStateFlow<Boolean> MutableStateFlow3 = StateFlowKt.MutableStateFlow(Boolean.valueOf(isEnabledOverlayWindow()));
        this._taskChangerOverlayWindow = MutableStateFlow3;
        this.taskChangerOverlayWindow = FlowKt.asStateFlow(MutableStateFlow3);
        this.taskChanger = globalSettingsDataSource.get(KEY_TOGGLE_PLUGIN);
        this.quickSwitch = globalSettingsDataSource.get(KEY_QUICK_SWITCH);
        this.gestureInFullScreen = globalSettingsDataSource.get(KEY_GESTURE_IN_FULL_SCREEN);
        this.overlayWindow = globalSettingsDataSource.get(KEY_GESTURE_OVERLAY_WINDOW_EXPANDED);
        this.gestureSensitivity = globalSettingsDataSource.get(KEY_GESTURE_SENSITIVITY);
        this.gestureSensitivitySetting = globalSettingsDataSource.get(KEY_GESTURE_SENSITIVITY_SETTING);
        this.gestureHomeVibration = globalSettingsDataSource.get(KEY_GESTURE_HOME_VIBRATION);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass1(null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass2(null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final PreferenceDataSource getPreferenceDataSource() {
        return HoneySpaceUtility.DefaultImpls.getPreferenceDataSource$default(((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.context), SingletonEntryPoint.class)).getHoneySpaceUtility(), 0, 1, null);
    }

    private final boolean isEnabledOverlayWindow() {
        Integer value;
        return getEnableTaskChanger() && ((value = this.overlayWindow.getValue()) == null || value.intValue() != 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final f updateTaskChangerInfo() {
        Integer value;
        if (!getEnableTaskChanger() || ((value = this.gestureSensitivitySetting.getValue()) != null && value.intValue() == 0)) {
            return new f(-1, Boolean.valueOf(isEnabledOverlayWindow()));
        }
        Integer value2 = this.gestureSensitivity.getValue();
        return new f(Integer.valueOf(value2 != null ? value2.intValue() : -1), Boolean.valueOf(isEnabledOverlayWindow()));
    }

    public final boolean getEnableTaskChanger() {
        if (!this.userUnlockSource.getUserUnlocked().getValue().booleanValue() || !this.homeUpEnabled.getValue().getEnabled()) {
            return false;
        }
        Integer value = this.taskChanger.getValue();
        return value == null || value.intValue() != 0;
    }

    public final StateFlow<Integer> getGestureHomeVibration() {
        return this.gestureHomeVibration;
    }

    public final StateFlow<Integer> getGestureInFullScreen() {
        return this.gestureInFullScreen;
    }

    public final StateFlow<Integer> getGestureSensitivity() {
        return this.gestureSensitivity;
    }

    public final StateFlow<Integer> getGestureSensitivitySetting() {
        return this.gestureSensitivitySetting;
    }

    public final StateFlow<Integer> getOverlayWindow() {
        return this.overlayWindow;
    }

    public final StateFlow<Integer> getQuickSwitch() {
        return this.quickSwitch;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final StateFlow<Integer> getTaskChanger() {
        return this.taskChanger;
    }

    public final StateFlow<Integer> getTaskChangerGestureSize() {
        return this.taskChangerGestureSize;
    }

    public final StateFlow<Boolean> getTaskChangerOverlayWindow() {
        return this.taskChangerOverlayWindow;
    }
}
