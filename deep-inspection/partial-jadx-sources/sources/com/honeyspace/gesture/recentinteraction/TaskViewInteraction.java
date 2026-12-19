package com.honeyspace.gesture.recentinteraction;

import android.content.Context;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.RectF;
import android.view.MotionEvent;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.gesture.overlaywindow.LeashOverlayWindowImpl;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySpaceManager;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.LeashTask;
import com.honeyspace.sdk.source.entity.ScreenshotTask;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.sdk.source.entity.TaskViewInfo;
import com.honeyspace.ui.common.util.GroupTask;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.SharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.n;
import um.a;
import um.c;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class TaskViewInteraction implements LogTag, TaskViewMoveListener {
    private static final SettingsKey<Integer> CENTER_RUNNING_TASK;
    public static final Companion Companion = new Companion(null);
    private static final String KEY_CENTER_RUNNING_TASK = "key_center_running_task";
    private static final String KEY_TASK_CHANGER_TOGGLE = "key_toggle_plugin";
    private static final SettingsKey<Integer> TASK_CHANGER_TOGGLE;
    private final MutableSharedFlow<Float> _homeFadeOutProgress;
    private boolean _isAnimatingToRecents;
    private final MutableSharedFlow<List<Integer>> _screenShotTask;
    private final MutableStateFlow<LeashTask> _topPosition;
    private a cancelTimeoutRecentEnteringAnimCallback;
    private final MutableStateFlow<Integer> centerMostTaskAppearance;
    private final MutableStateFlow<Integer> centerMostTaskId;
    private final Context context;
    private final CoroutineDispatcher dispatcher;
    private MotionEvent downMotionEvent;
    private final GlobalSettingsDataSource globalSettingsDataSource;
    private a hideLeashOverlayTargetCallback;
    private final SharedFlow<Float> homeFadeProgress;
    private a homeStartCallback;
    private final LeashOverlayWindowImpl leashOverlayWindow;
    private a recentsAnimationFinishCallback;
    private final CoroutineScope scope;
    private final SharedFlow<List<Integer>> screenShotTask;
    private c sendRecentsPreloadThumbnailDataCallback;
    private final String tag;
    private final SharedFlow<LeashTask> topPosition;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final SettingsKey<Integer> getTASK_CHANGER_TOGGLE() {
            return TaskViewInteraction.TASK_CHANGER_TOGGLE;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentinteraction.TaskViewInteraction$homeFadeOutProgress$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.recentinteraction.TaskViewInteraction$homeFadeOutProgress$1", f = "TaskViewInteraction.kt", i = {}, l = {158}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ float $progress;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(float f10, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$progress = f10;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskViewInteraction.this.new AnonymousClass1(this.$progress, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow mutableSharedFlow = TaskViewInteraction.this._homeFadeOutProgress;
                Float fBoxFloat = Boxing.boxFloat(this.$progress);
                this.label = 1;
                if (mutableSharedFlow.emit(fBoxFloat, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentinteraction.TaskViewInteraction$onCenterMostTaskViewChanged$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.recentinteraction.TaskViewInteraction$onCenterMostTaskViewChanged$1", f = "TaskViewInteraction.kt", i = {}, l = {240, 241}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01821 extends SuspendLambda implements e {
        final /* synthetic */ int $appearance;
        final /* synthetic */ int $taskId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01821(int i6, int i10, Continuation<? super C01821> continuation) {
            super(2, continuation);
            this.$taskId = i6;
            this.$appearance = i10;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskViewInteraction.this.new C01821(this.$taskId, this.$appearance, continuation);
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
            LogTagBuildersKt.info(TaskViewInteraction.this, "CenterMostTask:  " + this.$taskId + ", " + this.$appearance);
            MutableStateFlow<Integer> centerMostTaskId = TaskViewInteraction.this.getCenterMostTaskId();
            Integer numBoxInt = Boxing.boxInt(this.$taskId);
            this.label = 1;
            if (centerMostTaskId.emit(numBoxInt, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            MutableStateFlow<Integer> centerMostTaskAppearance = TaskViewInteraction.this.getCenterMostTaskAppearance();
            Integer numBoxInt2 = Boxing.boxInt(this.$appearance);
            this.label = 2;
            if (centerMostTaskAppearance.emit(numBoxInt2, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01821) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentinteraction.TaskViewInteraction$onLeashTaskMove$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.recentinteraction.TaskViewInteraction$onLeashTaskMove$1", f = "TaskViewInteraction.kt", i = {}, l = {233}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01831 extends SuspendLambda implements e {
        final /* synthetic */ LeashTask $leashTask;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01831(LeashTask leashTask, Continuation<? super C01831> continuation) {
            super(2, continuation);
            this.$leashTask = leashTask;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskViewInteraction.this.new C01831(this.$leashTask, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                LogTagBuildersKt.info(TaskViewInteraction.this, "recents taskPosition " + this.$leashTask.getTargetRect());
                MutableStateFlow mutableStateFlow = TaskViewInteraction.this._topPosition;
                LeashTask leashTask = this.$leashTask;
                this.label = 1;
                if (mutableStateFlow.emit(leashTask, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01831) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentinteraction.TaskViewInteraction$screenshotTaskToRecents$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.recentinteraction.TaskViewInteraction$screenshotTaskToRecents$1", f = "TaskViewInteraction.kt", i = {}, l = {186}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01841 extends SuspendLambda implements e {
        final /* synthetic */ List<Task> $tasks;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01841(List<Task> list, Continuation<? super C01841> continuation) {
            super(2, continuation);
            this.$tasks = list;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskViewInteraction.this.new C01841(this.$tasks, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow mutableSharedFlow = TaskViewInteraction.this._screenShotTask;
                List<Task> list = this.$tasks;
                ArrayList arrayList = new ArrayList();
                Iterator<T> it = list.iterator();
                while (it.hasNext()) {
                    arrayList.add(Boxing.boxInt(((Task) it.next()).key.f4893id));
                }
                this.label = 1;
                if (mutableSharedFlow.emit(arrayList, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01841) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentinteraction.TaskViewInteraction$setRunningTaskInfo$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.recentinteraction.TaskViewInteraction$setRunningTaskInfo$1", f = "TaskViewInteraction.kt", i = {}, l = {218}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01851 extends SuspendLambda implements e {
        final /* synthetic */ int $runningTaskId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01851(int i6, Continuation<? super C01851> continuation) {
            super(2, continuation);
            this.$runningTaskId = i6;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskViewInteraction.this.new C01851(this.$runningTaskId, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableStateFlow state = HoneySharedDataKt.getState(TaskViewInteraction.this.getHoneySpaceManager().getHoneySharedData(), "RunningTaskId");
                if (state != null) {
                    Integer numBoxInt = Boxing.boxInt(this.$runningTaskId);
                    this.label = 1;
                    if (state.emit(numBoxInt, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01851) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    static {
        SettingsKey.Type type = SettingsKey.Type.SECURE;
        SettingsKey.Data data = SettingsKey.Data.INT;
        TASK_CHANGER_TOGGLE = new SettingsKey<>(type, KEY_TASK_CHANGER_TOGGLE, data, 0);
        CENTER_RUNNING_TASK = new SettingsKey<>(type, KEY_CENTER_RUNNING_TASK, data, 0);
    }

    @Inject
    public TaskViewInteraction(@ApplicationContext Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, LeashOverlayWindowImpl leashOverlayWindowImpl, GlobalSettingsDataSource globalSettingsDataSource) {
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "dispatcher");
        k.m(leashOverlayWindowImpl, "leashOverlayWindow");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        this.context = context;
        this.scope = coroutineScope;
        this.dispatcher = coroutineDispatcher;
        this.leashOverlayWindow = leashOverlayWindowImpl;
        this.globalSettingsDataSource = globalSettingsDataSource;
        this.tag = "TaskViewInteraction";
        MutableStateFlow<LeashTask> MutableStateFlow = StateFlowKt.MutableStateFlow(new LeashTask(null, 0.0f, new Rect(), 0.0f, 0.0f, false, 32, null));
        this._topPosition = MutableStateFlow;
        this.topPosition = FlowKt.asSharedFlow(MutableStateFlow);
        MutableSharedFlow<List<Integer>> mutableSharedFlowMutableSharedFlow$default = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this._screenShotTask = mutableSharedFlowMutableSharedFlow$default;
        this.screenShotTask = FlowKt.asSharedFlow(mutableSharedFlowMutableSharedFlow$default);
        MutableSharedFlow<Float> mutableSharedFlowMutableSharedFlow$default2 = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this._homeFadeOutProgress = mutableSharedFlowMutableSharedFlow$default2;
        this.homeFadeProgress = FlowKt.asSharedFlow(mutableSharedFlowMutableSharedFlow$default2);
        this.centerMostTaskId = StateFlowKt.MutableStateFlow(-1);
        this.centerMostTaskAppearance = StateFlowKt.MutableStateFlow(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final HoneySpaceManager getHoneySpaceManager() {
        return HoneySpaceUtility.DefaultImpls.getHoneySpaceManager$default(((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.context), SingletonEntryPoint.class)).getHoneySpaceUtility(), 0, 1, null);
    }

    private final PreferenceDataSource getPreferenceDataSource() {
        return HoneySpaceUtility.DefaultImpls.getPreferenceDataSource$default(((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.context), SingletonEntryPoint.class)).getHoneySpaceUtility(), 0, 1, null);
    }

    public final void addGestureTaskOverlay() {
        this.leashOverlayWindow.addGestureTaskOverlay();
    }

    public final void appearTaskListWithoutAnimation() {
        this.leashOverlayWindow.appearTaskList(false);
    }

    public final boolean bindGestureTaskListView(Point point, List<GroupTask> list, RectF rectF, MotionEvent motionEvent, int i6, boolean z2, boolean z3, boolean z9, LeashSizeCalculator leashSizeCalculator) {
        Integer num;
        Integer num2;
        k.m(point, "displaySize");
        k.m(list, "taskList");
        k.m(rectF, "fromLeashRect");
        k.m(leashSizeCalculator, "leashSizeCalculator");
        boolean z10 = (getPreferenceDataSource().getHomeUp().getEnabled().getValue().getEnabled() && (num2 = (Integer) this.globalSettingsDataSource.get(TASK_CHANGER_TOGGLE).getValue()) != null && num2.intValue() == 1) && (num = (Integer) this.globalSettingsDataSource.get(CENTER_RUNNING_TASK).getValue()) != null && num.intValue() == 1;
        this._topPosition.setValue(new LeashTask(null, 0.0f, new Rect(), 0.0f, 0.0f, false, 32, null));
        this.leashOverlayWindow.createAndAddGestureView(point, i6, rectF, z2, z3, z9, list, this, z10, motionEvent, leashSizeCalculator);
        MotionEvent motionEvent2 = this.downMotionEvent;
        if (motionEvent2 != null) {
            this.leashOverlayWindow.sendActionDownTouchEvent(motionEvent2);
            this.downMotionEvent = null;
        }
        return z10;
    }

    public final void disappearTaskListWithAnimation() {
        this.leashOverlayWindow.disappearTaskListWithAnimation();
    }

    public final MutableStateFlow<Integer> getCenterMostTaskAppearance() {
        return this.centerMostTaskAppearance;
    }

    public final MutableStateFlow<Integer> getCenterMostTaskId() {
        return this.centerMostTaskId;
    }

    public final SharedFlow<Float> getHomeFadeProgress() {
        return this.homeFadeProgress;
    }

    public final SharedFlow<List<Integer>> getScreenShotTask() {
        return this.screenShotTask;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final int getTargetTaskRecyclerViewAdapterPosition() {
        return this.leashOverlayWindow.getTargetTaskRecyclerViewPosition();
    }

    public final SharedFlow<LeashTask> getTopPosition() {
        return this.topPosition;
    }

    @Override // com.honeyspace.gesture.recentinteraction.TaskViewMoveListener
    public void gotoHome() {
        LogTagBuildersKt.info(this, "gotoHome");
        a aVar = this.homeStartCallback;
        if (aVar != null) {
            aVar.mo181invoke();
        }
    }

    @Override // com.honeyspace.gesture.recentinteraction.TaskViewMoveListener
    public void hideLeashOverlayTarget() {
        a aVar = this.hideLeashOverlayTargetCallback;
        if (aVar != null) {
            aVar.mo181invoke();
        }
    }

    @Override // com.honeyspace.gesture.recentinteraction.TaskViewMoveListener
    public void homeFadeOutProgress(float f10) {
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new AnonymousClass1(f10, null), 3, null);
    }

    public final boolean isAnimatingToRecents() {
        return this._isAnimatingToRecents;
    }

    public final boolean isBindOverlayWindow() {
        return this.leashOverlayWindow.isCreatedGestureView();
    }

    public final boolean isContentsAppeared() {
        return this.leashOverlayWindow.isContentsAppeared();
    }

    public final boolean isContentsAppearedFromHome() {
        return this.leashOverlayWindow.isCreatedFromHome();
    }

    @Override // com.honeyspace.gesture.recentinteraction.TaskViewMoveListener
    public void onCenterMostTaskViewChanged(int i6, int i10) {
        BuildersKt__Builders_commonKt.launch$default(this.scope, Dispatchers.getDefault(), null, new C01821(i6, i10, null), 2, null);
    }

    @Override // com.honeyspace.gesture.recentinteraction.TaskViewMoveListener
    public void onFinishAnimatingToRecents() {
        this._isAnimatingToRecents = false;
    }

    @Override // com.honeyspace.gesture.recentinteraction.TaskViewMoveListener
    public void onLeashTaskMove(LeashTask leashTask) {
        k.m(leashTask, "leashTask");
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.dispatcher, null, new C01831(leashTask, null), 2, null);
    }

    public final void onMove(MotionEvent motionEvent, Rect rect, boolean z2) {
        k.m(motionEvent, "motionEvent");
        k.m(rect, "topDrawnRect");
        this.leashOverlayWindow.move(motionEvent, rect, z2);
    }

    @Override // com.honeyspace.gesture.recentinteraction.TaskViewMoveListener
    public void onStartAnimatingToRecents() {
        a aVar = this.cancelTimeoutRecentEnteringAnimCallback;
        if (aVar != null) {
            aVar.mo181invoke();
        }
    }

    public final void removeDownMotionEvent() {
        this.downMotionEvent = null;
    }

    @Override // com.honeyspace.gesture.recentinteraction.TaskViewMoveListener
    public void removeOverlayWindow() {
        this.centerMostTaskId.setValue(-1);
        this.leashOverlayWindow.removeOverlayWindow();
    }

    @Override // com.honeyspace.gesture.recentinteraction.TaskViewMoveListener
    public void requestFinishRecentsAnimation() {
        LogTagBuildersKt.info(this, "requestFinishRecentsAnimation. Shared runningTaskId will reset.");
        a aVar = this.recentsAnimationFinishCallback;
        if (aVar != null) {
            aVar.mo181invoke();
        }
    }

    @Override // com.honeyspace.gesture.recentinteraction.TaskViewMoveListener
    public void screenshotTaskToRecents(List<Task> list) {
        k.m(list, "tasks");
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C01841(list, null), 3, null);
    }

    public final void sendActionDownTouchEvent(MotionEvent motionEvent) {
        k.m(motionEvent, "motionEvent");
        this.downMotionEvent = motionEvent;
        this.leashOverlayWindow.sendActionDownTouchEvent(motionEvent);
    }

    @Override // com.honeyspace.gesture.recentinteraction.TaskViewMoveListener
    public void sendPreloadThumbnailDataToRecent(ScreenshotTask screenshotTask) {
        k.m(screenshotTask, "thumbnailData");
        c cVar = this.sendRecentsPreloadThumbnailDataCallback;
        if (cVar != null) {
            cVar.invoke(screenshotTask);
        }
    }

    public final void setCancelTimeoutRecentEnteringAnimCallback(a aVar) {
        k.m(aVar, "callback");
        this.cancelTimeoutRecentEnteringAnimCallback = aVar;
    }

    @Override // com.honeyspace.gesture.recentinteraction.TaskViewMoveListener
    public void setHideLeashOverlayTargetCallback(a aVar) {
        k.m(aVar, "callback");
        this.hideLeashOverlayTargetCallback = aVar;
    }

    public final void setHomeStartCallback(a aVar) {
        k.m(aVar, "callback");
        this.homeStartCallback = aVar;
    }

    public final void setRecentAnimFinishCallback(a aVar) {
        k.m(aVar, "callback");
        this.recentsAnimationFinishCallback = aVar;
    }

    public final void setRecentsPreloadThumbnailDataCallback(c cVar) {
        k.m(cVar, "recentPreloadThumbnailDataCallback");
        this.sendRecentsPreloadThumbnailDataCallback = cVar;
    }

    public final void setRunningTaskInfo(int i6) {
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.dispatcher, null, new C01851(i6, null), 2, null);
    }

    public final void startQuickSwitchLaunchTask(float f10, MotionEvent motionEvent) {
        k.m(motionEvent, "motionEvent");
        this.leashOverlayWindow.onStartQuickSwitchLaunchTask(f10, motionEvent);
    }

    public final void startQuickSwitchWithThreeFinger(boolean z2) {
        this.leashOverlayWindow.onStartQuickSwitchWithThreeFinger(z2);
    }

    public final void startRecentEnterAnimation(TaskViewInfo taskViewInfo) {
        k.m(taskViewInfo, "taskViewInfo");
        LogTagBuildersKt.info(this, "startRecentEnterAnimation " + taskViewInfo);
        this._isAnimatingToRecents = true;
        this.leashOverlayWindow.animateToRecentViewPositions(taskViewInfo);
    }
}
