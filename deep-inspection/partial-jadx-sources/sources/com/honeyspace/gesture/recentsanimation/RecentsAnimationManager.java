package com.honeyspace.gesture.recentsanimation;

import android.animation.ValueAnimator;
import android.app.ActivityManager;
import android.app.PictureInPictureParams;
import android.app.WindowConfiguration;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Matrix;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.SystemClock;
import android.os.Trace;
import android.view.Display;
import android.view.RemoteAnimationTarget;
import android.view.SurfaceControl;
import android.view.View;
import android.window.PictureInPictureSurfaceTransaction;
import com.android.systemui.shared.recents.model.ThumbnailData;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.android.systemui.shared.system.QuickStepContract;
import com.android.systemui.shared.system.RecentsAnimationControllerCompat;
import com.honeyspace.common.boost.DvfsManager;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.common.utils.UserUnlockSource;
import com.honeyspace.gesture.datasource.PipSource;
import com.honeyspace.gesture.inputconsumer.InputConsumerProxy;
import com.honeyspace.gesture.usecase.TopTaskUseCase;
import com.honeyspace.gesture.utils.MultiStateCallback;
import com.honeyspace.gesture.utils.RoleComponentObserver;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.source.entity.LeashTask;
import com.honeyspace.sdk.transition.RecentsAnimation;
import com.honeyspace.transition.anim.WallpaperAnimator;
import com.honeyspace.transition.delegate.TopTasksDrawManager;
import com.honeyspace.transition.remote.RemoteAnimationTargets;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CancellationException;
import java.util.function.Consumer;
import javax.inject.Inject;
import javax.inject.Provider;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.n;
import nm.j;
import nm.l;
import nm.m;
import nm.u;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class RecentsAnimationManager implements RecentsAnimationAction, RecentsAnimation, LogTag {
    public static final Companion Companion = new Companion(null);
    private static final float HOME_FIXED_ORIENT_ENTER_WALLPAPER_SPEED_DELTA = 0.01f;
    private static final float INFER_HOTSEAT_Y_POSITION = 0.88f;
    private static final long RECENT_ENTER_BLUR_OFF_DURATION_MS = 250;
    private static final float RECENT_ENTER_WALLPAPER_SPEED_DELTA = 0.04f;
    private static final float TASKVIEW_POSITION_FROM_BOTTOM = 0.4f;
    private static final float UPDATE_SYSUI_FLAGS_THRESHOLD = 0.85f;
    private final MutableStateFlow<Boolean> _swipeUpThresholdPassed;
    private final BackgroundUtils backgroundUtils;
    private Bitmap capturedWallpaper;
    private final Context context;
    private final CoroutineDispatcher defaultDispatcher;
    public Point displaySize;
    private final DvfsManager dvfsManager;
    private GestureEndTarget endTarget;
    private float finalCornerRadius;
    private RectF finalDrawPosition;
    private final InputConsumerProxy inputConsumerProxy;
    private LeashUpdater leashUpdater;
    private final CoroutineDispatcher mainDispatcher;
    private List<um.a> onCancelCallbacks;
    private List<um.a> onFinishCallbacks;
    private List<um.a> onRecentStartedCallbacks;
    private List<e> onScreenshotFinishCallbacks;
    private List<um.c> onStartCallbacks;
    private List<um.a> onStartedCallbacks;

    @Inject
    public com.android.wm.shell.pip.d pip;
    private final PipSource pipSource;
    private final mm.d roleComponentObserver$delegate;

    @Inject
    public Provider<RoleComponentObserver> roleComponentObserverProvider;
    private final CoroutineScope scope;
    private Consumer<LeashUpdater> setWindowBoundsInsets;
    private GestureTransitionStartInfo startingInfo;
    public MultiStateCallback stateCallbacks;
    private final mm.d styler$delegate;
    private final StateFlow<Boolean> swipeUpThresholdPassed;
    private final String tag;
    private View targetView;
    private int taskId;
    private final Job thresholdJob;
    private final TopTaskUseCase topTaskUseCase;
    private um.c topTasksDrawCallback;
    private final CoroutineDispatcher transitionDispatcher;
    private final UserUnlockSource userUnlockSource;
    private final WallpaperAnimator wallpaperAnimator;
    private final mm.d windowBounds$delegate;
    private final mm.d windowContext$delegate;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentsanimation.RecentsAnimationManager$appearTaskListView$2, reason: invalid class name */
    public static final class AnonymousClass2 extends k implements um.a {
        public AnonymousClass2() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m77invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m77invoke() {
            RecentsAnimationManager.this.getStateCallbacks().setState(GestureState.Companion.getSTATE_APPEAR_TASKLISTVIEW());
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentsanimation.RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.recentsanimation.RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1", f = "RecentsAnimationManager.kt", i = {}, l = {1074}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        Object L$0;
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RecentsAnimationManager.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            RemoteAnimationTargets targets;
            RemoteAnimationTarget homeTarget;
            Rect rect;
            RemoteAnimationTargets targets2;
            RemoteAnimationTarget homeTarget2;
            Rect rect2;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                LeashUpdater leashUpdater = RecentsAnimationManager.this.leashUpdater;
                int width = (leashUpdater == null || (targets2 = leashUpdater.getTargets()) == null || (homeTarget2 = targets2.getHomeTarget()) == null || (rect2 = homeTarget2.localBounds) == null) ? RecentsAnimationManager.this.getWindowBounds().getWidth() : rect2.width();
                LeashUpdater leashUpdater2 = RecentsAnimationManager.this.leashUpdater;
                int height = (leashUpdater2 == null || (targets = leashUpdater2.getTargets()) == null || (homeTarget = targets.getHomeTarget()) == null || (rect = homeTarget.localBounds) == null) ? RecentsAnimationManager.this.getWindowBounds().getHeight() : rect.height();
                long jUptimeMillis = SystemClock.uptimeMillis();
                BackgroundUtils backgroundUtils = RecentsAnimationManager.this.backgroundUtils;
                Display display = RecentsAnimationManager.this.getContext().getDisplay();
                int displayId = display != null ? display.getDisplayId() : 0;
                RectF currentRectF = RecentsAnimationManager.this.wallpaperAnimator.getCurrentRectF();
                Rect rect3 = new Rect();
                currentRectF.roundOut(rect3);
                Display display2 = RecentsAnimationManager.this.getContext().getDisplay();
                Bitmap bitmapTakeScreenshot = backgroundUtils.takeScreenshot(displayId, 2013, true, rect3, width, height, false, display2 != null ? display2.getRotation() : 0, true);
                RecentsAnimationManager recentsAnimationManager = RecentsAnimationManager.this;
                LogTagBuildersKt.info(recentsAnimationManager, "captureWallpaper: " + (SystemClock.uptimeMillis() - jUptimeMillis));
                CoroutineDispatcher coroutineDispatcher = recentsAnimationManager.mainDispatcher;
                RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1$1$1 recentsAnimationManager$captureWallpaperWhenFixedOrientation$1$1$1 = new RecentsAnimationManager$captureWallpaperWhenFixedOrientation$1$1$1(recentsAnimationManager, bitmapTakeScreenshot, null);
                this.L$0 = bitmapTakeScreenshot;
                this.label = 1;
                if (BuildersKt.withContext(coroutineDispatcher, recentsAnimationManager$captureWallpaperWhenFixedOrientation$1$1$1, this) == coroutine_suspended) {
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

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentsanimation.RecentsAnimationManager$finishOnLockScreen$1, reason: invalid class name and case insensitive filesystem */
    public static final class C01861 extends k implements um.a {
        final /* synthetic */ boolean $isFling;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01861(boolean z2) {
            super(0);
            this.$isFling = z2;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m78invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m78invoke() {
            LogTagBuildersKt.info(RecentsAnimationManager.this, "finishOnLockScreen, runOnceOnEnd");
            if (!this.$isFling) {
                RecentsAnimationManager.this.finish();
                return;
            }
            RecentsAnimationManager.this.startHomeActivity();
            ActivityManagerWrapper.getInstance().cancelRecentsAnimation(false);
            RecentsAnimationManager.this.dvfsManager.releaseHomeGesture();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentsanimation.RecentsAnimationManager$invalidate$1, reason: invalid class name and case insensitive filesystem */
    public static final class C01871 extends k implements um.c {
        public static final C01871 INSTANCE = new C01871();

        public C01871() {
            super(1);
        }

        public final void invoke(RectF rectF) {
            gi.k.m(rectF, "it");
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((RectF) obj);
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentsanimation.RecentsAnimationManager$moveTask$1, reason: invalid class name and case insensitive filesystem */
    public static final class C01881 extends k implements um.c {
        final /* synthetic */ LeashInfo $leashInfo;
        final /* synthetic */ LeashTask $leashTask;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01881(LeashTask leashTask, LeashInfo leashInfo) {
            super(1);
            this.$leashTask = leashTask;
            this.$leashInfo = leashInfo;
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((RectF) obj);
            return n.f17980a;
        }

        public final void invoke(RectF rectF) {
            gi.k.m(rectF, "it");
            RecentsAnimationManager.this.topTasksDrawCallback.invoke(rectF);
            LeashUpdater leashUpdater = RecentsAnimationManager.this.leashUpdater;
            if (leashUpdater != null) {
                RecentsAnimationManager recentsAnimationManager = RecentsAnimationManager.this;
                LeashTask leashTask = this.$leashTask;
                LeashInfo leashInfo = this.$leashInfo;
                Consumer consumer = recentsAnimationManager.setWindowBoundsInsets;
                if (consumer != null) {
                    consumer.accept(recentsAnimationManager.leashUpdater);
                }
                View targetView = leashTask.getTargetView();
                if (targetView != null) {
                    recentsAnimationManager.targetView = targetView;
                }
                leashUpdater.updateAppTarget(rectF, recentsAnimationManager.getWindowBounds(), leashInfo, recentsAnimationManager.targetView);
            }
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentsanimation.RecentsAnimationManager$requestScreenshotTaskForBelowTranslucentTarget$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.recentsanimation.RecentsAnimationManager$requestScreenshotTaskForBelowTranslucentTarget$1", f = "RecentsAnimationManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01891 extends SuspendLambda implements e {
        final /* synthetic */ ArrayList<RemoteAnimationTarget> $apps;
        int label;
        final /* synthetic */ RecentsAnimationManager this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01891(ArrayList<RemoteAnimationTarget> arrayList, RecentsAnimationManager recentsAnimationManager, Continuation<? super C01891> continuation) {
            super(2, continuation);
            this.$apps = arrayList;
            this.this$0 = recentsAnimationManager;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new C01891(this.$apps, this.this$0, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            ArrayList<RemoteAnimationTarget> arrayList = this.$apps;
            RecentsAnimationManager recentsAnimationManager = this.this$0;
            long jP = zl.b.P();
            int size = arrayList.size();
            for (int i6 = 0; i6 < size; i6++) {
                RemoteAnimationTarget remoteAnimationTarget = (RemoteAnimationTarget) m.J0(i6, arrayList);
                if (remoteAnimationTarget != null && !remoteAnimationTarget.isTranslucent) {
                    WindowConfiguration windowConfiguration = remoteAnimationTarget.windowConfiguration;
                    gi.k.l(windowConfiguration, "target.windowConfiguration");
                    if (!recentsAnimationManager.isHomeOrRecentTarget(windowConfiguration)) {
                        int i10 = remoteAnimationTarget.taskId;
                        LogTagBuildersKt.info(recentsAnimationManager, "request screenshotTask " + i10);
                        recentsAnimationManager.getSystemController().getScreenshotTask(i10);
                    }
                }
            }
            n nVar = n.f17980a;
            LogTagBuildersKt.info(this.this$0, "screenshotTask duration. ".concat(en.a.f(new en.f(en.e.a(jP)).a())));
            return nVar;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01891) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentsanimation.RecentsAnimationManager$screenshotTasks$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.recentsanimation.RecentsAnimationManager$screenshotTasks$1", f = "RecentsAnimationManager.kt", i = {}, l = {895}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01901 extends SuspendLambda implements e {
        final /* synthetic */ List<Integer> $taskIds;
        int label;
        final /* synthetic */ RecentsAnimationManager this$0;

        /* JADX INFO: renamed from: com.honeyspace.gesture.recentsanimation.RecentsAnimationManager$screenshotTasks$1$2, reason: invalid class name */
        @DebugMetadata(c = "com.honeyspace.gesture.recentsanimation.RecentsAnimationManager$screenshotTasks$1$2", f = "RecentsAnimationManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class AnonymousClass2 extends SuspendLambda implements e {
            final /* synthetic */ List<Integer> $taskIds;
            final /* synthetic */ List<ThumbnailData> $thumbnailDataList;
            int label;
            final /* synthetic */ RecentsAnimationManager this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass2(RecentsAnimationManager recentsAnimationManager, List<ThumbnailData> list, List<Integer> list2, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = recentsAnimationManager;
                this.$thumbnailDataList = list;
                this.$taskIds = list2;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.this$0, this.$thumbnailDataList, this.$taskIds, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                List list = this.this$0.onScreenshotFinishCallbacks;
                List<ThumbnailData> list2 = this.$thumbnailDataList;
                List<Integer> list3 = this.$taskIds;
                Iterator it = list.iterator();
                while (it.hasNext()) {
                    ((e) it.next()).invoke(list2, list3);
                }
                this.this$0.onScreenshotFinishCallbacks.clear();
                Bitmap bitmap = this.this$0.capturedWallpaper;
                if (bitmap != null) {
                    this.this$0.getSystemController().setRecentWallpaper(bitmap);
                }
                return n.f17980a;
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01901(List<Integer> list, RecentsAnimationManager recentsAnimationManager, Continuation<? super C01901> continuation) {
            super(2, continuation);
            this.$taskIds = list;
            this.this$0 = recentsAnimationManager;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new C01901(this.$taskIds, this.this$0, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                ArrayList arrayList = new ArrayList();
                List<Integer> list = this.$taskIds;
                RecentsAnimationManager recentsAnimationManager = this.this$0;
                Iterator<T> it = list.iterator();
                while (it.hasNext()) {
                    arrayList.add(recentsAnimationManager.getSystemController().getScreenshotTask(((Number) it.next()).intValue()));
                }
                CoroutineDispatcher coroutineDispatcher = this.this$0.mainDispatcher;
                AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.this$0, arrayList, this.$taskIds, null);
                this.label = 1;
                if (BuildersKt.withContext(coroutineDispatcher, anonymousClass2, this) == coroutine_suspended) {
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
            return ((C01901) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentsanimation.RecentsAnimationManager$startPipTransition$1, reason: invalid class name and case insensitive filesystem */
    public static final class C01911 extends k implements um.c {
        final /* synthetic */ Rect $destinationBounds;
        final /* synthetic */ RectF $startBounds;
        final /* synthetic */ RemoteAnimationTarget $target;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01911(RectF rectF, Rect rect, RemoteAnimationTarget remoteAnimationTarget) {
            super(1);
            this.$startBounds = rectF;
            this.$destinationBounds = rect;
            this.$target = remoteAnimationTarget;
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((SurfaceControl) obj);
            return n.f17980a;
        }

        public final void invoke(SurfaceControl surfaceControl) {
            ActivityManager.RunningTaskInfo runningTaskInfo;
            LogTagBuildersKt.info(RecentsAnimationManager.this, "startCloseAnimation to Pip onAnimationEnd");
            LogTagBuildersKt.debug(RecentsAnimationManager.this, "start = " + this.$startBounds + ", target = " + this.$destinationBounds);
            com.android.wm.shell.pip.d pip = RecentsAnimationManager.this.getPip();
            int taskId = RecentsAnimationManager.this.getTaskId();
            RemoteAnimationTarget remoteAnimationTarget = this.$target;
            pip.B(taskId, (remoteAnimationTarget == null || (runningTaskInfo = remoteAnimationTarget.taskInfo) == null) ? null : runningTaskInfo.topActivity, this.$destinationBounds, surfaceControl);
            HoneySystemController systemController = RecentsAnimationManager.this.getSystemController();
            int taskId2 = RecentsAnimationManager.this.getTaskId();
            PictureInPictureSurfaceTransaction pipTransaction = RecentsAnimationManager.this.getSystemController().getPipTransaction();
            gi.k.j(pipTransaction);
            systemController.setFinishTaskTransaction(taskId2, pipTransaction, surfaceControl);
            RecentsAnimationManager.this.getStateCallbacks().setState(GestureState.Companion.getSTATE_HOME_PIP_ANIMATION_END());
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.recentsanimation.RecentsAnimationManager$updateWindowAnimationProgress$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.gesture.recentsanimation.RecentsAnimationManager$updateWindowAnimationProgress$1", f = "RecentsAnimationManager.kt", i = {}, l = {870}, m = "invokeSuspend", n = {}, s = {})
    public static final class C01921 extends SuspendLambda implements e {
        final /* synthetic */ int $topLeashBottom;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C01921(int i6, Continuation<? super C01921> continuation) {
            super(2, continuation);
            this.$topLeashBottom = i6;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RecentsAnimationManager.this.new C01921(this.$topLeashBottom, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            n nVar = n.f17980a;
            if (i6 == 0) {
                uh.a.l0(obj);
                RecentsAnimationManager recentsAnimationManager = RecentsAnimationManager.this;
                if (recentsAnimationManager.displaySize != null && recentsAnimationManager.stateCallbacks != null && recentsAnimationManager.getStateCallbacks().hasState(GestureState.Companion.getSTATE_RECENTS_ANIMATION_STARTED())) {
                    float fMax = Float.max((RecentsAnimationManager.this.getDisplaySize().y - this.$topLeashBottom) / (RecentsAnimationManager.this.getDisplaySize().y * 0.4f), 0.0f);
                    MutableStateFlow mutableStateFlow = RecentsAnimationManager.this._swipeUpThresholdPassed;
                    Boolean boolBoxBoolean = Boxing.boxBoolean(fMax > 0.14999998f);
                    this.label = 1;
                    if (mutableStateFlow.emit(boolBoxBoolean, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return nVar;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C01921) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public RecentsAnimationManager(CoroutineScope coroutineScope, @ApplicationContext Context context, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, CoroutineDispatcher coroutineDispatcher3, TopTaskUseCase topTaskUseCase, PipSource pipSource, DvfsManager dvfsManager, UserUnlockSource userUnlockSource, WallpaperAnimator wallpaperAnimator, InputConsumerProxy inputConsumerProxy, BackgroundUtils backgroundUtils) {
        gi.k.m(coroutineScope, "scope");
        gi.k.m(context, "context");
        gi.k.m(coroutineDispatcher, "transitionDispatcher");
        gi.k.m(coroutineDispatcher2, "mainDispatcher");
        gi.k.m(coroutineDispatcher3, "defaultDispatcher");
        gi.k.m(topTaskUseCase, "topTaskUseCase");
        gi.k.m(pipSource, "pipSource");
        gi.k.m(dvfsManager, "dvfsManager");
        gi.k.m(userUnlockSource, "userUnlockSource");
        gi.k.m(wallpaperAnimator, "wallpaperAnimator");
        gi.k.m(inputConsumerProxy, "inputConsumerProxy");
        gi.k.m(backgroundUtils, "backgroundUtils");
        this.scope = coroutineScope;
        this.context = context;
        this.transitionDispatcher = coroutineDispatcher;
        this.mainDispatcher = coroutineDispatcher2;
        this.defaultDispatcher = coroutineDispatcher3;
        this.topTaskUseCase = topTaskUseCase;
        this.pipSource = pipSource;
        this.dvfsManager = dvfsManager;
        this.userUnlockSource = userUnlockSource;
        this.wallpaperAnimator = wallpaperAnimator;
        this.inputConsumerProxy = inputConsumerProxy;
        this.backgroundUtils = backgroundUtils;
        this.tag = "RecentsAnimationManager";
        this.roleComponentObserver$delegate = gi.k.G(new RecentsAnimationManager$roleComponentObserver$2(this));
        this.onStartCallbacks = new ArrayList();
        this.onStartedCallbacks = new ArrayList();
        this.onRecentStartedCallbacks = new ArrayList();
        this.onCancelCallbacks = new ArrayList();
        this.onFinishCallbacks = new ArrayList();
        this.onScreenshotFinishCallbacks = new ArrayList();
        this.finalCornerRadius = QuickStepContract.getWindowCornerRadius(context);
        this.windowBounds$delegate = gi.k.G(new RecentsAnimationManager$windowBounds$2(this));
        this.windowContext$delegate = gi.k.G(new RecentsAnimationManager$windowContext$2(this));
        this.styler$delegate = gi.k.G(new RecentsAnimationManager$styler$2(this));
        MutableStateFlow<Boolean> MutableStateFlow = StateFlowKt.MutableStateFlow(Boolean.FALSE);
        this._swipeUpThresholdPassed = MutableStateFlow;
        this.swipeUpThresholdPassed = FlowKt.asStateFlow(MutableStateFlow);
        this.thresholdJob = BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new RecentsAnimationManager$thresholdJob$1(this, null), 3, null);
        this.setWindowBoundsInsets = new com.android.systemui.shared.condition.d(5, this);
        this.topTasksDrawCallback = RecentsAnimationManager$topTasksDrawCallback$1.INSTANCE;
    }

    private final boolean canPipTransition(RemoteAnimationTarget remoteAnimationTarget) {
        ActivityManager.RunningTaskInfo runningTaskInfo;
        PictureInPictureParams pictureInPictureParams;
        if (this.pipSource.getPipIsActive()) {
            LogTagBuildersKt.info(this, "pip is already actived");
            return false;
        }
        if (remoteAnimationTarget != null ? remoteAnimationTarget.allowEnterPip : false) {
            return (remoteAnimationTarget == null || (runningTaskInfo = remoteAnimationTarget.taskInfo) == null || (pictureInPictureParams = runningTaskInfo.pictureInPictureParams) == null) ? false : pictureInPictureParams.isAutoEnterEnabled();
        }
        return false;
    }

    private final void captureWallpaperWhenFixedOrientation() {
        if (isFixedOrientation()) {
            BuildersKt__Builders_commonKt.launch$default(this.scope, this.transitionDispatcher, null, new AnonymousClass1(null), 2, null);
        }
    }

    private final void classifyTargets(RemoteAnimationTarget[] remoteAnimationTargetArr, ArrayList<RemoteAnimationTarget> arrayList, ArrayList<RemoteAnimationTarget> arrayList2, ArrayList<RemoteAnimationTarget> arrayList3) {
        an.c cVarH1 = remoteAnimationTargetArr != null ? j.h1(remoteAnimationTargetArr) : null;
        gi.k.j(cVarH1);
        int iS = cVarH1.s();
        int iT = cVarH1.t();
        if (iS > iT) {
            return;
        }
        while (true) {
            RemoteAnimationTarget remoteAnimationTarget = remoteAnimationTargetArr[iS];
            int i6 = remoteAnimationTarget.windowType;
            if (i6 == 2034) {
                arrayList2.add(remoteAnimationTarget);
            } else if (i6 != 2632) {
                arrayList.add(remoteAnimationTarget);
            } else {
                arrayList3.add(remoteAnimationTarget);
            }
            if (iS == iT) {
                return;
            } else {
                iS++;
            }
        }
    }

    private final int deltaRotation(int i6, int i10) {
        int i11 = i10 - i6;
        return i11 < 0 ? i11 + 4 : i11;
    }

    private final void finishController(boolean z2, boolean z3) {
        LogTagBuildersKt.info(this, "finishController() toHome = " + z2 + ", sendUserLeaveHint = " + z3);
        if (z3) {
            getPip().C();
        }
        this.wallpaperAnimator.resume();
        LeashUpdater leashUpdater = this.leashUpdater;
        if (leashUpdater != null) {
            leashUpdater.targetRelease();
        }
        getSystemController().finishGestureTransition(z2, z3);
        MultiStateCallback stateCallbacks = getStateCallbacks();
        GestureState.Companion companion = GestureState.Companion;
        stateCallbacks.setState(companion.getSTATE_HANDLER_INVALIDATED() | companion.getSTATE_RECENTS_ANIMATION_FINISHED());
    }

    private final <T> void forEachSafeAndClear(List<T> list, um.c cVar) {
        n nVar;
        do {
            Object objA0 = l.A0(list);
            if (objA0 != null) {
                cVar.invoke(objA0);
                nVar = n.f17980a;
            } else {
                nVar = null;
            }
        } while (nVar != null);
    }

    private final RectF getAvailableWindowBounds() {
        LeashUpdater leashUpdater;
        LeashInfo lastUpdateInfo;
        if (isFixedOrientation() || (leashUpdater = this.leashUpdater) == null || (lastUpdateInfo = leashUpdater.getLastUpdateInfo()) == null) {
            return null;
        }
        return lastUpdateInfo.getAvailableWindowBounds();
    }

    private final RectF getCurrentDrawPosition() {
        RemoteAnimationTarget[] apps;
        RemoteAnimationTarget remoteAnimationTarget;
        LeashInfo leashInfo;
        RectF drawPosition;
        LeashUpdater leashUpdater = this.leashUpdater;
        return (leashUpdater == null || (apps = leashUpdater.getApps()) == null || (remoteAnimationTarget = (RemoteAnimationTarget) j.g1(apps)) == null || (leashInfo = LeashInfoManagerKt.getLeashInfo(remoteAnimationTarget)) == null || (drawPosition = leashInfo.getDrawPosition()) == null) ? new RectF(new Rect(0, 0, getDisplaySize().x, getDisplaySize().y)) : drawPosition;
    }

    private final Rect getKeepClearAreaForHotseat(int i6) {
        int i10 = getDisplaySize().x;
        int i11 = getDisplaySize().y;
        return i6 == 0 ? new Rect(0, (int) (i11 * INFER_HOTSEAT_Y_POSITION), i10, i11) : new Rect();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final RoleComponentObserver getRoleComponentObserver() {
        Object value = this.roleComponentObserver$delegate.getValue();
        gi.k.l(value, "<get-roleComponentObserver>(...)");
        return (RoleComponentObserver) value;
    }

    private final RecentStyler getStyler() {
        return (RecentStyler) this.styler$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final HoneySystemController getSystemController() {
        return HoneySpaceUtility.DefaultImpls.getHoneySystemController$default(((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.context), SingletonEntryPoint.class)).getHoneySpaceUtility(), 0, 1, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final WindowBounds getWindowBounds() {
        return (WindowBounds) this.windowBounds$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Context getWindowContext() {
        Object value = this.windowContext$delegate.getValue();
        gi.k.l(value, "<get-windowContext>(...)");
        return (Context) value;
    }

    private final boolean hasTranslucentTarget(ArrayList<RemoteAnimationTarget> arrayList) {
        if ((arrayList instanceof Collection) && arrayList.isEmpty()) {
            return false;
        }
        Iterator<T> it = arrayList.iterator();
        while (it.hasNext()) {
            if (((RemoteAnimationTarget) it.next()).isTranslucent) {
                return true;
            }
        }
        return false;
    }

    private final void initStateCallbacks() {
        LogTagBuildersKt.info(this, "initStateCallbacks");
        GestureState.Companion companion = GestureState.Companion;
        setStateCallbacks(new MultiStateCallback(companion.getSTATE_NAMES(), this.scope));
        getStateCallbacks().runOnceAtState(companion.getSTATE_GESTURE_START(), new d(this, 2));
        getStateCallbacks().runOnceAtState(companion.getSTATE_GESTURE_START_BYKEY(), new d(this, 10));
        getStateCallbacks().runOnceAtState(companion.getSTATE_RECENTS_ANIMATION_STARTED() | companion.getSTATE_GESTURE_START_HOME_SCREEN(), new d(this, 11));
        getStateCallbacks().runOnceAtState(companion.getSTATE_RECENTS_ANIMATION_STARTED() | companion.getSTATE_GESTURE_START_RECENTS_SCREEN() | companion.getSTATE_RECENTS_APPEARED(), new d(this, 12));
        getStateCallbacks().runOnceAtState(companion.getSTATE_RECENTS_ANIMATION_STARTED() | companion.getSTATE_START_RECENTS_ACTIVITY(), new d(this, 13));
        getStateCallbacks().runOnceAtState(companion.getSTATE_RECENTS_ANIMATION_STARTED() | companion.getSTATE_GESTURE_START_TASK_SCREEN(), new d(this, 14));
        getStateCallbacks().runOnceAtState(companion.getSTATE_RECENTS_ANIMATION_STARTED() | companion.getSTATE_GESTURE_END(), new d(this, 15));
        getStateCallbacks().runOnceAtState(companion.getSTATE_RECENTS_ANIMATION_STARTED() | companion.getSTATE_HOME_ANIMATION_END(), new d(this, 16));
        getStateCallbacks().runOnceAtState(companion.getSTATE_RECENTS_ANIMATION_STARTED() | companion.getSTATE_HOME_PIP_ANIMATION_END(), new d(this, 17));
        getStateCallbacks().runOnceAtState(companion.getSTATE_HANDLER_INVALIDATED(), new d(this, 18));
        getStateCallbacks().runOnceAtState(companion.getSTATE_RECENTS_ANIMATION_STARTED() | companion.getSTATE_RECENTS_ANIMATION_CANCELED(), new d(this, 3));
        getStateCallbacks().runOnceAtState(companion.getSTATE_RECENTS_ANIMATION_CANCELED(), new d(this, 4));
        getStateCallbacks().runOnceAtState(companion.getSTATE_RECENTS_ANIMATION_STARTED(), new d(this, 5));
        getStateCallbacks().runOnceAtState(companion.getSTATE_RECENTS_APPEARED(), new d(this, 6));
        getStateCallbacks().runOnceAtState(companion.getSTATE_HOME_ANIMATION_START(), new d(this, 7));
        getStateCallbacks().runOnceAtState(companion.getSTATE_HOME_ANIMATION_END(), new d(this, 8));
        getStateCallbacks().runOnceAtState(companion.getSTATE_APPEAR_TASKLISTVIEW() | companion.getSTATE_RECENTS_ANIMATION_STARTED(), new d(this, 9));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initStateCallbacks$lambda$1(RecentsAnimationManager recentsAnimationManager) {
        gi.k.m(recentsAnimationManager, "this$0");
        recentsAnimationManager.startGestureTransition(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initStateCallbacks$lambda$10(RecentsAnimationManager recentsAnimationManager) {
        gi.k.m(recentsAnimationManager, "this$0");
        Iterator<T> it = recentsAnimationManager.onRecentStartedCallbacks.iterator();
        while (it.hasNext()) {
            ((um.a) it.next()).mo181invoke();
        }
        recentsAnimationManager.onRecentStartedCallbacks.clear();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initStateCallbacks$lambda$11(RecentsAnimationManager recentsAnimationManager) {
        gi.k.m(recentsAnimationManager, "this$0");
        Trace.beginAsyncSection("AppCloseAnimation", recentsAnimationManager.hashCode());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initStateCallbacks$lambda$12(RecentsAnimationManager recentsAnimationManager) {
        gi.k.m(recentsAnimationManager, "this$0");
        Trace.endAsyncSection("AppCloseAnimation", recentsAnimationManager.hashCode());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initStateCallbacks$lambda$13(RecentsAnimationManager recentsAnimationManager) {
        gi.k.m(recentsAnimationManager, "this$0");
        recentsAnimationManager.overLayBlurAnimation();
        recentsAnimationManager.captureWallpaperWhenFixedOrientation();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initStateCallbacks$lambda$2(RecentsAnimationManager recentsAnimationManager) {
        gi.k.m(recentsAnimationManager, "this$0");
        recentsAnimationManager.onSettledOnTarget(true, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initStateCallbacks$lambda$3(RecentsAnimationManager recentsAnimationManager) {
        gi.k.m(recentsAnimationManager, "this$0");
        recentsAnimationManager.onSettledOnTarget(true, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initStateCallbacks$lambda$4(RecentsAnimationManager recentsAnimationManager) {
        gi.k.m(recentsAnimationManager, "this$0");
        recentsAnimationManager.onSettledOnTarget(false, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initStateCallbacks$lambda$6(RecentsAnimationManager recentsAnimationManager) {
        gi.k.m(recentsAnimationManager, "this$0");
        Iterator<T> it = recentsAnimationManager.onCancelCallbacks.iterator();
        while (it.hasNext()) {
            ((um.a) it.next()).mo181invoke();
        }
        recentsAnimationManager.onCancelCallbacks.clear();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void initStateCallbacks$lambda$8(RecentsAnimationManager recentsAnimationManager) {
        n nVar;
        gi.k.m(recentsAnimationManager, "this$0");
        List<um.a> list = recentsAnimationManager.onStartedCallbacks;
        do {
            Object objA0 = l.A0(list);
            if (objA0 != null) {
                ((um.a) objA0).mo181invoke();
                nVar = n.f17980a;
            } else {
                nVar = null;
            }
        } while (nVar != null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void invalidate() {
        LogTagBuildersKt.info(this, "invalidate");
        this.inputConsumerProxy.end();
        Job.DefaultImpls.cancel$default(this.thresholdJob, (CancellationException) null, 1, (Object) null);
        LeashUpdater leashUpdater = this.leashUpdater;
        if (leashUpdater != null) {
            leashUpdater.clear();
        }
        this.leashUpdater = null;
        this.endTarget = null;
        this.targetView = null;
        this.capturedWallpaper = null;
        TopTasksDrawManager.Companion.clear();
        this.onStartCallbacks.clear();
        this.onStartedCallbacks.clear();
        this.onRecentStartedCallbacks.clear();
        this.onCancelCallbacks.clear();
        this.onScreenshotFinishCallbacks.clear();
        this.topTasksDrawCallback = C01871.INSTANCE;
        notifyFinish();
    }

    private final boolean isFixedOrientation() {
        RemoteAnimationTargets targets;
        RemoteAnimationTarget homeTarget;
        LeashUpdater leashUpdater = this.leashUpdater;
        if (leashUpdater == null || (targets = leashUpdater.getTargets()) == null || (homeTarget = targets.getHomeTarget()) == null) {
            return false;
        }
        int i6 = homeTarget.taskInfo.configuration.orientation;
        View currentRootTarget = getSystemController().getCurrentRootTarget();
        return (currentRootTarget == null || currentRootTarget.getContext().getResources().getConfiguration().orientation == i6) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isHomeOrRecentTarget(WindowConfiguration windowConfiguration) {
        return windowConfiguration.getActivityType() == 3 || windowConfiguration.getActivityType() == 2;
    }

    private final void moveTask(LeashTask leashTask) {
        getSystemController().finishRunningTransition(HoneySystemController.RunningTransition.APP_LAUNCH);
        this.finalDrawPosition = new RectF(leashTask.getTargetRect());
        this.finalCornerRadius = leashTask.getCornerRadius();
        LeashInfo leashInfo = new LeashInfo(getDisplaySize());
        RectF rectF = this.finalDrawPosition;
        if (rectF == null) {
            gi.k.Z("finalDrawPosition");
            throw null;
        }
        leashInfo.setDrawPosition(rectF);
        leashInfo.setCornerRadius(leashTask.getCornerRadius());
        leashInfo.setAnimationProgress(leashTask.getAnimationProgress());
        leashInfo.setFullScreenProgress(leashTask.getFullScreenProgress());
        TopTasksDrawManager.Companion companion = TopTasksDrawManager.Companion;
        TopTasksDrawManager.Companion.repeatOnUpdate$default(companion, new C01881(leashTask, leashInfo), null, 2, null);
        RectF rectF2 = this.finalDrawPosition;
        if (rectF2 != null) {
            companion.animateToFinalPosition(rectF2);
        } else {
            gi.k.Z("finalDrawPosition");
            throw null;
        }
    }

    private final void notifyFinish() {
        Iterator<T> it = this.onFinishCallbacks.iterator();
        while (it.hasNext()) {
            ((um.a) it.next()).mo181invoke();
        }
        this.onFinishCallbacks.clear();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onGestureEnd() {
        LogTagBuildersKt.info(this, "onGestureEnd: " + this.endTarget);
        GestureEndTarget gestureEndTarget = this.endTarget;
        finishController(gestureEndTarget != null ? gestureEndTarget.isLauncher() : false, gi.k.d(this.endTarget, GestureEndTarget.Companion.getHOME()));
    }

    private final void onSettledOnTarget(boolean z2, boolean z3) {
        LogTagBuildersKt.info(this, "onSettledOnTarget, toHome = " + z2 + ", sendUserLeaveHint = " + z3);
        finishController(z2, z3);
        getStateCallbacks().setState(GestureState.Companion.getSTATE_SETTLED_ON_TARGET());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onTasksAppeared$lambda$22(RecentsAnimationManager recentsAnimationManager, View view) {
        gi.k.m(recentsAnimationManager, "this$0");
        LeashUpdater leashUpdater = recentsAnimationManager.leashUpdater;
        if (leashUpdater != null) {
            leashUpdater.hideHomeTarget(view);
        }
    }

    private final void overLayBlurAnimation() {
        LeashUpdater leashUpdater = this.leashUpdater;
        if (leashUpdater != null) {
            LeashUpdater.leashOverLayBlurAnimation$default(leashUpdater, true, 0L, 0, 6, null);
        }
    }

    private final void postDisplayRotation(int i6, float f10, float f11, Matrix matrix) {
        if (i6 == 1) {
            matrix.postRotate(270.0f);
            matrix.postTranslate(0.0f, f10);
        } else if (i6 == 2) {
            matrix.postRotate(180.0f);
            matrix.postTranslate(f11, f10);
        } else {
            if (i6 != 3) {
                return;
            }
            matrix.postRotate(90.0f);
            matrix.postTranslate(f11, 0.0f);
        }
    }

    private final void requestScreenshotTaskForBelowTranslucentTarget(ArrayList<RemoteAnimationTarget> arrayList) {
        if (hasTranslucentTarget(arrayList)) {
            LogTagBuildersKt.info(this, "Will request screenshot for below layers due to translucent task.");
            BuildersKt__Builders_commonKt.launch$default(this.scope, this.defaultDispatcher, null, new C01891(arrayList, this, null), 2, null);
        }
    }

    private final void setWallpaperSpeedDeltaWhenFixedOrientation() {
        if (isFixedOrientation()) {
            this.wallpaperAnimator.setSpeedDelta(0.01f);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setWindowBoundsInsets$lambda$0(RecentsAnimationManager recentsAnimationManager, LeashUpdater leashUpdater) {
        gi.k.m(recentsAnimationManager, "this$0");
        recentsAnimationManager.setWindowBoundsInsets = null;
        if (leashUpdater != null) {
            leashUpdater.setWindowBoundsInsets(recentsAnimationManager.getWindowBounds().getInsetsIgnoreCutout());
        }
        LogTagBuildersKt.info(recentsAnimationManager, "setWindowBoundsInsets = " + recentsAnimationManager.getWindowBounds().getInsetsIgnoreCutout());
    }

    private final void startGestureTransition(boolean z2) {
        LogTagBuildersKt.info(this, "startGestureTransition, byKey: " + z2);
        Intent recentIntent = (!getRoleComponentObserver().isDefaultHome() || z2 || (this.topTaskUseCase.isHomeTask() && !getSystemController().isRunning(HoneySystemController.RunningTransition.APP_LAUNCH)) || (getSystemController().isRecentsActivityStarted() && !getSystemController().isOpenTransitionOnGoing())) ? getRoleComponentObserver().getRecentIntent() : getRoleComponentObserver().getMyHomeIntentForGesture();
        Intent intent = recentIntent;
        boolean zD = gi.k.d(intent, getRoleComponentObserver().getRecentIntent());
        this.startingInfo = new GestureTransitionStartInfo(this, z2, zD, false, false, false, null, 60, null);
        getSystemController().startGestureTransition(z2, zD, intent, this, this.topTaskUseCase.isDefaultHomeTask(this.context) && !getSystemController().isRunning(HoneySystemController.RunningTransition.APP_LAUNCH));
        getStateCallbacks().setState(GestureState.Companion.getSTATE_START_RECENTS_TRANSITION());
    }

    public static /* synthetic */ void startGestureTransition$default(RecentsAnimationManager recentsAnimationManager, boolean z2, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            z2 = false;
        }
        recentsAnimationManager.startGestureTransition(z2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void startHomeActivity() {
        LogTagBuildersKt.info(this, "startHomeActivity");
        this.context.startActivity(getRoleComponentObserver().getHomeIntent());
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:15:0x0051  */
    public final void startHomeEntering() {
        LeashInfo lastUpdateInfo;
        RemoteAnimationTargets targets;
        RemoteAnimationTargets targets2;
        RemoteAnimationTargets targets3;
        Resources resources;
        Configuration configuration;
        RemoteAnimationTargets targets4;
        LogTagBuildersKt.info(this, "startHomeEntering");
        this.inputConsumerProxy.sendLauncher(getDisplaySize());
        setWallpaperSpeedDeltaWhenFixedOrientation();
        this._swipeUpThresholdPassed.setValue(Boolean.TRUE);
        MultiStateCallback stateCallbacks = getStateCallbacks();
        GestureState.Companion companion = GestureState.Companion;
        stateCallbacks.setState(companion.getSTATE_HOME_ANIMATION_START());
        GestureTransitionStartInfo gestureTransitionStartInfo = this.startingInfo;
        if (gestureTransitionStartInfo == null) {
            gi.k.Z("startingInfo");
            throw null;
        }
        if (gestureTransitionStartInfo.isDefaultHome()) {
            if (getStateCallbacks().hasState(companion.getSTATE_START_RECENTS_ACTIVITY())) {
                startHomeActivity();
            } else {
                GestureTransitionStartInfo gestureTransitionStartInfo2 = this.startingInfo;
                if (gestureTransitionStartInfo2 == null) {
                    gi.k.Z("startingInfo");
                    throw null;
                }
                if (gestureTransitionStartInfo2.isRecentsStarted()) {
                    startHomeActivity();
                }
            }
            LeashUpdater leashUpdater = this.leashUpdater;
            if (leashUpdater != null) {
                leashUpdater.hideRecentTarget(this.targetView);
            }
        } else {
            startHomeActivity();
            LeashUpdater leashUpdater2 = this.leashUpdater;
            if (leashUpdater2 != null) {
                leashUpdater2.hideRecentTarget(this.targetView);
            }
        }
        LeashUpdater leashUpdater3 = this.leashUpdater;
        if (leashUpdater3 != null) {
            LeashUpdater.leashOverLayBlurAnimation$default(leashUpdater3, false, 0L, 0, 2, null);
        }
        LeashUpdater leashUpdater4 = this.leashUpdater;
        RemoteAnimationTarget remoteAnimationTargetFindTask = (leashUpdater4 == null || (targets4 = leashUpdater4.getTargets()) == null) ? null : targets4.findTask(this.taskId);
        char c3 = 1;
        if (canPipTransition(remoteAnimationTargetFindTask)) {
            View view = this.targetView;
            startPipTransition(remoteAnimationTargetFindTask, (view == null || (resources = view.getResources()) == null || (configuration = resources.getConfiguration()) == null || configuration.orientation != 2) ? false : true);
            return;
        }
        GestureTransitionStartInfo gestureTransitionStartInfo3 = this.startingInfo;
        if (gestureTransitionStartInfo3 == null) {
            gi.k.Z("startingInfo");
            throw null;
        }
        if (gestureTransitionStartInfo3.isDefaultHome() || ValueAnimator.areAnimatorsEnabled()) {
            RectF currentDrawPosition = getCurrentDrawPosition();
            RectF rectF = this.finalDrawPosition;
            if (rectF == null) {
                gi.k.Z("finalDrawPosition");
                throw null;
            }
            LogTagBuildersKt.info(this, "startHomeEntering, current = " + currentDrawPosition + ", final = " + rectF);
            HoneySystemController systemController = getSystemController();
            GestureTransitionStartInfo gestureTransitionStartInfo4 = this.startingInfo;
            if (gestureTransitionStartInfo4 == null) {
                gi.k.Z("startingInfo");
                throw null;
            }
            boolean zIsDefaultHome = gestureTransitionStartInfo4.isDefaultHome();
            GestureTransitionStartInfo gestureTransitionStartInfo5 = this.startingInfo;
            if (gestureTransitionStartInfo5 == null) {
                gi.k.Z("startingInfo");
                throw null;
            }
            ComponentName topComponentName = gestureTransitionStartInfo5.getTopComponentName();
            LeashUpdater leashUpdater5 = this.leashUpdater;
            RemoteAnimationTarget[] unfilteredApps = (leashUpdater5 == null || (targets3 = leashUpdater5.getTargets()) == null) ? null : targets3.getUnfilteredApps();
            LeashUpdater leashUpdater6 = this.leashUpdater;
            RemoteAnimationTarget[] wallpapers = (leashUpdater6 == null || (targets2 = leashUpdater6.getTargets()) == null) ? null : targets2.getWallpapers();
            LeashUpdater leashUpdater7 = this.leashUpdater;
            RemoteAnimationTarget[] nonApps = (leashUpdater7 == null || (targets = leashUpdater7.getTargets()) == null) ? null : targets.getNonApps();
            RectF availableWindowBounds = getAvailableWindowBounds();
            LeashUpdater leashUpdater8 = this.leashUpdater;
            float cornerRadius = (leashUpdater8 == null || (lastUpdateInfo = leashUpdater8.getLastUpdateInfo()) == null) ? this.finalCornerRadius : lastUpdateInfo.getCornerRadius();
            RectF rectF2 = this.finalDrawPosition;
            if (rectF2 != null) {
                systemController.startCloseTransition(zIsDefaultHome, topComponentName, true, unfilteredApps, wallpapers, nonApps, availableWindowBounds, cornerRadius, rectF2, new d(this, c3 == true ? 1 : 0));
            } else {
                gi.k.Z("finalDrawPosition");
                throw null;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startHomeEntering$lambda$24(RecentsAnimationManager recentsAnimationManager) {
        gi.k.m(recentsAnimationManager, "this$0");
        LogTagBuildersKt.info(recentsAnimationManager, "startHomeEntering onAnimationEnd");
        recentsAnimationManager.getStateCallbacks().setState(GestureState.Companion.getSTATE_HOME_ANIMATION_END());
    }

    private final void startLeashControl(LeashUpdater leashUpdater) {
        GestureTransitionStartInfo gestureTransitionStartInfo = this.startingInfo;
        if (gestureTransitionStartInfo == null) {
            gi.k.Z("startingInfo");
            throw null;
        }
        if (gestureTransitionStartInfo.isLauncherStarted()) {
            View currentRootTarget = getSystemController().getCurrentRootTarget();
            this.targetView = currentRootTarget;
            leashUpdater.showAppearedLeashOverlayTarget(currentRootTarget);
            leashUpdater.showHomeTarget(this.targetView);
            WallpaperAnimator.closeStart$default(this.wallpaperAnimator, getWindowBounds().getBounds(), 0L, null, true, 6, null);
            return;
        }
        this.targetView = getSystemController().getCurrentRecentTarget();
        GestureTransitionStartInfo gestureTransitionStartInfo2 = this.startingInfo;
        if (gestureTransitionStartInfo2 == null) {
            gi.k.Z("startingInfo");
            throw null;
        }
        if (gestureTransitionStartInfo2.getFromHome()) {
            GestureTransitionStartInfo gestureTransitionStartInfo3 = this.startingInfo;
            if (gestureTransitionStartInfo3 == null) {
                gi.k.Z("startingInfo");
                throw null;
            }
            if (gestureTransitionStartInfo3.getByKey()) {
                leashUpdater.playHomeToRecentAnimation();
                return;
            } else {
                leashUpdater.hideRecentTarget(this.targetView);
                leashUpdater.showAppearedLeashOverlayTarget(this.targetView);
                return;
            }
        }
        GestureTransitionStartInfo gestureTransitionStartInfo4 = this.startingInfo;
        if (gestureTransitionStartInfo4 == null) {
            gi.k.Z("startingInfo");
            throw null;
        }
        if (gestureTransitionStartInfo4.isRecentsVisible()) {
            leashUpdater.showAppearedLeashOverlayTarget(this.targetView);
            return;
        }
        GestureTransitionStartInfo gestureTransitionStartInfo5 = this.startingInfo;
        if (gestureTransitionStartInfo5 == null) {
            gi.k.Z("startingInfo");
            throw null;
        }
        if (!gestureTransitionStartInfo5.getByKey()) {
            leashUpdater.showRecentTarget(this.targetView);
            leashUpdater.showAppearedLeashOverlayTarget(this.targetView);
        } else {
            WallpaperAnimator.closeStart$default(this.wallpaperAnimator, getWindowBounds().getBounds(), 0L, null, false, 14, null);
            leashUpdater.hideHomeTarget(this.targetView);
            leashUpdater.showRecentTarget(this.targetView);
            leashUpdater.showAppearedLeashOverlayTarget(this.targetView);
        }
    }

    private final void startPipTransition(RemoteAnimationTarget remoteAnimationTarget, boolean z2) {
        RemoteAnimationTargets targets;
        ActivityManager.RunningTaskInfo runningTaskInfo;
        ActivityManager.RunningTaskInfo runningTaskInfo2;
        ActivityManager.RunningTaskInfo runningTaskInfo3;
        ActivityManager.RunningTaskInfo runningTaskInfo4;
        Configuration configuration;
        WindowConfiguration windowConfiguration;
        int displayRotation = (remoteAnimationTarget == null || (runningTaskInfo4 = remoteAnimationTarget.taskInfo) == null || (configuration = runningTaskInfo4.configuration) == null || (windowConfiguration = configuration.windowConfiguration) == null) ? 0 : windowConfiguration.getDisplayRotation();
        int i6 = z2 ? displayRotation : 0;
        Rect keepClearAreaForHotseat = getKeepClearAreaForHotseat(i6);
        Point displaySize = getDisplaySize();
        float f10 = displayRotation == 0 ? displaySize.x : displaySize.y;
        Point displaySize2 = getDisplaySize();
        Matrix matrixTransformedMatrix = transformedMatrix(displayRotation, i6, f10, displayRotation == 0 ? displaySize2.y : displaySize2.x);
        Point displaySize3 = getDisplaySize();
        float f11 = displayRotation == 0 ? displaySize3.x : displaySize3.y;
        Point displaySize4 = getDisplaySize();
        Matrix matrixTransformedMatrix2 = transformedMatrix(i6, displayRotation, f11, displayRotation == 0 ? displaySize4.y : displaySize4.x);
        RectF rectF = new RectF();
        matrixTransformedMatrix.mapRect(rectF, getCurrentDrawPosition());
        Rect rectM = getPip().m((remoteAnimationTarget == null || (runningTaskInfo3 = remoteAnimationTarget.taskInfo) == null) ? null : runningTaskInfo3.topActivity, (remoteAnimationTarget == null || (runningTaskInfo2 = remoteAnimationTarget.taskInfo) == null) ? null : runningTaskInfo2.topActivityInfo, (remoteAnimationTarget == null || (runningTaskInfo = remoteAnimationTarget.taskInfo) == null) ? null : runningTaskInfo.pictureInPictureParams, i6, keepClearAreaForHotseat);
        mm.f[] fVarArr = new mm.f[12];
        fVarArr[0] = zn.a.l0("toHome", Boolean.TRUE);
        LeashUpdater leashUpdater = this.leashUpdater;
        fVarArr[1] = zn.a.l0("recentsAnimationTargets", leashUpdater != null ? leashUpdater.getTargets() : null);
        LeashUpdater leashUpdater2 = this.leashUpdater;
        fVarArr[2] = zn.a.l0("apps", (leashUpdater2 == null || (targets = leashUpdater2.getTargets()) == null) ? null : targets.getApps());
        fVarArr[3] = zn.a.l0("runningTaskTarget", remoteAnimationTarget);
        fVarArr[4] = zn.a.l0("startBounds", rectF);
        fVarArr[5] = zn.a.l0("destinationBounds", rectM);
        fVarArr[6] = zn.a.l0("cornerRadius", this.pipSource.getCornerRadius().getValue());
        fVarArr[7] = zn.a.l0("shadowRadius", this.pipSource.getShadowRadius().getValue());
        fVarArr[8] = zn.a.l0("windowRotation", Integer.valueOf(windowRotation(remoteAnimationTarget)));
        fVarArr[9] = zn.a.l0("homeRotation", Integer.valueOf(i6));
        fVarArr[10] = zn.a.l0("attachedView", this.targetView);
        fVarArr[11] = zn.a.l0("homeToWindowPositionMap", matrixTransformedMatrix2);
        Map<String, ? extends Object> mapU0 = u.u0(fVarArr);
        HoneySystemController systemController = getSystemController();
        GestureTransitionStartInfo gestureTransitionStartInfo = this.startingInfo;
        if (gestureTransitionStartInfo != null) {
            systemController.startPipTransition(gestureTransitionStartInfo.isDefaultHome(), mapU0, new C01911(rectF, rectM, remoteAnimationTarget));
        } else {
            gi.k.Z("startingInfo");
            throw null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void startRecentEntering() {
        LogTagBuildersKt.info(this, "startRecentEntering");
        if (getStateCallbacks().hasState(GestureState.Companion.getSTATE_RECENTS_ANIMATION_FINISHED())) {
            return;
        }
        GestureTransitionStartInfo gestureTransitionStartInfo = this.startingInfo;
        if (gestureTransitionStartInfo == null) {
            gi.k.Z("startingInfo");
            throw null;
        }
        if (gestureTransitionStartInfo.getPlayHomeToRecentAnimation()) {
            return;
        }
        LeashUpdater leashUpdater = this.leashUpdater;
        if (leashUpdater != null) {
            LeashUpdater.leashOverLayBlurAnimation$default(leashUpdater, false, 250L, 0, 4, null);
        }
        this.wallpaperAnimator.setSpeedDelta(RECENT_ENTER_WALLPAPER_SPEED_DELTA);
        View view = this.targetView;
        if (view != null) {
            view.post(new d(this, 0));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startRecentEntering$lambda$25(RecentsAnimationManager recentsAnimationManager) {
        gi.k.m(recentsAnimationManager, "this$0");
        LeashUpdater leashUpdater = recentsAnimationManager.leashUpdater;
        if (leashUpdater != null) {
            leashUpdater.hideHomeTarget(recentsAnimationManager.targetView);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void startRecentsActivityInternal() {
        RemoteAnimationTargets targets;
        LogTagBuildersKt.info(this, "startRecentsActivityInternal");
        if (getRoleComponentObserver().isDefaultHome()) {
            RemoteAnimationTarget recentTarget = null;
            getSystemController().startActivity(getRoleComponentObserver().getRecentIntent(), null);
            LeashUpdater leashUpdater = this.leashUpdater;
            if (leashUpdater != null && (targets = leashUpdater.getTargets()) != null) {
                recentTarget = targets.getRecentTarget();
            }
            if (recentTarget != null) {
                LogTagBuildersKt.info(this, "Recent target restart attempt. So, May not receive onTaskAppeared.");
                getStateCallbacks().setState(GestureState.Companion.getSTATE_RECENTS_APPEARED());
            }
        }
    }

    private final Matrix transformedMatrix(int i6, int i10, float f10, float f11) {
        Matrix matrix = new Matrix();
        postDisplayRotation(deltaRotation(i6, i10), f10, f11, matrix);
        return matrix;
    }

    private final void updateWindowAnimationProgress(int i6) {
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C01921(i6, null), 3, null);
    }

    private final int windowRotation(RemoteAnimationTarget remoteAnimationTarget) {
        ActivityManager.RunningTaskInfo runningTaskInfo;
        Configuration configuration;
        WindowConfiguration windowConfiguration;
        if (remoteAnimationTarget == null || (runningTaskInfo = remoteAnimationTarget.taskInfo) == null || (configuration = runningTaskInfo.configuration) == null || (windowConfiguration = configuration.windowConfiguration) == null) {
            return 0;
        }
        return windowConfiguration.getDisplayRotation();
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public void appearTaskListView() {
        if (this.stateCallbacks != null) {
            getStateCallbacks().setState(GestureState.Companion.getSTATE_APPEAR_TASKLISTVIEW());
        } else {
            this.onStartedCallbacks.add(new AnonymousClass2());
        }
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public void backToHomeActivity() {
        LogTagBuildersKt.info(this, "backToHomeActivity");
        this.endTarget = GestureEndTarget.Companion.getHOME();
        this._swipeUpThresholdPassed.setValue(Boolean.TRUE);
        if (getRoleComponentObserver().isDefaultHome()) {
            this.context.startActivity(getRoleComponentObserver().getMyHomeIntentForGesture());
        } else {
            this.context.startActivity(getRoleComponentObserver().getHomeIntent());
        }
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public void cancel() {
        LogTagBuildersKt.info(this, SharedDataConstants.CANCEL_GRID_CHANGE);
        getStateCallbacks().setState(GestureState.Companion.getSTATE_RECENTS_ANIMATION_CANCELED());
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public void finish() {
        LogTagBuildersKt.info(this, "finish");
        if (this.stateCallbacks != null) {
            MultiStateCallback stateCallbacks = getStateCallbacks();
            GestureState.Companion companion = GestureState.Companion;
            if (!stateCallbacks.hasState(companion.getSTATE_GESTURE_START_HOME_SCREEN())) {
                getStateCallbacks().setState(companion.getSTATE_GESTURE_END());
            }
        }
        this.dvfsManager.releaseHomeGesture();
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public void finishOnLockScreen(boolean z2) {
        LogTagBuildersKt.info(this, "finishOnLockScreen");
        moveTask(new LeashTask(null, 0.0f, new Rect(0, 0, getDisplaySize().x, getDisplaySize().y), 0.0f, 0.0f, false, 32, null));
        TopTasksDrawManager.Companion.runOnceOnEnd(new C01861(z2));
    }

    public final Context getContext() {
        return this.context;
    }

    public final Point getDisplaySize() {
        Point point = this.displaySize;
        if (point != null) {
            return point;
        }
        gi.k.Z("displaySize");
        throw null;
    }

    public final com.android.wm.shell.pip.d getPip() {
        com.android.wm.shell.pip.d dVar = this.pip;
        if (dVar != null) {
            return dVar;
        }
        gi.k.Z("pip");
        throw null;
    }

    public final Provider<RoleComponentObserver> getRoleComponentObserverProvider() {
        Provider<RoleComponentObserver> provider = this.roleComponentObserverProvider;
        if (provider != null) {
            return provider;
        }
        gi.k.Z("roleComponentObserverProvider");
        throw null;
    }

    public final CoroutineScope getScope() {
        return this.scope;
    }

    public final MultiStateCallback getStateCallbacks() {
        MultiStateCallback multiStateCallback = this.stateCallbacks;
        if (multiStateCallback != null) {
            return multiStateCallback;
        }
        gi.k.Z("stateCallbacks");
        throw null;
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public StateFlow<Boolean> getSwipeUpThresholdPassed() {
        return this.swipeUpThresholdPassed;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final int getTaskId() {
        return this.taskId;
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public void hideLeashOverlayTarget() {
        View currentRecentTarget = getSystemController().getCurrentRecentTarget();
        LeashUpdater leashUpdater = this.leashUpdater;
        if (leashUpdater != null) {
            leashUpdater.hideAppearedLeashOverlayTarget(currentRecentTarget);
        }
    }

    public final void init(int i6, Point point) {
        gi.k.m(point, "displaySize");
        LogTagBuildersKt.info(this, "init");
        this.taskId = i6;
        setDisplaySize(point);
        this.finalDrawPosition = new RectF(new Rect(0, 0, point.x, point.y));
        this.onStartedCallbacks = new ArrayList();
        this._swipeUpThresholdPassed.setValue(Boolean.FALSE);
        initStateCallbacks();
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public void launchOnRecentStarted(um.a aVar) {
        gi.k.m(aVar, "callback");
        if (this.stateCallbacks == null || !getStateCallbacks().hasState(GestureState.Companion.getSTATE_RECENTS_APPEARED())) {
            this.onRecentStartedCallbacks.add(aVar);
        } else {
            aVar.mo181invoke();
        }
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public void launchOnStart(um.c cVar) {
        gi.k.m(cVar, "callback");
        this.onStartCallbacks.add(cVar);
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public void launchOnStarted(um.a aVar) {
        gi.k.m(aVar, "callback");
        if (this.stateCallbacks == null || !getStateCallbacks().hasState(GestureState.Companion.getSTATE_RECENTS_ANIMATION_STARTED())) {
            this.onStartedCallbacks.add(aVar);
        } else {
            aVar.mo181invoke();
        }
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public void move(LeashTask leashTask) {
        gi.k.m(leashTask, "leashTask");
        if (this.stateCallbacks != null && getStateCallbacks().hasState(GestureState.Companion.getSTATE_HOME_ANIMATION_START())) {
            LogTagBuildersKt.info(this, "move return, already start home");
            return;
        }
        updateWindowAnimationProgress(leashTask.getTargetRect().bottom);
        this.finalDrawPosition = new RectF(leashTask.getTargetRect());
        if (this.stateCallbacks != null) {
            MultiStateCallback stateCallbacks = getStateCallbacks();
            GestureState.Companion companion = GestureState.Companion;
            if (stateCallbacks.hasState(companion.getSTATE_RECENTS_ANIMATION_STARTED()) && !getStateCallbacks().hasState(companion.getSTATE_RECENTS_ANIMATION_CANCELED())) {
                LogTagBuildersKt.debug(this, "move, " + leashTask.getTargetRect() + ", progress : " + leashTask.getAnimationProgress());
                moveTask(leashTask);
                return;
            }
        }
        LogTagBuildersKt.info(this, "move return");
    }

    @Override // com.honeyspace.sdk.transition.RecentsAnimation
    public void onAnimationCanceled(HashMap<Integer, ThumbnailData> map) {
        LogTagBuildersKt.info(this, "onAnimationCanceled");
        if (getSystemController().isRunning(HoneySystemController.RunningTransition.APP_LAUNCH)) {
            this._swipeUpThresholdPassed.setValue(Boolean.TRUE);
        }
        MultiStateCallback stateCallbacks = getStateCallbacks();
        GestureState.Companion companion = GestureState.Companion;
        stateCallbacks.setState(companion.getSTATE_HANDLER_INVALIDATED() | companion.getSTATE_RECENTS_ANIMATION_CANCELED());
    }

    @Override // com.honeyspace.sdk.transition.RecentsAnimation
    public void onAnimationStart(RecentsAnimationControllerCompat recentsAnimationControllerCompat, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, Rect rect, Rect rect2, RectF rectF, float f10) {
        LogTagBuildersKt.info(this, "onAnimationStart");
        MultiStateCallback stateCallbacks = getStateCallbacks();
        GestureState.Companion companion = GestureState.Companion;
        if (stateCallbacks.hasState(companion.getSTATE_RECENTS_ANIMATION_CANCELED())) {
            getStateCallbacks().setState(companion.getSTATE_RECENTS_ANIMATION_STARTED());
            LogTagBuildersKt.info(this, "onAnimationStart return by animation canceled");
            return;
        }
        ArrayList<RemoteAnimationTarget> arrayList = new ArrayList<>();
        ArrayList<RemoteAnimationTarget> arrayList2 = new ArrayList<>();
        ArrayList<RemoteAnimationTarget> arrayList3 = new ArrayList<>();
        classifyTargets(remoteAnimationTargetArr, arrayList, arrayList2, arrayList3);
        RemoteAnimationTargets remoteAnimationTargets = new RemoteAnimationTargets((RemoteAnimationTarget[]) arrayList.toArray(new RemoteAnimationTarget[arrayList.size()]), remoteAnimationTargetArr2, (RemoteAnimationTarget[]) arrayList2.toArray(new RemoteAnimationTarget[arrayList2.size()]), 1);
        remoteAnimationTargets.setLeashOverlayTarget((RemoteAnimationTarget) m.J0(0, arrayList3));
        RemoteAnimationTarget remoteAnimationTarget = (RemoteAnimationTarget) j.g1(remoteAnimationTargets.getApps());
        if (remoteAnimationTarget != null) {
            TopTasksDrawManager.Companion companion2 = TopTasksDrawManager.Companion;
            Rect maxBounds = remoteAnimationTarget.windowConfiguration.getMaxBounds();
            gi.k.l(maxBounds, "it.windowConfiguration.maxBounds");
            companion2.reset(new RectF(maxBounds));
        }
        requestScreenshotTaskForBelowTranslucentTarget(arrayList);
        getWindowBounds().update(getWindowContext());
        RecentStyler styler = getStyler();
        styler.setRecentStyleData(styler.getGesture(), this.scope, getWindowContext());
        GestureTransitionStartInfo gestureTransitionStartInfo = this.startingInfo;
        if (gestureTransitionStartInfo == null) {
            gi.k.Z("startingInfo");
            throw null;
        }
        RemoteAnimationTarget[] apps = gestureTransitionStartInfo.getFromHome() ? new RemoteAnimationTarget[0] : remoteAnimationTargets.getApps();
        Object[] array = arrayList2.toArray(new RemoteAnimationTarget[arrayList2.size()]);
        gi.k.l(array, "nonApps.toArray(arrayOfNulls(nonApps.size))");
        LeashUpdater leashUpdater = new LeashUpdater(remoteAnimationTargets, apps, (RemoteAnimationTarget[]) array, getStyler().getGesture().getValue().getSceneScale(), getStyler().getGesture().getValue().getListSceneScale(), getWindowBounds());
        startLeashControl(leashUpdater);
        this.leashUpdater = leashUpdater;
        if (rectF != null) {
            if (!(rectF.width() == 0.0f)) {
                if (!(rectF.height() == 0.0f)) {
                    LogTagBuildersKt.info(remoteAnimationTargets, "onAnimationStart, reset = " + rectF);
                    TopTasksDrawManager.Companion.reset(rectF);
                    updateWindowAnimationProgress((int) rectF.bottom);
                    this.finalDrawPosition = rectF;
                    this.finalCornerRadius = f10;
                }
            }
        }
        GestureTransitionStartInfo gestureTransitionStartInfo2 = this.startingInfo;
        if (gestureTransitionStartInfo2 == null) {
            gi.k.Z("startingInfo");
            throw null;
        }
        if (gestureTransitionStartInfo2.isRecentsStarted()) {
            getStateCallbacks().setState(companion.getSTATE_RECENTS_APPEARED());
        }
        getStateCallbacks().setState(companion.getSTATE_RECENTS_ANIMATION_STARTED());
        getSystemController().enableInputConsumer();
    }

    @Override // com.honeyspace.sdk.transition.RecentsAnimation
    public boolean onSwitchToScreenshot(Runnable runnable) {
        return RecentsAnimation.DefaultImpls.onSwitchToScreenshot(this, runnable);
    }

    @Override // com.honeyspace.sdk.transition.RecentsAnimation
    public void onTasksAppeared(RemoteAnimationTarget[] remoteAnimationTargetArr) {
        gi.k.m(remoteAnimationTargetArr, "app");
        LogTagBuildersKt.info(this, "onTasksAppeared");
        for (RemoteAnimationTarget remoteAnimationTarget : remoteAnimationTargetArr) {
            if (remoteAnimationTarget.windowConfiguration.getActivityType() == 3) {
                final View currentRecentTarget = getSystemController().getCurrentRecentTarget();
                LeashUpdater leashUpdater = this.leashUpdater;
                if (leashUpdater != null) {
                    leashUpdater.setAppearedRecentTarget(remoteAnimationTarget);
                }
                LeashUpdater leashUpdater2 = this.leashUpdater;
                if (leashUpdater2 != null) {
                    leashUpdater2.showAppearedRecentTarget(currentRecentTarget);
                }
                if (currentRecentTarget != null) {
                    currentRecentTarget.post(new Runnable() { // from class: com.honeyspace.gesture.recentsanimation.c
                        @Override // java.lang.Runnable
                        public final void run() {
                            RecentsAnimationManager.onTasksAppeared$lambda$22(this.f6245e, currentRecentTarget);
                        }
                    });
                }
                LogTagBuildersKt.info(this, "onTasksAppeared, set to recent remote target");
                getStateCallbacks().setState(GestureState.Companion.getSTATE_RECENTS_APPEARED());
                return;
            }
            if (remoteAnimationTarget.windowConfiguration.getActivityType() == 2) {
                GestureTransitionStartInfo gestureTransitionStartInfo = this.startingInfo;
                if (gestureTransitionStartInfo == null) {
                    gi.k.Z("startingInfo");
                    throw null;
                }
                if (!gestureTransitionStartInfo.isDefaultHome()) {
                    LeashUpdater leashUpdater3 = this.leashUpdater;
                    if (leashUpdater3 != null) {
                        leashUpdater3.showAppearedTargets(this.targetView, remoteAnimationTargetArr);
                    }
                    LogTagBuildersKt.info(this, "onTasksAppeared, 3rd party launcher");
                    if (ValueAnimator.areAnimatorsEnabled()) {
                        return;
                    }
                    finishController(false, false);
                    return;
                }
                GestureTransitionStartInfo gestureTransitionStartInfo2 = this.startingInfo;
                if (gestureTransitionStartInfo2 == null) {
                    gi.k.Z("startingInfo");
                    throw null;
                }
                if (gestureTransitionStartInfo2.getByKey()) {
                    continue;
                } else {
                    GestureTransitionStartInfo gestureTransitionStartInfo3 = this.startingInfo;
                    if (gestureTransitionStartInfo3 == null) {
                        gi.k.Z("startingInfo");
                        throw null;
                    }
                    if (gestureTransitionStartInfo3.isRecentsStarted()) {
                        LogTagBuildersKt.info(this, "onTasksAppeared, launcher");
                        View currentRootTarget = getSystemController().getCurrentRootTarget();
                        LeashUpdater leashUpdater4 = this.leashUpdater;
                        if (leashUpdater4 != null) {
                            leashUpdater4.showAppearedTargets(currentRootTarget, remoteAnimationTargetArr);
                        }
                        LeashUpdater leashUpdater5 = this.leashUpdater;
                        if (leashUpdater5 != null) {
                            leashUpdater5.hideRecentTarget(currentRootTarget);
                            return;
                        }
                        return;
                    }
                }
            }
        }
        LeashUpdater leashUpdater6 = this.leashUpdater;
        if (leashUpdater6 != null && (remoteAnimationTargetArr.length > 1 || leashUpdater6.getApps().length > 1)) {
            View currentRootTarget2 = getSystemController().getCurrentRootTarget();
            leashUpdater6.showAppearedTargets(currentRootTarget2, remoteAnimationTargetArr);
            leashUpdater6.hideHomeTarget(currentRootTarget2);
            leashUpdater6.hideAppearedLeashOverlayTarget(currentRootTarget2);
        }
        finishController(false, false);
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public void repeatOnCancel(um.a aVar) {
        gi.k.m(aVar, "callback");
        this.onCancelCallbacks.add(aVar);
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public void repeatOnFinish(um.a aVar) {
        gi.k.m(aVar, "callback");
        this.onFinishCallbacks.add(aVar);
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public void repeatOnTopDrawUpdate(um.c cVar) {
        gi.k.m(cVar, "callback");
        this.topTasksDrawCallback = cVar;
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public void runOnScreenshotTaskFinish(e eVar) {
        gi.k.m(eVar, "callback");
        this.onScreenshotFinishCallbacks.add(eVar);
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public void screenshotTasks(List<Integer> list) {
        gi.k.m(list, "taskIds");
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.transitionDispatcher, null, new C01901(list, this, null), 2, null);
    }

    public final void setDisplaySize(Point point) {
        gi.k.m(point, "<set-?>");
        this.displaySize = point;
    }

    public final void setPip(com.android.wm.shell.pip.d dVar) {
        gi.k.m(dVar, "<set-?>");
        this.pip = dVar;
    }

    public final void setRoleComponentObserverProvider(Provider<RoleComponentObserver> provider) {
        gi.k.m(provider, "<set-?>");
        this.roleComponentObserverProvider = provider;
    }

    public final void setStateCallbacks(MultiStateCallback multiStateCallback) {
        gi.k.m(multiStateCallback, "<set-?>");
        this.stateCallbacks = multiStateCallback;
    }

    public final void setTaskId(int i6) {
        this.taskId = i6;
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public void start(int i6, Point point, boolean z2) {
        n nVar;
        gi.k.m(point, "displaySize");
        LogTagBuildersKt.info(this, "start");
        this.dvfsManager.boostHomeGesture();
        if (this.stateCallbacks != null) {
            MultiStateCallback stateCallbacks = getStateCallbacks();
            GestureState.Companion companion = GestureState.Companion;
            if (stateCallbacks.hasState(companion.getSTATE_RECENTS_ANIMATION_STARTED()) && !getStateCallbacks().hasState(companion.getSTATE_RECENTS_ANIMATION_FINISHED())) {
                LogTagBuildersKt.info(this, "gesture restarted: " + this.endTarget);
                GestureEndTarget gestureEndTarget = this.endTarget;
                GestureEndTarget.Companion companion2 = GestureEndTarget.Companion;
                onSettledOnTarget(gi.k.d(gestureEndTarget, companion2.getHOME()), gi.k.d(this.endTarget, companion2.getHOME()));
            }
        }
        init(i6, point);
        getStateCallbacks().setState(z2 ? GestureState.Companion.getSTATE_GESTURE_START_BYKEY() : GestureState.Companion.getSTATE_GESTURE_START());
        List<um.c> list = this.onStartCallbacks;
        do {
            Object objA0 = l.A0(list);
            if (objA0 != null) {
                ((um.c) objA0).invoke(Integer.valueOf(i6));
                nVar = n.f17980a;
            } else {
                nVar = null;
            }
        } while (nVar != null);
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public void startHomeQuickSwitchAnimation(float f10, boolean z2) {
        getSystemController().startHomeQuickSwitchAnimation(f10, z2);
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public void startHomeScreen() {
        LogTagBuildersKt.info(this, "startHomeScreen");
        this.endTarget = GestureEndTarget.Companion.getHOME();
        getStateCallbacks().setState(GestureState.Companion.getSTATE_GESTURE_START_HOME_SCREEN());
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public void startRecentsActivity() {
        getStateCallbacks().setState(GestureState.Companion.getSTATE_START_RECENTS_ACTIVITY());
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public void startRecentsScreen() {
        LogTagBuildersKt.info(this, "startRecentsScreen");
        this.endTarget = GestureEndTarget.Companion.getRECENTS();
        getStateCallbacks().setState(GestureState.Companion.getSTATE_GESTURE_START_RECENTS_SCREEN());
    }

    @Override // com.honeyspace.gesture.recentsanimation.RecentsAnimationAction
    public void wallpaperAnimatorStart() {
        LogTagBuildersKt.info(this, "wallpaperAnimatorStart");
        WallpaperAnimator.closeStart$default(this.wallpaperAnimator, getWindowBounds().getBounds(), 0L, null, false, 14, null);
    }

    public final class GestureTransitionStartInfo {
        private final boolean byKey;
        private final boolean fromHome;
        private final boolean isDefaultHome;
        private final boolean isLauncherStarted;
        private final boolean isRecentsStarted;
        private final boolean isRecentsVisible;
        private final boolean playHomeToRecentAnimation;
        private final ComponentName topComponentName;

        public GestureTransitionStartInfo(boolean z2, boolean z3, boolean z9, boolean z10, boolean z11, ComponentName componentName) {
            this.byKey = z2;
            this.isRecentsStarted = z3;
            this.isRecentsVisible = z9;
            this.fromHome = z10;
            this.isDefaultHome = z11;
            this.topComponentName = componentName;
            this.isLauncherStarted = !z3;
            this.playHomeToRecentAnimation = z10 && z3 && z2;
        }

        public final boolean getByKey() {
            return this.byKey;
        }

        public final boolean getFromHome() {
            return this.fromHome;
        }

        public final boolean getPlayHomeToRecentAnimation() {
            return this.playHomeToRecentAnimation;
        }

        public final ComponentName getTopComponentName() {
            return this.topComponentName;
        }

        public final boolean isDefaultHome() {
            return this.isDefaultHome;
        }

        public final boolean isLauncherStarted() {
            return this.isLauncherStarted;
        }

        public final boolean isRecentsStarted() {
            return this.isRecentsStarted;
        }

        public final boolean isRecentsVisible() {
            return this.isRecentsVisible;
        }

        public /* synthetic */ GestureTransitionStartInfo(RecentsAnimationManager recentsAnimationManager, boolean z2, boolean z3, boolean z9, boolean z10, boolean z11, ComponentName componentName, int i6, f fVar) {
            this((i6 & 1) != 0 ? false : z2, (i6 & 2) == 0 ? z3 : false, (i6 & 4) != 0 ? recentsAnimationManager.getSystemController().isRecentsVisible() : z9, (i6 & 8) != 0 ? recentsAnimationManager.topTaskUseCase.isHomeTask() : z10, (i6 & 16) != 0 ? recentsAnimationManager.getRoleComponentObserver().isDefaultHome() : z11, (i6 & 32) != 0 ? recentsAnimationManager.topTaskUseCase.getTopTask().topActivity : componentName);
        }
    }
}
