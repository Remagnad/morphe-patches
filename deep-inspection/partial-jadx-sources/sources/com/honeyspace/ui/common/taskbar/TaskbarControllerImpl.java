package com.honeyspace.ui.common.taskbar;

import android.R;
import android.app.Activity;
import android.content.ComponentCallbacks;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Rect;
import android.graphics.Region;
import android.view.ContextThemeWrapper;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import com.android.systemui.shared.launcher.ViewTreeObserverWrapper;
import com.android.systemui.shared.navigationbar.NavBarEvents;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.reflection.WindowManagerLayoutParamReflection;
import com.honeyspace.common.ui.taskbar.TaskbarController;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.ClassicDexModeHelper;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyFactory;
import com.honeyspace.sdk.HoneyInfo;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySpaceManager;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.OverviewEventSource;
import com.honeyspace.sdk.source.entity.GestureMoveHintData;
import com.honeyspace.sdk.source.entity.OverviewEvent;
import com.honeyspace.sdk.source.entity.TaskbarEvent;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.tips.TaskbarStashTips;
import com.honeyspace.ui.common.trace.TraceUtils;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.common.wrapper.RoleManagerWrapper;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.lang.ref.WeakReference;
import java.util.concurrent.CancellationException;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.ExecutorCoroutineDispatcher;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.SharingStarted;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.d;
import mm.n;
import uh.a;
import um.e;
import um.f;
import um.g;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class TaskbarControllerImpl implements TaskbarController, LogTag {
    private static final String ACTION_TASKBAR_PERFORMED = "com.samsung.android.launcher.TASKBAR_PERFORMED";
    public static final Companion Companion = new Companion(null);
    private static final int LEFT_CONTEXTUAL_BUTTON_INDEX = 0;
    private static final int NAVI_BAR_VIEW_INDEX = 3;
    private static final String PERMISSION_TASKBAR_PERFORMED = "com.samsung.android.launcher.permission.TASKBAR_PERFORMED";
    private static final int RIGHT_CONTEXTUAL_BUTTON_INDEX = 4;
    private static final String TASKBAR_STASH_PREFERENCES_KEY = "taskbar_stash";
    private static final int TASK_BAR_VIEW_INDEX = 2;
    private static final int TASK_BAR_WINDOW_TYPE = 2024;
    private final MutableStateFlow<Float> _floatingGestureProgress;
    private final MutableStateFlow<Boolean> _isFloatingTaskbar;
    private boolean _isGesture;
    private final MutableStateFlow<Boolean> _isHiddenByKnox;
    private final d _sharedPreferences$delegate;
    private MutableStateFlow<Boolean> _taskbarAvailable;
    private final MutableStateFlow<Integer> _touchRegionHeight;
    private final Context applicationContext;
    private final BroadcastDispatcher broadcastDispatcher;
    private final CombinedDexInfo combinedDexInfo;
    private final TaskbarControllerImpl$componentCallback$1 componentCallback;
    private Configuration config;
    private final CoverSyncHelper coverSyncHelper;
    private final MutableStateFlow<Flow<Intent>> defaultHomeChanged;
    private final ClassicDexModeHelper dexModeHelper;
    private final HoneyGeneratedComponentManager<HoneySpaceComponent> generatedComponentManager;
    private final GlobalSettingsDataSource globalSettingsDataSource;
    private final HoneyDataSource honeyDataSource;
    private final HoneyFactory honeyFactory;
    private final HoneySharedData honeySharedData;

    @Inject
    public HoneySpaceManager honeySpaceManager;
    private final CoroutineScope honeySpaceScope;
    private final ExecutorCoroutineDispatcher honeySpaceSingleDispatcher;
    private final HoneySystemController honeySystemController;
    private boolean imeShowing;
    private WindowManager.LayoutParams layoutParams;
    private final CoroutineDispatcher mainDispatcher;
    private final String tag;
    private Job taskbarCreateJob;
    private final TaskbarInsetController taskbarInsetController;
    private final ViewTreeObserverWrapper.OnComputeInsetsListener taskbarInsetsComputer;
    private Honey taskbarPot;
    private final TaskbarStashTips taskbarStashTips;
    private final StateFlow<TaskbarStyleInfo> taskbarStyleInfo;
    private final TaskbarUtil taskbarUtil;
    private final TaskbarVisibilityController taskbarVisibilityController;
    private ViewGroup taskbarWindowView;
    private final OverviewEventSource tracker;
    private final d windowBounds$delegate;
    private Context windowContext;
    private final d windowManager$delegate;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$1", f = "TaskbarControllerImpl.kt", i = {}, l = {236}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        /* synthetic */ int I$0;
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass1 anonymousClass1 = TaskbarControllerImpl.this.new AnonymousClass1(continuation);
            anonymousClass1.I$0 = ((Number) obj).intValue();
            return anonymousClass1;
        }

        public final Object invoke(int i6, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(Integer.valueOf(i6), continuation)).invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                int i10 = this.I$0;
                OverviewEventSource overviewEventSource = TaskbarControllerImpl.this.tracker;
                OverviewEvent.TaskbarSizeChanged taskbarSizeChanged = new OverviewEvent.TaskbarSizeChanged(i10);
                this.label = 1;
                if (overviewEventSource.invokeEvent(taskbarSizeChanged, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            return invoke(((Number) obj).intValue(), (Continuation<? super n>) obj2);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$2", f = "TaskbarControllerImpl.kt", i = {}, l = {240}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        /* synthetic */ float F$0;
        int label;

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = TaskbarControllerImpl.this.new AnonymousClass2(continuation);
            anonymousClass2.F$0 = ((Number) obj).floatValue();
            return anonymousClass2;
        }

        public final Object invoke(float f10, Continuation<? super n> continuation) {
            return ((AnonymousClass2) create(Float.valueOf(f10), continuation)).invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                float f10 = this.F$0;
                OverviewEventSource overviewEventSource = TaskbarControllerImpl.this.tracker;
                OverviewEvent.FloatingTaskbarGestureProgressChanged floatingTaskbarGestureProgressChanged = new OverviewEvent.FloatingTaskbarGestureProgressChanged(f10);
                this.label = 1;
                if (overviewEventSource.invokeEvent(floatingTaskbarGestureProgressChanged, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            return invoke(((Number) obj).floatValue(), (Continuation<? super n>) obj2);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$3, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$3", f = "TaskbarControllerImpl.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass3 extends SuspendLambda implements e {
        /* synthetic */ Object L$0;
        int label;

        public AnonymousClass3(Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass3 anonymousClass3 = TaskbarControllerImpl.this.new AnonymousClass3(continuation);
            anonymousClass3.L$0 = obj;
            return anonymousClass3;
        }

        @Override // um.e
        public final Object invoke(TaskbarEvent taskbarEvent, Continuation<? super n> continuation) {
            return ((AnonymousClass3) create(taskbarEvent, continuation)).invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            TaskbarEvent taskbarEvent = (TaskbarEvent) this.L$0;
            if (taskbarEvent instanceof TaskbarEvent.SystemUiStateChanged) {
                TaskbarControllerImpl.this.taskbarVisibilityController.updateTaskbarEvent(((TaskbarEvent.SystemUiStateChanged) taskbarEvent).getStateFlags());
            } else if (taskbarEvent instanceof TaskbarEvent.HandleNavigationBarEvent) {
                TaskbarControllerImpl.this.handleNavigationBarEvent(((TaskbarEvent.HandleNavigationBarEvent) taskbarEvent).getEventData());
            }
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$4, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$4", f = "TaskbarControllerImpl.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass4 extends SuspendLambda implements e {
        int label;

        public AnonymousClass4(Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskbarControllerImpl.this.new AnonymousClass4(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            TaskbarControllerImpl.this.taskbarPerformed();
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(n nVar, Continuation<? super n> continuation) {
            return ((AnonymousClass4) create(nVar, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$5, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$5", f = "TaskbarControllerImpl.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass5 extends SuspendLambda implements f {
        /* synthetic */ Object L$0;
        /* synthetic */ Object L$1;
        int label;

        public AnonymousClass5(Continuation<? super AnonymousClass5> continuation) {
            super(3, continuation);
        }

        @Override // um.f
        public final Object invoke(Integer num, Integer num2, Continuation<? super n> continuation) {
            AnonymousClass5 anonymousClass5 = TaskbarControllerImpl.this.new AnonymousClass5(continuation);
            anonymousClass5.L$0 = num;
            anonymousClass5.L$1 = num2;
            return anonymousClass5.invokeSuspend(n.f17980a);
        }

        /* JADX WARN: Code duplicated, block: B:10:0x0020  */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            boolean z2;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            Integer num = (Integer) this.L$0;
            Integer num2 = (Integer) this.L$1;
            TaskbarControllerImpl taskbarControllerImpl = TaskbarControllerImpl.this;
            if (num != null) {
                z2 = num.intValue() == 1;
            }
            taskbarControllerImpl._isGesture = z2;
            TaskbarControllerImpl taskbarControllerImpl2 = TaskbarControllerImpl.this;
            LogTagBuildersKt.info(taskbarControllerImpl2, "update gesture isGesture=" + taskbarControllerImpl2._isGesture + " gestureType=" + num2);
            TaskbarControllerImpl taskbarControllerImpl3 = TaskbarControllerImpl.this;
            taskbarControllerImpl3.setWindowSlippery(taskbarControllerImpl3.layoutParams, TaskbarControllerImpl.this._isGesture, num2 != null ? num2.intValue() : 0);
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$6, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$6", f = "TaskbarControllerImpl.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass6 extends SuspendLambda implements f {
        /* synthetic */ Object L$0;
        /* synthetic */ Object L$1;
        int label;

        public AnonymousClass6(Continuation<? super AnonymousClass6> continuation) {
            super(3, continuation);
        }

        @Override // um.f
        public final Object invoke(Integer num, Integer num2, Continuation<? super Boolean> continuation) {
            AnonymousClass6 anonymousClass6 = new AnonymousClass6(continuation);
            anonymousClass6.L$0 = num;
            anonymousClass6.L$1 = num2;
            return anonymousClass6.invokeSuspend(n.f17980a);
        }

        /* JADX WARN: Code duplicated, block: B:14:0x0026  */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            boolean z2;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            Integer num = (Integer) this.L$0;
            Integer num2 = (Integer) this.L$1;
            if (num != null && num.intValue() == 0 && num2 != null) {
                z2 = num2.intValue() == 1;
            }
            return Boxing.boxBoolean(z2);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$7, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$7", f = "TaskbarControllerImpl.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass7 extends SuspendLambda implements e {
        /* synthetic */ boolean Z$0;
        int label;

        public AnonymousClass7(Continuation<? super AnonymousClass7> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass7 anonymousClass7 = TaskbarControllerImpl.this.new AnonymousClass7(continuation);
            anonymousClass7.Z$0 = ((Boolean) obj).booleanValue();
            return anonymousClass7;
        }

        @Override // um.e
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            return invoke(((Boolean) obj).booleanValue(), (Continuation<? super n>) obj2);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            TaskbarControllerImpl.this._isFloatingTaskbar.setValue(Boxing.boxBoolean(this.Z$0));
            return n.f17980a;
        }

        public final Object invoke(boolean z2, Continuation<? super n> continuation) {
            return ((AnonymousClass7) create(Boolean.valueOf(z2), continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$8, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$8", f = "TaskbarControllerImpl.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass8 extends SuspendLambda implements g {
        /* synthetic */ int I$0;
        int label;

        public AnonymousClass8(Continuation<? super AnonymousClass8> continuation) {
            super(4, continuation);
        }

        public final Object invoke(int i6, n nVar, boolean z2, Continuation<? super Integer> continuation) {
            AnonymousClass8 anonymousClass8 = TaskbarControllerImpl.this.new AnonymousClass8(continuation);
            anonymousClass8.I$0 = i6;
            return anonymousClass8.invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            return Boxing.boxInt((this.I$0 == 1 && ((Boolean) TaskbarControllerImpl.this._taskbarAvailable.getValue()).booleanValue()) ? TaskbarControllerImpl.this.getWindowBounds().getSystemInsets().bottom : TaskbarControllerImpl.this.getWindowBounds().getInsets().bottom);
        }

        @Override // um.g
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3, Object obj4) {
            return invoke(((Number) obj).intValue(), (n) obj2, ((Boolean) obj3).booleanValue(), (Continuation<? super Integer>) obj4);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$9, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$9", f = "TaskbarControllerImpl.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass9 extends SuspendLambda implements e {
        /* synthetic */ int I$0;
        int label;

        public AnonymousClass9(Continuation<? super AnonymousClass9> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass9 anonymousClass9 = TaskbarControllerImpl.this.new AnonymousClass9(continuation);
            anonymousClass9.I$0 = ((Number) obj).intValue();
            return anonymousClass9;
        }

        public final Object invoke(int i6, Continuation<? super n> continuation) {
            return ((AnonymousClass9) create(Integer.valueOf(i6), continuation)).invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            TaskbarControllerImpl.this.globalSettingsDataSource.put(GlobalSettingKeys.INSTANCE.getTASK_BAR_CURRENT_SIZE(), Boxing.boxInt(this.I$0));
            return n.f17980a;
        }

        @Override // um.e
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            return invoke(((Number) obj).intValue(), (Continuation<? super n>) obj2);
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    public enum TaskbarStyle {
        DEFAULT_TASKBAR,
        FLOATING_TASKBAR,
        DOCKED_TASKBAR,
        NONE
    }

    public static final class TaskbarStyleInfo {
        private final boolean isDefaultHome;
        private final boolean isTaskbar;
        private final TaskbarStyle style;

        public TaskbarStyleInfo(boolean z2, TaskbarStyle taskbarStyle, boolean z3) {
            k.m(taskbarStyle, "style");
            this.isTaskbar = z2;
            this.style = taskbarStyle;
            this.isDefaultHome = z3;
        }

        public static /* synthetic */ TaskbarStyleInfo copy$default(TaskbarStyleInfo taskbarStyleInfo, boolean z2, TaskbarStyle taskbarStyle, boolean z3, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                z2 = taskbarStyleInfo.isTaskbar;
            }
            if ((i6 & 2) != 0) {
                taskbarStyle = taskbarStyleInfo.style;
            }
            if ((i6 & 4) != 0) {
                z3 = taskbarStyleInfo.isDefaultHome;
            }
            return taskbarStyleInfo.copy(z2, taskbarStyle, z3);
        }

        public final boolean component1() {
            return this.isTaskbar;
        }

        public final TaskbarStyle component2() {
            return this.style;
        }

        public final boolean component3() {
            return this.isDefaultHome;
        }

        public final TaskbarStyleInfo copy(boolean z2, TaskbarStyle taskbarStyle, boolean z3) {
            k.m(taskbarStyle, "style");
            return new TaskbarStyleInfo(z2, taskbarStyle, z3);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof TaskbarStyleInfo)) {
                return false;
            }
            TaskbarStyleInfo taskbarStyleInfo = (TaskbarStyleInfo) obj;
            return this.isTaskbar == taskbarStyleInfo.isTaskbar && this.style == taskbarStyleInfo.style && this.isDefaultHome == taskbarStyleInfo.isDefaultHome;
        }

        public final TaskbarStyle getStyle() {
            return this.style;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v1, types: [int] */
        /* JADX WARN: Type inference failed for: r0v3 */
        /* JADX WARN: Type inference failed for: r0v4 */
        /* JADX WARN: Type inference failed for: r1v0 */
        /* JADX WARN: Type inference failed for: r1v1, types: [int] */
        /* JADX WARN: Type inference failed for: r1v2 */
        /* JADX WARN: Type inference failed for: r2v4, types: [int] */
        public int hashCode() {
            boolean z2 = this.isTaskbar;
            ?? r10 = z2;
            if (z2) {
                r10 = 1;
            }
            int iHashCode = (this.style.hashCode() + (r10 * 31)) * 31;
            boolean z3 = this.isDefaultHome;
            return iHashCode + (z3 ? 1 : z3);
        }

        public final boolean isDefaultHome() {
            return this.isDefaultHome;
        }

        public final boolean isTaskbar() {
            return this.isTaskbar;
        }

        public String toString() {
            boolean z2 = this.isTaskbar;
            TaskbarStyle taskbarStyle = this.style;
            boolean z3 = this.isDefaultHome;
            StringBuilder sb2 = new StringBuilder("TaskbarStyleInfo(isTaskbar=");
            sb2.append(z2);
            sb2.append(", style=");
            sb2.append(taskbarStyle);
            sb2.append(", isDefaultHome=");
            return com.honeyspace.ui.common.parser.a.n(sb2, z3, ")");
        }
    }

    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[NavBarEvents.EventType.values().length];
            try {
                iArr[NavBarEvents.EventType.ON_UPDATE_TASKBAR_VIS_BY_KNOX.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$createView$2, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$createView$2", f = "TaskbarControllerImpl.kt", i = {}, l = {417, 418}, m = "invokeSuspend", n = {}, s = {})
    public static final class C03122 extends SuspendLambda implements e {
        int label;

        public C03122(Continuation<? super C03122> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskbarControllerImpl.this.new C03122(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 != 0) {
                if (i6 == 1) {
                    a.l0(obj);
                } else {
                    if (i6 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    a.l0(obj);
                }
                return n.f17980a;
            }
            a.l0(obj);
            HoneySpaceManager honeySpaceManager = TaskbarControllerImpl.this.getHoneySpaceManager();
            this.label = 1;
            obj = honeySpaceManager.getCurrentSpace(this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            if (obj == null) {
                HoneySpaceManager honeySpaceManager2 = TaskbarControllerImpl.this.getHoneySpaceManager();
                this.label = 2;
                if (honeySpaceManager2.createSpace(this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C03122) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$initialize$1, reason: invalid class name and case insensitive filesystem */
    public static final class C03131 extends kotlin.jvm.internal.k implements e {
        public static final C03131 INSTANCE = new C03131();

        public C03131() {
            super(2);
        }

        @Override // um.e
        public final Boolean invoke(TaskbarStyleInfo taskbarStyleInfo, TaskbarStyleInfo taskbarStyleInfo2) {
            k.m(taskbarStyleInfo, "old");
            k.m(taskbarStyleInfo2, "new");
            return Boolean.valueOf(k.d(taskbarStyleInfo, taskbarStyleInfo2));
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$initialize$2, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$initialize$2", f = "TaskbarControllerImpl.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C03142 extends SuspendLambda implements e {
        /* synthetic */ Object L$0;
        int label;

        public C03142(Continuation<? super C03142> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            C03142 c03142 = TaskbarControllerImpl.this.new C03142(continuation);
            c03142.L$0 = obj;
            return c03142;
        }

        @Override // um.e
        public final Object invoke(TaskbarStyleInfo taskbarStyleInfo, Continuation<? super n> continuation) {
            return ((C03142) create(taskbarStyleInfo, continuation)).invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            TaskbarStyleInfo taskbarStyleInfo = (TaskbarStyleInfo) this.L$0;
            LogTagBuildersKt.info(TaskbarControllerImpl.this, "taskbarStyleInfo changed " + taskbarStyleInfo.isTaskbar());
            if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                if (!taskbarStyleInfo.isTaskbar() && TaskbarControllerImpl.this.shouldDestroyTaskbarOnFold()) {
                    TaskbarControllerImpl.this.removeView();
                } else if (taskbarStyleInfo.isTaskbar() && TaskbarControllerImpl.this.taskbarWindowView == null) {
                    TaskbarControllerImpl.this.createView();
                }
            } else if (taskbarStyleInfo.isTaskbar()) {
                TaskbarControllerImpl.this.removeView();
                TaskbarControllerImpl.this.createView();
            } else {
                TaskbarControllerImpl.this.removeView();
            }
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$moveHintDistance$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$moveHintDistance$1", f = "TaskbarControllerImpl.kt", i = {}, l = {695}, m = "invokeSuspend", n = {}, s = {})
    public static final class C03151 extends SuspendLambda implements e {
        final /* synthetic */ int $displacementX;
        final /* synthetic */ int $displacementY;
        final /* synthetic */ int $duration;
        final /* synthetic */ int $id;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C03151(int i6, int i10, int i11, int i12, Continuation<? super C03151> continuation) {
            super(2, continuation);
            this.$id = i6;
            this.$displacementX = i10;
            this.$displacementY = i11;
            this.$duration = i12;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskbarControllerImpl.this.new C03151(this.$id, this.$displacementX, this.$displacementY, this.$duration, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                MutableSharedFlow event = HoneySharedDataKt.getEvent(TaskbarControllerImpl.this.honeySharedData, "GestureMoveHint");
                if (event != null) {
                    GestureMoveHintData gestureMoveHintData = new GestureMoveHintData(this.$id, this.$displacementX, this.$displacementY, this.$duration);
                    this.label = 1;
                    if (event.emit(gestureMoveHintData, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C03151) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$resetHintVI$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$resetHintVI$1", f = "TaskbarControllerImpl.kt", i = {}, l = {689}, m = "invokeSuspend", n = {}, s = {})
    public static final class C03161 extends SuspendLambda implements e {
        int label;

        public C03161(Continuation<? super C03161> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskbarControllerImpl.this.new C03161(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            n nVar = n.f17980a;
            if (i6 == 0) {
                a.l0(obj);
                MutableSharedFlow event = HoneySharedDataKt.getEvent(TaskbarControllerImpl.this.honeySharedData, "GestureResetHint");
                if (event != null) {
                    this.label = 1;
                    if (event.emit(nVar, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return nVar;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C03161) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX WARN: Type inference failed for: r15v14, types: [com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$componentCallback$1] */
    @Inject
    public TaskbarControllerImpl(@ApplicationContext Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, ExecutorCoroutineDispatcher executorCoroutineDispatcher, HoneyFactory honeyFactory, HoneyDataSource honeyDataSource, HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager, TaskbarInsetController taskbarInsetController, TaskbarVisibilityController taskbarVisibilityController, GlobalSettingsDataSource globalSettingsDataSource, CombinedDexInfo combinedDexInfo, ClassicDexModeHelper classicDexModeHelper, OverviewEventSource overviewEventSource, CoverSyncHelper coverSyncHelper, HoneySharedData honeySharedData, HoneySystemController honeySystemController, TaskbarStashTips taskbarStashTips, TaskbarUtil taskbarUtil, BroadcastDispatcher broadcastDispatcher, HoneySystemSource honeySystemSource, HotseatAndTaskbarSALoggingHelper hotseatAndTaskbarSALoggingHelper) {
        Flow flowOnEach;
        k.m(context, "applicationContext");
        k.m(coroutineScope, "honeySpaceScope");
        k.m(coroutineDispatcher, "mainDispatcher");
        k.m(executorCoroutineDispatcher, "honeySpaceSingleDispatcher");
        k.m(honeyFactory, "honeyFactory");
        k.m(honeyDataSource, "honeyDataSource");
        k.m(honeyGeneratedComponentManager, "generatedComponentManager");
        k.m(taskbarInsetController, "taskbarInsetController");
        k.m(taskbarVisibilityController, "taskbarVisibilityController");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        k.m(combinedDexInfo, "combinedDexInfo");
        k.m(classicDexModeHelper, "dexModeHelper");
        k.m(overviewEventSource, "tracker");
        k.m(coverSyncHelper, "coverSyncHelper");
        k.m(honeySharedData, "honeySharedData");
        k.m(honeySystemController, "honeySystemController");
        k.m(taskbarStashTips, "taskbarStashTips");
        k.m(taskbarUtil, "taskbarUtil");
        k.m(broadcastDispatcher, "broadcastDispatcher");
        k.m(honeySystemSource, "honeySystemSource");
        k.m(hotseatAndTaskbarSALoggingHelper, "hotseatAndTaskbarSALoggingHelper");
        this.applicationContext = context;
        this.honeySpaceScope = coroutineScope;
        this.mainDispatcher = coroutineDispatcher;
        this.honeySpaceSingleDispatcher = executorCoroutineDispatcher;
        this.honeyFactory = honeyFactory;
        this.honeyDataSource = honeyDataSource;
        this.generatedComponentManager = honeyGeneratedComponentManager;
        this.taskbarInsetController = taskbarInsetController;
        this.taskbarVisibilityController = taskbarVisibilityController;
        this.globalSettingsDataSource = globalSettingsDataSource;
        this.combinedDexInfo = combinedDexInfo;
        this.dexModeHelper = classicDexModeHelper;
        this.tracker = overviewEventSource;
        this.coverSyncHelper = coverSyncHelper;
        this.honeySharedData = honeySharedData;
        this.honeySystemController = honeySystemController;
        this.taskbarStashTips = taskbarStashTips;
        this.taskbarUtil = taskbarUtil;
        this.broadcastDispatcher = broadcastDispatcher;
        this.tag = "TaskbarControllerImpl";
        this.windowBounds$delegate = k.G(new TaskbarControllerImpl$windowBounds$2(this));
        this.layoutParams = createWidowLayoutParams();
        this.windowContext = context;
        MutableStateFlow<Integer> MutableStateFlow = StateFlowKt.MutableStateFlow(0);
        this._touchRegionHeight = MutableStateFlow;
        MutableStateFlow<Float> MutableStateFlow2 = StateFlowKt.MutableStateFlow(Float.valueOf(0.0f));
        this._floatingGestureProgress = MutableStateFlow2;
        this.windowManager$delegate = k.G(new TaskbarControllerImpl$windowManager$2(this));
        this.taskbarInsetsComputer = new n0.f(5, this);
        Boolean bool = Boolean.FALSE;
        this._isFloatingTaskbar = StateFlowKt.MutableStateFlow(bool);
        this._sharedPreferences$delegate = k.G(new TaskbarControllerImpl$_sharedPreferences$2(this));
        GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
        Integer num = (Integer) globalSettingsDataSource.get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()).getValue();
        this._isGesture = num != null && num.intValue() == 1;
        this.componentCallback = new ComponentCallbacks() { // from class: com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$componentCallback$1
            @Override // android.content.ComponentCallbacks
            public void onConfigurationChanged(Configuration configuration) {
                k.m(configuration, "newConfig");
                TraceUtils.INSTANCE.setTag(com.honeyspace.ui.common.parser.a.j(this.this$0.getTag(), " : onConfigurationChanged"), new TaskbarControllerImpl$componentCallback$1$onConfigurationChanged$1(this.this$0, configuration));
            }

            @Override // android.content.ComponentCallbacks
            public void onLowMemory() {
            }
        };
        MutableStateFlow<Boolean> MutableStateFlow3 = StateFlowKt.MutableStateFlow(bool);
        this._isHiddenByKnox = MutableStateFlow3;
        Integer num2 = (Integer) globalSettingsDataSource.get(globalSettingKeys.getTASK_BAR_AVAILABLE()).getValue();
        this._taskbarAvailable = StateFlowKt.MutableStateFlow(Boolean.valueOf(num2 != null && num2.intValue() == 1));
        MutableStateFlow<Flow<Intent>> MutableStateFlow4 = StateFlowKt.MutableStateFlow(broadcastDispatcher.invoke("android.intent.action.ACTION_PREFERRED_ACTIVITY_CHANGED"));
        this.defaultHomeChanged = MutableStateFlow4;
        Rune.Companion companion = Rune.Companion;
        if (companion.getHOME_SUPPORT_TASKBAR()) {
            FlowKt.launchIn(FlowKt.onEach(MutableStateFlow, new AnonymousClass1(null)), coroutineScope);
            FlowKt.launchIn(FlowKt.onEach(MutableStateFlow2, new AnonymousClass2(null)), coroutineScope);
            FlowKt.launchIn(FlowKt.flowOn(FlowKt.onEach(honeySystemSource.getTaskbarEvent(), new AnonymousClass3(null)), executorCoroutineDispatcher), coroutineScope);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(honeySharedData, "TaskbarLongClickEvent");
            if (event != null && (flowOnEach = FlowKt.onEach(event, new AnonymousClass4(null))) != null) {
                FlowKt.launchIn(flowOnEach, coroutineScope);
            }
            FlowKt.launchIn(FlowKt.drop(FlowKt.combine(globalSettingsDataSource.get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()), globalSettingsDataSource.get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_TYPE()), new AnonymousClass5(null)), 1), coroutineScope);
            if (companion.getHOME_SUPPORT_FLOATING_TASKBAR()) {
                FlowKt.launchIn(FlowKt.onEach(FlowKt.flowCombine(globalSettingsDataSource.get(globalSettingKeys.getTASK_BAR_TYPE()), globalSettingsDataSource.get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()), new AnonymousClass6(null)), new AnonymousClass7(null)), coroutineScope);
            }
            FlowKt.launchIn(FlowKt.onEach(FlowKt.combine(taskbarVisibilityController.getTaskState(), taskbarInsetController.getInsetsChanged(), this._taskbarAvailable, new AnonymousClass8(null)), new AnonymousClass9(null)), coroutineScope);
            hotseatAndTaskbarSALoggingHelper.startTaskBar();
        }
        this.taskbarStyleInfo = FlowKt.stateIn(FlowKt.combine(this._taskbarAvailable, combinedDexInfo.isDockedTaskbar(), classicDexModeHelper.getDexModeState(), MutableStateFlow3, MutableStateFlow4, new TaskbarControllerImpl$taskbarStyleInfo$1(this, null)), coroutineScope, SharingStarted.Companion.WhileSubscribed$default(SharingStarted.Companion, 0L, 0L, 3, null), getTaskbarStyleInfo());
    }

    private final boolean addRect(Region region, int i6, int i10, int i11, int i12) {
        return region.op(new Rect(i6, i10, i11, i12), Region.Op.UNION);
    }

    private final void addToWindow(ViewGroup viewGroup) {
        if (viewGroup == null || viewGroup.isAttachedToWindow()) {
            return;
        }
        this.taskbarInsetController.init(this.windowContext, this.layoutParams, viewGroup);
        getWindowManager().addView(viewGroup, this.layoutParams);
        LogTagBuildersKt.info(this, "addToWindow() added " + hashCode() + " " + viewGroup);
        if (this.combinedDexInfo.isDockedTaskbar().getValue().booleanValue()) {
            return;
        }
        ViewTreeObserverWrapper.addOnComputeInsetsListener(viewGroup.getViewTreeObserver(), this.taskbarInsetsComputer);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void createView() {
        Context contextCreateDisplayContext = this.applicationContext.createDisplayContext(this.combinedDexInfo.getPrimaryDisplay());
        k.l(contextCreateDisplayContext, "displayContext");
        createWindowContext(contextCreateDisplayContext);
        this.taskbarVisibilityController.getTaskState().setValue(0);
        LogTagBuildersKt.info(this, "create taskbar context:" + this.windowContext + " " + hashCode());
        ((DataParserEntryPoint) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(this.generatedComponentManager, 0, 1, null), DataParserEntryPoint.class)).getDataParser().fillDefaultData();
        this.layoutParams = createWidowLayoutParams();
        Honey honeyCreate = this.honeyFactory.create(new HoneyInfo(null, this.applicationContext.getPackageName(), HoneyType.TASKBAR.getType()), new HoneyData(this.honeyDataSource.getHoneyGroupData(HoneyType.HOTSEAT.getType(), (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() && this.coverSyncHelper.isCoverMainSyncEnabled()) ? DisplayType.COVER : DisplayType.MAIN).get(0).getId(), null, null, null, 8, null), this.windowContext);
        if (honeyCreate != null) {
            View view = honeyCreate.getView();
            k.k(view, "null cannot be cast to non-null type android.view.ViewGroup");
            ViewGroup viewGroup = (ViewGroup) view;
            this.taskbarWindowView = viewGroup;
            addToWindow(viewGroup);
        } else {
            honeyCreate = null;
        }
        this.taskbarPot = honeyCreate;
        BuildersKt__Builders_commonKt.launch$default(this.honeySpaceScope, this.mainDispatcher, null, new C03122(null), 2, null);
    }

    private final WindowManager.LayoutParams createWidowLayoutParams() {
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(-1, this.taskbarUtil.getTaskbarHeight(this.applicationContext), 2024, 8650760, -3);
        layoutParams.setTitle("TaskbarWindow");
        layoutParams.gravity = 80;
        layoutParams.semAddPrivateFlags(64);
        layoutParams.setFitInsetsTypes(0);
        layoutParams.softInputMode = 48;
        layoutParams.layoutInDisplayCutoutMode = 3;
        boolean z2 = this._isGesture;
        Integer num = (Integer) this.globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getNAVIGATION_BAR_GESTURE_TYPE()).getValue();
        setWindowSlippery(layoutParams, z2, num != null ? num.intValue() : 0);
        return layoutParams;
    }

    private final Context createWindowContext(Context context) {
        Context contextCreateWindowContext = context.createWindowContext(new WindowManagerLayoutParamReflection().getTypeNaviPanel(), null);
        this.windowContext.unregisterComponentCallbacks(this.componentCallback);
        ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(contextCreateWindowContext, R.style.Theme.DeviceDefault.DayNight);
        this.windowContext = contextThemeWrapper;
        contextThemeWrapper.registerComponentCallbacks(this.componentCallback);
        getWindowBounds().update(this.windowContext);
        Resources resources = this.windowContext.getResources();
        Configuration configuration = resources != null ? resources.getConfiguration() : null;
        this.config = configuration;
        this.taskbarVisibilityController.setConfiguration(configuration);
        return contextCreateWindowContext;
    }

    private final View getLeftContextualContainer() {
        ViewGroup viewGroup = this.taskbarWindowView;
        View childAt = viewGroup != null ? viewGroup.getChildAt(0) : null;
        ViewGroup viewGroup2 = childAt instanceof ViewGroup ? (ViewGroup) childAt : null;
        if (viewGroup2 != null) {
            return viewGroup2.getChildAt(0);
        }
        return null;
    }

    private final View getNaviButtonContainer() {
        ViewGroup viewGroup = this.taskbarWindowView;
        View childAt = viewGroup != null ? viewGroup.getChildAt(0) : null;
        ViewGroup viewGroup2 = childAt instanceof ViewGroup ? (ViewGroup) childAt : null;
        if (viewGroup2 != null) {
            return viewGroup2.getChildAt(3);
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0015  */
    private final int getNaviButtonWidth(int i6) {
        boolean z2;
        if (Rune.Companion.getHARD_KEY_MODEL()) {
            Configuration configuration = this.config;
            if (configuration != null) {
                z2 = configuration.getLayoutDirection() == 1;
            }
            if (z2) {
                return 0;
            }
        }
        Integer num = (Integer) this.globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getNAVIGATION_BAR_BUTTON_POSITION()).getValue();
        if (num == null) {
            return 0;
        }
        int iIntValue = num.intValue();
        LogTagBuildersKt.info(this, "navi position : " + iIntValue);
        if (iIntValue != 0) {
            View naviButtonContainer = getNaviButtonContainer();
            return i6 - (naviButtonContainer != null ? naviButtonContainer.getLeft() : 0);
        }
        View naviButtonContainer2 = getNaviButtonContainer();
        if (naviButtonContainer2 != null) {
            return naviButtonContainer2.getRight();
        }
        return 0;
    }

    private final View getRightContextualContainer() {
        ViewGroup viewGroup = this.taskbarWindowView;
        View childAt = viewGroup != null ? viewGroup.getChildAt(0) : null;
        ViewGroup viewGroup2 = childAt instanceof ViewGroup ? (ViewGroup) childAt : null;
        if (viewGroup2 != null) {
            return viewGroup2.getChildAt(4);
        }
        return null;
    }

    private final View getTaskbarContainer() {
        ViewGroup viewGroup = this.taskbarWindowView;
        View childAt = viewGroup != null ? viewGroup.getChildAt(0) : null;
        ViewGroup viewGroup2 = childAt instanceof ViewGroup ? (ViewGroup) childAt : null;
        if (viewGroup2 != null) {
            return viewGroup2.getChildAt(2);
        }
        return null;
    }

    private final TaskbarStyleInfo getTaskbarStyleInfo() {
        boolean zBooleanValue = this.combinedDexInfo.isDockedTaskbar().getValue().booleanValue();
        if (this.dexModeHelper.isStandAloneMode()) {
            return new TaskbarStyleInfo(false, TaskbarStyle.NONE, isDefaultHome());
        }
        return getTaskbarStyleInfo(this._taskbarAvailable.getValue().booleanValue() || zBooleanValue, zBooleanValue, this._isHiddenByKnox.getValue().booleanValue());
    }

    private final int getTaskbarTouchHeight() {
        return (this.imeShowing || !(this._isFloatingTaskbar.getValue().booleanValue() || get_isStash())) ? this.taskbarUtil.getTaskbarHeight(this.applicationContext) : this.applicationContext.getResources().getDimensionPixelSize(com.honeyspace.ui.common.R.dimen.floating_task_bar_touch_height);
    }

    private final int getTouchHeight() {
        if (this._isFloatingTaskbar.getValue().booleanValue()) {
            View taskbarContainer = getTaskbarContainer();
            Object tag = taskbarContainer != null ? taskbarContainer.getTag() : null;
            if (k.d(tag instanceof Boolean ? (Boolean) tag : null, Boolean.TRUE)) {
                return this._touchRegionHeight.getValue().intValue();
            }
        }
        return getTaskbarTouchHeight();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final WindowBounds getWindowBounds() {
        return (WindowBounds) this.windowBounds$delegate.getValue();
    }

    private final WindowManager getWindowManager() {
        return (WindowManager) this.windowManager$delegate.getValue();
    }

    private final boolean get_isStash() {
        MutableStateFlow state = HoneySharedDataKt.getState(this.honeySharedData, "IsTaskbarStashed");
        return (state != null && ((Boolean) state.getValue()).booleanValue()) && this._isGesture;
    }

    private final SharedPreferences get_sharedPreferences() {
        return (SharedPreferences) this._sharedPreferences$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void handleNavigationBarEvent(NavBarEvents navBarEvents) {
        NavBarEvents.EventType eventType = navBarEvents.getEventType();
        if ((eventType == null ? -1 : WhenMappings.$EnumSwitchMapping$0[eventType.ordinal()]) == 1) {
            boolean hiddenByKnox = navBarEvents.getHiddenByKnox();
            LogTagBuildersKt.info(this, "ON_UPDATE_TASKBAR_VIS_BY_KNOX " + hiddenByKnox);
            if (this._isHiddenByKnox.getValue().booleanValue() != hiddenByKnox) {
                this._isHiddenByKnox.setValue(Boolean.valueOf(hiddenByKnox));
            }
        }
    }

    private final boolean isDefaultHome() {
        return RoleManagerWrapper.INSTANCE.isDefaultHome(this.applicationContext);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isEnteringStandAloneMode(ClassicDexModeHelper.Mode mode) {
        return (mode instanceof ClassicDexModeHelper.Mode.ENTERING) && (((ClassicDexModeHelper.Mode.ENTERING) mode).getTargetMode() instanceof ClassicDexModeHelper.Mode.STANDALONE);
    }

    private final boolean isFloatingTaskbarShowing() {
        return this._isFloatingTaskbar.getValue().booleanValue() && this._touchRegionHeight.getValue().intValue() == 0 && this.taskbarVisibilityController.getTaskState().getValue().intValue() == 1;
    }

    private final boolean isHome() {
        WeakReference<Activity> activity;
        Activity activity2;
        if (this.taskbarVisibilityController.getTaskState().getValue().intValue() != 0) {
            return false;
        }
        HoneySystemController.HoneyActivityData activityData = this.honeySystemController.getActivityData();
        return (activityData == null || (activity = activityData.getActivity()) == null || (activity2 = activity.get()) == null) ? false : activity2.semIsResumed();
    }

    private final boolean isUnnecessaryTouchRegion() {
        if (this.taskbarVisibilityController.getTaskState().getValue().intValue() == 0 && ((this._isGesture || Rune.Companion.getHARD_KEY_MODEL()) && !this.imeShowing)) {
            return true;
        }
        Configuration configuration = this.config;
        return configuration != null && configuration.semDisplayDeviceType == 5;
    }

    private final void migrateSharedPref() {
        SharedPreferences sharedPreferences = this.applicationContext.getSharedPreferences(TaskbarUtil.TASKBAR_LEGACY_SHARD_PREFS, 0);
        if (sharedPreferences.getAll().isEmpty()) {
            return;
        }
        SharedPreferences sharedPreferences2 = this.applicationContext.getSharedPreferences("com.sec.android.app.launcher.prefs", 0);
        if (sharedPreferences2.getBoolean(TaskbarUtil.PREFS_TASK_BAR_MIGRATION_ALREADY_DONE, false)) {
            return;
        }
        LogTagBuildersKt.info(this, "migrateSharedPref()");
        SharedPreferences.Editor editorEdit = sharedPreferences.edit();
        SharedPreferences.Editor editorEdit2 = sharedPreferences2.edit();
        for (String str : a.P(TaskbarUtil.PREFS_IS_TASK_BAR_TIPS_SHOWN, TaskbarUtil.PREFS_IS_TASK_BAR_HIDE_TIPS_SHOWN, TaskbarUtil.PREFS_IS_TASK_BAR_STASH_TIPS_SHOWN, TaskbarUtil.PREFS_IS_TASK_BAR_RECENT_TIPS_SHOWN)) {
            if (sharedPreferences.contains(str) && !sharedPreferences2.contains(str)) {
                editorEdit2.putBoolean(str, sharedPreferences.getBoolean(str, false));
                editorEdit.remove(str);
            }
        }
        for (String str2 : a.P(TaskbarUtil.PREFS_ENTER_APP_COUNT, TaskbarUtil.PREFS_TASK_BAR_RECENT_CLICK_COUNT, TaskbarUtil.PREFS_TASK_BAR_RECENT_MAX_COUNT)) {
            if (sharedPreferences.contains(str2) && !sharedPreferences2.contains(str2)) {
                editorEdit2.putInt(str2, sharedPreferences.getInt(str2, k.d(str2, TaskbarUtil.PREFS_TASK_BAR_RECENT_MAX_COUNT) ? 2 : 0));
                editorEdit.remove(str2);
            }
        }
        editorEdit2.putBoolean(TaskbarUtil.PREFS_TASK_BAR_MIGRATION_ALREADY_DONE, true);
        editorEdit2.commit();
        editorEdit.apply();
    }

    private final void removeToWindow(View view) {
        if (view != null) {
            try {
                getWindowManager().removeView(this.taskbarWindowView);
                LogTagBuildersKt.info(this, "removeToWindow() removed " + hashCode() + " " + view);
                if (this.combinedDexInfo.isDockedTaskbar().getValue().booleanValue()) {
                    return;
                }
                try {
                    ViewTreeObserverWrapper.removeOnComputeInsetsListener(this.taskbarInsetsComputer);
                } catch (IllegalStateException e3) {
                    LogTagBuildersKt.warn(this, e3.toString());
                }
            } catch (IllegalArgumentException unused) {
                LogTagBuildersKt.warn(this, "view not found");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void removeView() {
        ViewGroup viewGroup = this.taskbarWindowView;
        if (viewGroup != null) {
            removeToWindow(viewGroup);
            this.windowContext.unregisterComponentCallbacks(this.componentCallback);
            Honey honey = this.taskbarPot;
            if (honey != null) {
                honey.onDestroy();
            }
            this.taskbarPot = null;
            this.taskbarWindowView = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void setWindowSlippery(WindowManager.LayoutParams layoutParams, boolean z2, int i6) {
        int i10 = (z2 && i6 == 0) ? layoutParams.flags & (-536870913) : layoutParams.flags | 536870912;
        layoutParams.flags = i10;
        LogTagBuildersKt.info(this, "setWindowSlippery() isSlippery=" + ((i10 & 536870912) != 0) + " flag=" + i10);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean shouldDestroyTaskbarOnFold() {
        Integer num;
        Integer num2;
        Integer num3;
        GlobalSettingsDataSource globalSettingsDataSource = this.globalSettingsDataSource;
        GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
        Integer num4 = (Integer) globalSettingsDataSource.get(globalSettingKeys.getTASK_BAR_ENABLED()).getValue();
        boolean z2 = true;
        if ((num4 == null || num4.intValue() != 0) && (((num = (Integer) globalSettingsDataSource.get(globalSettingKeys.getULTRA_POWER_SAVING_MODE()).getValue()) == null || num.intValue() != 1) && (((num2 = (Integer) globalSettingsDataSource.get(globalSettingKeys.getMINIMAL_BATTERY_USE()).getValue()) == null || num2.intValue() != 1) && (((num3 = (Integer) globalSettingsDataSource.get(globalSettingKeys.getEASY_MODE_SWITCH()).getValue()) == null || num3.intValue() != 0) && !ActivityManagerWrapper.getInstance().isLockToAppActive() && !this._isHiddenByKnox.getValue().booleanValue() && RoleManagerWrapper.INSTANCE.isDefaultHome(this.windowContext))))) {
            z2 = false;
        }
        LogTagBuildersKt.info(this, "shouldDestroyTaskbarOnFold(): " + z2);
        return z2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void taskbarInsetsComputer$lambda$1(TaskbarControllerImpl taskbarControllerImpl, ViewTreeObserverWrapper.InsetsInfo insetsInfo) {
        k.m(taskbarControllerImpl, "this$0");
        Region region = insetsInfo.touchableRegion;
        k.l(region, "touchableRegion");
        taskbarControllerImpl.updateTouchRect(region);
        insetsInfo.setTouchableInsets(3);
    }

    private final void updateTouchRect(Region region) {
        region.setEmpty();
        if (isFloatingTaskbarShowing() && Rune.Companion.getHOME_SUPPORT_FLOATING_TASKBAR()) {
            View taskbarContainer = getTaskbarContainer();
            if (taskbarContainer != null) {
                addRect(region, taskbarContainer.getLeft(), taskbarContainer.getBottom() - taskbarContainer.getMeasuredHeight(), taskbarContainer.getRight(), taskbarContainer.getBottom());
                return;
            }
            return;
        }
        ViewGroup viewGroup = this.taskbarWindowView;
        if (viewGroup != null) {
            if (!isUnnecessaryTouchRegion()) {
                if (!isHome() || this._isGesture || (this.imeShowing && Rune.Companion.getHARD_KEY_MODEL())) {
                    addRect(region, viewGroup.getLeft(), viewGroup.getBottom() - getTouchHeight(), viewGroup.getRight(), viewGroup.getBottom());
                    return;
                }
                int naviButtonWidth = getNaviButtonWidth(viewGroup.getWidth());
                addRect(region, viewGroup.getLeft(), viewGroup.getBottom() - getTouchHeight(), viewGroup.getLeft() + naviButtonWidth, viewGroup.getBottom());
                addRect(region, viewGroup.getRight() - naviButtonWidth, viewGroup.getBottom() - getTouchHeight(), viewGroup.getRight(), viewGroup.getBottom());
                return;
            }
            if (this._isGesture || !Rune.Companion.getHARD_KEY_MODEL()) {
                addRect(region, viewGroup.getLeft(), viewGroup.getBottom(), viewGroup.getRight(), viewGroup.getBottom());
                return;
            }
            View leftContextualContainer = getLeftContextualContainer();
            int width = leftContextualContainer != null ? leftContextualContainer.getWidth() : 0;
            View rightContextualContainer = getRightContextualContainer();
            int width2 = rightContextualContainer != null ? rightContextualContainer.getWidth() : 0;
            int touchHeight = getTouchHeight();
            addRect(region, viewGroup.getLeft(), viewGroup.getBottom() - touchHeight, viewGroup.getLeft() + width, viewGroup.getBottom());
            addRect(region, viewGroup.getRight() - width2, viewGroup.getBottom() - touchHeight, viewGroup.getRight(), viewGroup.getBottom());
        }
    }

    @Override // com.honeyspace.common.ui.taskbar.TaskbarController
    public void destroy() {
        LogTagBuildersKt.info(this, "taskbar destroy " + hashCode());
        Job job = this.taskbarCreateJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        removeView();
        this.taskbarVisibilityController.destroy();
    }

    @Override // com.honeyspace.common.ui.taskbar.TaskbarController
    public void extendTaskbarHeight(boolean z2, int i6) {
        this.taskbarInsetController.extendTaskbarHeight(z2, i6);
    }

    public final HoneySpaceManager getHoneySpaceManager() {
        HoneySpaceManager honeySpaceManager = this.honeySpaceManager;
        if (honeySpaceManager != null) {
            return honeySpaceManager;
        }
        k.Z("honeySpaceManager");
        throw null;
    }

    @Override // com.honeyspace.common.ui.taskbar.TaskbarController
    public boolean getSearcleAvailable() {
        return this.taskbarUtil.getSearcleAvailable().getValue().booleanValue();
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final ViewGroup getView() {
        return this.taskbarWindowView;
    }

    @Override // com.honeyspace.common.ui.taskbar.TaskbarController
    public void initialize() {
        if (Rune.Companion.getHOME_SUPPORT_TASKBAR()) {
            LogTagBuildersKt.info(this, "taskbar initialize " + hashCode());
            migrateSharedPref();
            Job job = this.taskbarCreateJob;
            if (job != null) {
                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
            }
            this.taskbarCreateJob = FlowKt.launchIn(FlowKt.flowOn(FlowKt.onEach(FlowKt.distinctUntilChanged(this.taskbarStyleInfo, C03131.INSTANCE), new C03142(null)), this.mainDispatcher), this.honeySpaceScope);
            this.taskbarVisibilityController.init();
        }
    }

    @Override // com.honeyspace.common.ui.taskbar.TaskbarController
    public boolean isStashTipsShowing() {
        return this.taskbarStashTips.isShowing();
    }

    @Override // com.honeyspace.common.ui.taskbar.TaskbarController
    public void moveHintDistance(int i6, int i10, int i11, int i12) {
        BuildersKt__Builders_commonKt.launch$default(this.honeySpaceScope, null, null, new C03151(i6, i10, i11, i12, null), 3, null);
    }

    @Override // com.honeyspace.common.ui.taskbar.TaskbarController
    public boolean needUnStash() {
        return Rune.Companion.getHOME_SUPPORT_TASKBAR() && get_isStash() && this.taskbarVisibilityController.getTaskState().getValue().intValue() == 1;
    }

    @Override // com.honeyspace.common.ui.taskbar.TaskbarController
    public void onIMEWindowStatusChanged(long j10, int i6, int i10) {
        this.imeShowing = this.taskbarUtil.canShowIMESwitcher(j10, i6, i10);
        this.taskbarInsetController.onIMEWindowStatusChanged(j10, i6, i10);
    }

    @Override // com.honeyspace.common.ui.taskbar.TaskbarController
    public void resetHintVI() {
        BuildersKt__Builders_commonKt.launch$default(this.honeySpaceScope, null, null, new C03161(null), 3, null);
    }

    public final void setHoneySpaceManager(HoneySpaceManager honeySpaceManager) {
        k.m(honeySpaceManager, "<set-?>");
        this.honeySpaceManager = honeySpaceManager;
    }

    @Override // com.honeyspace.common.ui.taskbar.TaskbarController
    public void taskbarPerformed() {
        LogTagBuildersKt.info(this, "onTaskbarPerformed");
        this.applicationContext.sendBroadcast(new Intent(ACTION_TASKBAR_PERFORMED), PERMISSION_TASKBAR_PERFORMED);
    }

    @Override // com.honeyspace.common.ui.taskbar.TaskbarController
    public void unStash() {
        get_sharedPreferences().edit().putBoolean(TASKBAR_STASH_PREFERENCES_KEY, false).apply();
    }

    @Override // com.honeyspace.common.ui.taskbar.TaskbarController
    public void updateFloatingGestureProgress(float f10) {
        this._floatingGestureProgress.setValue(Float.valueOf(f10));
    }

    @Override // com.honeyspace.common.ui.taskbar.TaskbarController
    public void updateTaskbarAvailable(boolean z2) {
        this._taskbarAvailable.setValue(Boolean.valueOf(z2));
    }

    @Override // com.honeyspace.common.ui.taskbar.TaskbarController
    public void updateTaskbarState(int i6, boolean z2) {
        LogTagBuildersKt.info(this, "updateTaskbarState() : isShowing:" + z2 + " height:" + i6);
        if (this.taskbarWindowView != null) {
            this.layoutParams.height = i6;
            this.taskbarInsetController.update();
        }
        if (z2 || this.taskbarVisibilityController.getTaskState().getValue().intValue() == 0) {
            this._touchRegionHeight.setValue(0);
        } else {
            this._touchRegionHeight.setValue(Integer.valueOf(i6));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final TaskbarStyleInfo getTaskbarStyleInfo(boolean z2, boolean z3, boolean z9) {
        TaskbarStyle taskbarStyle;
        boolean z10 = (z2 || z3) && !z9;
        if (z3) {
            taskbarStyle = TaskbarStyle.DOCKED_TASKBAR;
        } else {
            taskbarStyle = TaskbarStyle.DEFAULT_TASKBAR;
        }
        return new TaskbarStyleInfo(z10, taskbarStyle, isDefaultHome());
    }
}
