package com.honeyspace.gesture.utils;

import android.app.ActivityOptions;
import android.graphics.Rect;
import android.graphics.RectF;
import android.view.View;
import com.android.systemui.shared.launcher.ActivityOptionsCompat;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.transition.ShellTransition;
import com.honeyspace.ui.common.taskScene.SceneStateInfo;
import com.honeyspace.ui.common.taskScene.TaskSceneView;
import com.honeyspace.ui.common.util.SplitBounds;
import gi.k;
import h8.y2;
import java.util.ArrayList;
import java.util.List;
import javax.inject.Inject;
import javax.inject.Provider;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import mm.d;
import mm.n;
import um.a;
import um.c;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class LaunchTaskHelper implements LogTag {
    private final d honeySpaceManagerContainer$delegate;
    private Provider<y2> honeySpaceManagerContainerProvider;
    private final d honeySystemController$delegate;
    private final CoroutineDispatcher mainDispatcher;
    private final String tag;
    private final CoroutineDispatcher transitionDispatcher;

    /* JADX INFO: renamed from: com.honeyspace.gesture.utils.LaunchTaskHelper$launchSingleTask$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.utils.LaunchTaskHelper$launchSingleTask$1", f = "LaunchTaskHelper.kt", i = {}, l = {116}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ a $finishCallback;
        final /* synthetic */ ActivityOptions $options;
        final /* synthetic */ Task $task;
        int label;

        /* JADX INFO: renamed from: com.honeyspace.gesture.utils.LaunchTaskHelper$launchSingleTask$1$1, reason: invalid class name and collision with other inner class name */
        @DebugMetadata(c = "com.honeyspace.gesture.utils.LaunchTaskHelper$launchSingleTask$1$1", f = "LaunchTaskHelper.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class C00421 extends SuspendLambda implements e {
            final /* synthetic */ a $finishCallback;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C00421(a aVar, Continuation<? super C00421> continuation) {
                super(2, continuation);
                this.$finishCallback = aVar;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new C00421(this.$finishCallback, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                this.$finishCallback.mo181invoke();
                return n.f17980a;
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((C00421) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(Task task, ActivityOptions activityOptions, a aVar, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$task = task;
            this.$options = activityOptions;
            this.$finishCallback = aVar;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return LaunchTaskHelper.this.new AnonymousClass1(this.$task, this.$options, this.$finishCallback, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                HoneySystemController honeySystemController = LaunchTaskHelper.this.getHoneySystemController();
                Task.TaskKey taskKey = this.$task.key;
                k.l(taskKey, "task.key");
                honeySystemController.startActivityFromRecents(taskKey, this.$options);
                CoroutineDispatcher coroutineDispatcher = LaunchTaskHelper.this.mainDispatcher;
                C00421 c00421 = new C00421(this.$finishCallback, null);
                this.label = 1;
                if (BuildersKt.withContext(coroutineDispatcher, c00421, this) == coroutine_suspended) {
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

    /* JADX INFO: renamed from: com.honeyspace.gesture.utils.LaunchTaskHelper$launchSplitTask$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.utils.LaunchTaskHelper$launchSplitTask$1", f = "LaunchTaskHelper.kt", i = {}, l = {129}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02111 extends SuspendLambda implements e {
        final /* synthetic */ a $finishCallback;
        final /* synthetic */ ShellTransition.TaskInfo $info;
        int label;

        /* JADX INFO: renamed from: com.honeyspace.gesture.utils.LaunchTaskHelper$launchSplitTask$1$1, reason: invalid class name and collision with other inner class name */
        @DebugMetadata(c = "com.honeyspace.gesture.utils.LaunchTaskHelper$launchSplitTask$1$1", f = "LaunchTaskHelper.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class C00431 extends SuspendLambda implements e {
            final /* synthetic */ a $finishCallback;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C00431(a aVar, Continuation<? super C00431> continuation) {
                super(2, continuation);
                this.$finishCallback = aVar;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new C00431(this.$finishCallback, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                this.$finishCallback.mo181invoke();
                return n.f17980a;
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((C00431) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02111(ShellTransition.TaskInfo taskInfo, a aVar, Continuation<? super C02111> continuation) {
            super(2, continuation);
            this.$info = taskInfo;
            this.$finishCallback = aVar;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return LaunchTaskHelper.this.new C02111(this.$info, this.$finishCallback, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                LaunchTaskHelper.this.getHoneySystemController().startSplitTask(this.$info);
                CoroutineDispatcher coroutineDispatcher = LaunchTaskHelper.this.mainDispatcher;
                C00431 c00431 = new C00431(this.$finishCallback, null);
                this.label = 1;
                if (BuildersKt.withContext(coroutineDispatcher, c00431, this) == coroutine_suspended) {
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
            return ((C02111) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.utils.LaunchTaskHelper$launchTask$1, reason: invalid class name and case insensitive filesystem */
    public static final class C02121 extends kotlin.jvm.internal.k implements a {
        public static final C02121 INSTANCE = new C02121();

        public C02121() {
            super(0);
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m97invoke() {
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m97invoke();
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.utils.LaunchTaskHelper$launchTask$2, reason: invalid class name */
    public static final class AnonymousClass2 extends kotlin.jvm.internal.k implements a {
        public static final AnonymousClass2 INSTANCE = new AnonymousClass2();

        public AnonymousClass2() {
            super(0);
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m98invoke() {
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m98invoke();
            return n.f17980a;
        }
    }

    @Inject
    public LaunchTaskHelper(CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, Provider<y2> provider) {
        k.m(coroutineDispatcher, "mainDispatcher");
        k.m(coroutineDispatcher2, "transitionDispatcher");
        k.m(provider, "honeySpaceManagerContainerProvider");
        this.mainDispatcher = coroutineDispatcher;
        this.transitionDispatcher = coroutineDispatcher2;
        this.honeySpaceManagerContainerProvider = provider;
        this.tag = "LaunchTaskHelper";
        this.honeySpaceManagerContainer$delegate = k.G(new LaunchTaskHelper$honeySpaceManagerContainer$2(this));
        this.honeySystemController$delegate = k.G(new LaunchTaskHelper$honeySystemController$2(this));
    }

    private final ShellTransition.TaskInfo getGestureQuickSwitchLaunchTaskInfo(TaskSceneView taskSceneView, float f10, List<Rect> list, List<Rect> list2, List<Rect> list3, a aVar) {
        ShellTransition.TaskInfo endCallBack = new ShellTransition.TaskInfo().setTargetView((View) taskSceneView).setType(ShellTransition.Type.TASK_LAUNCH).setAnimate(false).setTask(taskSceneView.getTasks()).setCornerRadius(f10).setProgressCallback((c) LaunchTaskHelper$getGestureQuickSwitchLaunchTaskInfo$taskInfo$1.INSTANCE).setThumbnailRect(list).setThumbnailInsets(list2).setSourceBounds(list3).setFreezeTaskList(true).setEndCallBack(aVar);
        if (taskSceneView.getTasks().size() == 1) {
            return endCallBack;
        }
        SplitBounds splitBounds = taskSceneView.getSplitBounds();
        return endCallBack.setSplitPosition(0).setSplitRatio(splitBounds.getSplitRatio()).setCellPosition(splitBounds.getCellPosition()).setCellRatio(splitBounds.getCellRatio()).setStackedVertically(splitBounds.getAppsStackedVertically());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final HoneySystemController getHoneySystemController() {
        return (HoneySystemController) this.honeySystemController$delegate.getValue();
    }

    private final void launchSingleTask(ShellTransition.TaskInfo taskInfo, a aVar) {
        Task task = taskInfo.getTasks().get(0);
        LogTagBuildersKt.info(this, "launchSingleTask from gesture : " + task.topActivity);
        ActivityOptions activityOptionsMakeShellTransitionOptions = getHoneySystemController().makeShellTransitionOptions(taskInfo);
        if (taskInfo.getFreezeTaskList()) {
            ActivityOptionsCompat.setFreezeRecentTasksList(activityOptionsMakeShellTransitionOptions);
        }
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(this.transitionDispatcher), null, null, new AnonymousClass1(task, activityOptionsMakeShellTransitionOptions, aVar, null), 3, null);
    }

    private final void launchSplitTask(ShellTransition.TaskInfo taskInfo, a aVar) {
        LogTagBuildersKt.info(this, "launchSplitTask from gesture : " + taskInfo.getTasks().size());
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(this.transitionDispatcher), null, null, new C02111(taskInfo, aVar, null), 3, null);
    }

    public final y2 getHoneySpaceManagerContainer() {
        Object value = this.honeySpaceManagerContainer$delegate.getValue();
        k.l(value, "<get-honeySpaceManagerContainer>(...)");
        return (y2) value;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void launchTask(TaskSceneView taskSceneView, a aVar) {
        k.m(taskSceneView, "taskSceneView");
        k.m(aVar, "finishCallback");
        SceneStateInfo sceneStateInfo = taskSceneView.getSceneStateInfo();
        float fFloatValue = ((Number) sceneStateInfo.getShrinkCornerRadius().mo181invoke()).floatValue();
        List<RectF> listSortToGroupTaskBy = LaunchTaskHelperKt.sortToGroupTaskBy(sceneStateInfo.getLaunchSrcBounds(), taskSceneView.getSplitBounds());
        ArrayList arrayList = new ArrayList(cn.n.u0(listSortToGroupTaskBy, 10));
        for (RectF rectF : listSortToGroupTaskBy) {
            View rootView = taskSceneView.getRootView();
            k.l(rootView, "taskSceneView.rootView");
            arrayList.add(LaunchTaskHelperKt.getAbsoluteRect(rectF, taskSceneView, rootView));
        }
        ShellTransition.TaskInfo gestureQuickSwitchLaunchTaskInfo = getGestureQuickSwitchLaunchTaskInfo(taskSceneView, fFloatValue, arrayList, LaunchTaskHelperKt.toRect(LaunchTaskHelperKt.sortToGroupTaskBy(sceneStateInfo.getLaunchClipInsets(), taskSceneView.getSplitBounds())), LaunchTaskHelperKt.toRect(LaunchTaskHelperKt.sortToGroupTaskBy(sceneStateInfo.getLaunchDestBounds(), taskSceneView.getSplitBounds())), aVar);
        if (gestureQuickSwitchLaunchTaskInfo.getTasks().size() == 1) {
            launchSingleTask(gestureQuickSwitchLaunchTaskInfo, C02121.INSTANCE);
        } else {
            launchSplitTask(gestureQuickSwitchLaunchTaskInfo, AnonymousClass2.INSTANCE);
        }
    }
}
