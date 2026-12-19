package com.honeyspace.transition;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.app.Activity;
import android.app.ActivityOptions;
import android.app.PendingIntent;
import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.pm.LauncherApps;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Message;
import android.os.Messenger;
import android.os.Parcelable;
import android.os.Process;
import android.os.RemoteException;
import android.os.SystemClock;
import android.os.SystemProperties;
import android.view.Display;
import android.view.IRecentsAnimationController;
import android.view.IRecentsAnimationRunner;
import android.view.IRemoteAnimationRunner;
import android.view.RemoteAnimationAdapter;
import android.view.RemoteAnimationTarget;
import android.view.SurfaceControl;
import android.view.View;
import android.view.Window;
import android.widget.Toast;
import android.window.IRemoteTransition;
import android.window.PictureInPictureSurfaceTransaction;
import android.window.RemoteTransition;
import android.window.TaskSnapshot;
import android.window.TransitionFilter;
import androidx.fragment.app.y;
import androidx.lifecycle.DefaultLifecycleObserver;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleObserver;
import androidx.lifecycle.LifecycleOwner;
import bn.o;
import com.android.systemui.shared.launcher.ActivityOptionsCompat;
import com.android.systemui.shared.launcher.ContextCompat;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.recents.model.ThumbnailData;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.android.systemui.shared.system.QuickStepContract;
import com.android.systemui.shared.system.RecentsAnimationControllerCompat;
import com.android.systemui.shared.system.RecentsAnimationListener;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.performance.JankWrapper;
import com.honeyspace.common.reflection.ContextReflection;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.DisplayHelper;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.RecentScreen;
import com.honeyspace.sdk.SemWrapperKt;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.sdk.transition.ContentsAnimation;
import com.honeyspace.sdk.transition.RecentsAnimation;
import com.honeyspace.sdk.transition.ShellTransition;
import com.honeyspace.sdk.transition.ShellTransitions;
import com.honeyspace.transition.anim.AnimationResult;
import com.honeyspace.transition.anim.BaseAppTransition;
import com.honeyspace.transition.anim.ContentsAnimator;
import com.honeyspace.transition.anim.WallpaperAnimator;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.transition.data.WidgetConfigInfoHolder;
import com.honeyspace.transition.delegate.CancelAnimationDelegate;
import com.honeyspace.transition.delegate.HomePipAnimationDelegate;
import com.honeyspace.transition.delegate.ShellAnimationDelegate;
import com.honeyspace.transition.delegate.TaskLaunchAnimationDelegate;
import com.honeyspace.transition.delegate.TopTasksDrawManager;
import com.honeyspace.transition.floating.FloatingIconView;
import com.honeyspace.transition.remote.RecentsAnimationController;
import com.honeyspace.transition.utils.ActivityOptionsWrapper;
import com.honeyspace.transition.utils.ObjectWrapper;
import com.honeyspace.transition.utils.RunnableList;
import com.honeyspace.transition.utils.TaskRestartedDuringLaunchListener;
import com.honeyspace.transition.utils.TransitionUtils;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.Collection;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CancellationException;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.q;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.n;
import nm.u;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
@HoneySpaceScoped
public final class ShellTransitionManager implements LogTag, CancelAnimationDelegate {
    static final /* synthetic */ o[] $$delegatedProperties;
    private static final String ACTIVITY_ALIAS_TARGET_ACTIVITY_NAME = "com.sec.android.app.launcher.Launcher";
    private static final float ANIMATION_MIN_PROGRESS = 0.3f;
    public static final String CONTROL_REMOTE_APP_TRANSITION_PERMISSION = "android.permission.CONTROL_REMOTE_APP_TRANSITION_ANIMATIONS";
    public static final Companion Companion;
    private static final boolean ENABLE_SHELL_TRANSITIONS;
    private static final String FORCE_LAUNCH_TASK_ON_HOME = "android.activity.forceLaunchTaskOnHome";
    private static final int INVALID_TASK_ID = -1;
    private static final String KEY_REMOTE_TRANSITION = "remote_transition";
    private static final ComponentName LAUNCHER_COMPONENT_NAME;
    private static final String LAUNCHER_PACKAGE_NAME = "com.sec.android.app.launcher";
    private static final int ONE_UI_VERSION_5_1_1_SEM_PLATFORM_INT = 140500;
    private static final int STAGE_POSITION_UNDEFINED = -1;
    private static final MutableStateFlow<Boolean> transitionRunning;
    private ShellAnimationDelegate appCloseDelegate;
    private ShellAnimationRunner appCloseRunner;
    private RemoteTransition appCloseTransition;
    private CancelClosingTransitionInfo cancelCloseTransitionInfo;
    private ClosingTransitionInfo closeGestureTransitionInfo;
    private final ContentsAnimator contentsAnimator;
    private final Context context;
    private final DisplayHelper displayHelper;
    private final mm.d factory$delegate;
    private ShellAnimationDelegate homePipDelegate;
    private boolean isRunningGestureTransition;
    private LifecycleObserver lifecycleObserver;
    private final CoroutineDispatcher mainDispatcher;
    private final CoroutineDispatcher mainImmediateDispatcher;
    private OpeningTransitionInfo openTransitionInfo;
    private final PendingIntent pendingIntent;

    @Inject
    public ShellTransitions proxy;
    private final g5.d recentTasks;
    private RecentsAnimationController recentsAnimationController;
    private ShellAnimationRunner recentsCloseRunner;
    private RemoteTransition recentsCloseTransition;
    private RunnableList restRunnableList;
    private final CoroutineScope scope;

    @Inject
    public HoneyScreenManager screenMgr;
    private final HoneySharedData sharedData;
    private final HoneySpaceInfo spaceInfo;
    private final com.android.wm.shell.splitscreen.d splitScreen;
    private final com.android.wm.shell.startingsurface.d startingWindow;
    private final StartingWindowListener startingWindowListener;
    private final String tag;
    private LinkedHashMap<Integer, mm.f> taskStartParams;
    private final CoroutineDispatcher transitionDispatcher;
    private final Map<String, BaseAppTransition> transitionMap;
    public AppTransitionParams.TransitionParams transitionParams;
    private final WallpaperAnimator wallpaperAnimator;
    private WidgetConfigInfoHolder widgetConfigInfoHolder;

    public static final class CancelClosingTransitionInfo {
        private Animator animator;
        private final ShellAnimationDelegate closeDelegate;

        /* JADX WARN: Multi-variable type inference failed */
        public CancelClosingTransitionInfo() {
            this(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0);
        }

        public static /* synthetic */ CancelClosingTransitionInfo copy$default(CancelClosingTransitionInfo cancelClosingTransitionInfo, ShellAnimationDelegate shellAnimationDelegate, Animator animator, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                shellAnimationDelegate = cancelClosingTransitionInfo.closeDelegate;
            }
            if ((i6 & 2) != 0) {
                animator = cancelClosingTransitionInfo.animator;
            }
            return cancelClosingTransitionInfo.copy(shellAnimationDelegate, animator);
        }

        public final ShellAnimationDelegate component1() {
            return this.closeDelegate;
        }

        public final Animator component2() {
            return this.animator;
        }

        public final CancelClosingTransitionInfo copy(ShellAnimationDelegate shellAnimationDelegate, Animator animator) {
            return new CancelClosingTransitionInfo(shellAnimationDelegate, animator);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof CancelClosingTransitionInfo)) {
                return false;
            }
            CancelClosingTransitionInfo cancelClosingTransitionInfo = (CancelClosingTransitionInfo) obj;
            return k.d(this.closeDelegate, cancelClosingTransitionInfo.closeDelegate) && k.d(this.animator, cancelClosingTransitionInfo.animator);
        }

        public final Animator getAnimator() {
            return this.animator;
        }

        public final ShellAnimationDelegate getCloseDelegate() {
            return this.closeDelegate;
        }

        public int hashCode() {
            ShellAnimationDelegate shellAnimationDelegate = this.closeDelegate;
            int iHashCode = (shellAnimationDelegate == null ? 0 : shellAnimationDelegate.hashCode()) * 31;
            Animator animator = this.animator;
            return iHashCode + (animator != null ? animator.hashCode() : 0);
        }

        public final void setAnimator(Animator animator) {
            this.animator = animator;
        }

        public String toString() {
            return "CancelClosingTransitionInfo(closeDelegate=" + this.closeDelegate + ", animator=" + this.animator + ")";
        }

        public CancelClosingTransitionInfo(ShellAnimationDelegate shellAnimationDelegate, Animator animator) {
            this.closeDelegate = shellAnimationDelegate;
            this.animator = animator;
        }

        public /* synthetic */ CancelClosingTransitionInfo(ShellAnimationDelegate shellAnimationDelegate, Animator animator, int i6, kotlin.jvm.internal.f fVar) {
            this((i6 & 1) != 0 ? null : shellAnimationDelegate, (i6 & 2) != 0 ? null : animator);
        }
    }

    public static final class ClosingTransitionInfo {
        private Animator animator;
        private final ShellAnimationDelegate closeDelegate;
        private Runnable closeTransitionEndCallback;
        private final ComponentName componentName;
        private Runnable startRecentsTransitionCallback;
        private Runnable startShellTransitionCallback;

        public ClosingTransitionInfo() {
            this(null, null, null, null, null, null, 63, null);
        }

        public static /* synthetic */ ClosingTransitionInfo copy$default(ClosingTransitionInfo closingTransitionInfo, ComponentName componentName, Runnable runnable, Runnable runnable2, Runnable runnable3, ShellAnimationDelegate shellAnimationDelegate, Animator animator, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                componentName = closingTransitionInfo.componentName;
            }
            if ((i6 & 2) != 0) {
                runnable = closingTransitionInfo.startShellTransitionCallback;
            }
            Runnable runnable4 = runnable;
            if ((i6 & 4) != 0) {
                runnable2 = closingTransitionInfo.startRecentsTransitionCallback;
            }
            Runnable runnable5 = runnable2;
            if ((i6 & 8) != 0) {
                runnable3 = closingTransitionInfo.closeTransitionEndCallback;
            }
            Runnable runnable6 = runnable3;
            if ((i6 & 16) != 0) {
                shellAnimationDelegate = closingTransitionInfo.closeDelegate;
            }
            ShellAnimationDelegate shellAnimationDelegate2 = shellAnimationDelegate;
            if ((i6 & 32) != 0) {
                animator = closingTransitionInfo.animator;
            }
            return closingTransitionInfo.copy(componentName, runnable4, runnable5, runnable6, shellAnimationDelegate2, animator);
        }

        public final ComponentName component1() {
            return this.componentName;
        }

        public final Runnable component2() {
            return this.startShellTransitionCallback;
        }

        public final Runnable component3() {
            return this.startRecentsTransitionCallback;
        }

        public final Runnable component4() {
            return this.closeTransitionEndCallback;
        }

        public final ShellAnimationDelegate component5() {
            return this.closeDelegate;
        }

        public final Animator component6() {
            return this.animator;
        }

        public final ClosingTransitionInfo copy(ComponentName componentName, Runnable runnable, Runnable runnable2, Runnable runnable3, ShellAnimationDelegate shellAnimationDelegate, Animator animator) {
            return new ClosingTransitionInfo(componentName, runnable, runnable2, runnable3, shellAnimationDelegate, animator);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof ClosingTransitionInfo)) {
                return false;
            }
            ClosingTransitionInfo closingTransitionInfo = (ClosingTransitionInfo) obj;
            return k.d(this.componentName, closingTransitionInfo.componentName) && k.d(this.startShellTransitionCallback, closingTransitionInfo.startShellTransitionCallback) && k.d(this.startRecentsTransitionCallback, closingTransitionInfo.startRecentsTransitionCallback) && k.d(this.closeTransitionEndCallback, closingTransitionInfo.closeTransitionEndCallback) && k.d(this.closeDelegate, closingTransitionInfo.closeDelegate) && k.d(this.animator, closingTransitionInfo.animator);
        }

        public final Animator getAnimator() {
            return this.animator;
        }

        public final ShellAnimationDelegate getCloseDelegate() {
            return this.closeDelegate;
        }

        public final Runnable getCloseTransitionEndCallback() {
            return this.closeTransitionEndCallback;
        }

        public final ComponentName getComponentName() {
            return this.componentName;
        }

        public final Runnable getStartRecentsTransitionCallback() {
            return this.startRecentsTransitionCallback;
        }

        public final Runnable getStartShellTransitionCallback() {
            return this.startShellTransitionCallback;
        }

        public int hashCode() {
            ComponentName componentName = this.componentName;
            int iHashCode = (componentName == null ? 0 : componentName.hashCode()) * 31;
            Runnable runnable = this.startShellTransitionCallback;
            int iHashCode2 = (iHashCode + (runnable == null ? 0 : runnable.hashCode())) * 31;
            Runnable runnable2 = this.startRecentsTransitionCallback;
            int iHashCode3 = (iHashCode2 + (runnable2 == null ? 0 : runnable2.hashCode())) * 31;
            Runnable runnable3 = this.closeTransitionEndCallback;
            int iHashCode4 = (iHashCode3 + (runnable3 == null ? 0 : runnable3.hashCode())) * 31;
            ShellAnimationDelegate shellAnimationDelegate = this.closeDelegate;
            int iHashCode5 = (iHashCode4 + (shellAnimationDelegate == null ? 0 : shellAnimationDelegate.hashCode())) * 31;
            Animator animator = this.animator;
            return iHashCode5 + (animator != null ? animator.hashCode() : 0);
        }

        public final void setAnimator(Animator animator) {
            this.animator = animator;
        }

        public final void setCloseTransitionEndCallback(Runnable runnable) {
            this.closeTransitionEndCallback = runnable;
        }

        public final void setStartRecentsTransitionCallback(Runnable runnable) {
            this.startRecentsTransitionCallback = runnable;
        }

        public final void setStartShellTransitionCallback(Runnable runnable) {
            this.startShellTransitionCallback = runnable;
        }

        public String toString() {
            return "ClosingTransitionInfo(componentName=" + this.componentName + ", startShellTransitionCallback=" + this.startShellTransitionCallback + ", startRecentsTransitionCallback=" + this.startRecentsTransitionCallback + ", closeTransitionEndCallback=" + this.closeTransitionEndCallback + ", closeDelegate=" + this.closeDelegate + ", animator=" + this.animator + ")";
        }

        public ClosingTransitionInfo(ComponentName componentName, Runnable runnable, Runnable runnable2, Runnable runnable3, ShellAnimationDelegate shellAnimationDelegate, Animator animator) {
            this.componentName = componentName;
            this.startShellTransitionCallback = runnable;
            this.startRecentsTransitionCallback = runnable2;
            this.closeTransitionEndCallback = runnable3;
            this.closeDelegate = shellAnimationDelegate;
            this.animator = animator;
        }

        public /* synthetic */ ClosingTransitionInfo(ComponentName componentName, Runnable runnable, Runnable runnable2, Runnable runnable3, ShellAnimationDelegate shellAnimationDelegate, Animator animator, int i6, kotlin.jvm.internal.f fVar) {
            this((i6 & 1) != 0 ? null : componentName, (i6 & 2) != 0 ? null : runnable, (i6 & 4) != 0 ? null : runnable2, (i6 & 8) != 0 ? null : runnable3, (i6 & 16) != 0 ? null : shellAnimationDelegate, (i6 & 32) != 0 ? null : animator);
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }

        public final MutableStateFlow<Boolean> getTransitionRunning() {
            return ShellTransitionManager.transitionRunning;
        }
    }

    public static final class MultiWindowService implements LogTag {
        private static boolean isConnected;
        private static Messenger messenger;
        public static final MultiWindowService INSTANCE = new MultiWindowService();
        private static final String tag = "MultiWindowService";
        private static final ComponentName multiWindowComponent = new ComponentName("com.android.systemui", "com.android.wm.shell.splitscreen.SplitScreenProxyService");
        private static final ServiceConnection serviceConnection = new ServiceConnection() { // from class: com.honeyspace.transition.ShellTransitionManager$MultiWindowService$serviceConnection$1
            @Override // android.content.ServiceConnection
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                ShellTransitionManager.MultiWindowService multiWindowService = ShellTransitionManager.MultiWindowService.INSTANCE;
                ShellTransitionManager.MultiWindowService.messenger = new Messenger(iBinder);
            }

            @Override // android.content.ServiceConnection
            public void onServiceDisconnected(ComponentName componentName) {
                ShellTransitionManager.MultiWindowService.messenger = null;
            }
        };

        private MultiWindowService() {
        }

        public final void bind(Context context) {
            k.m(context, "context");
            if (isConnected) {
                return;
            }
            isConnected = context.bindServiceAsUser(new Intent().setComponent(multiWindowComponent), serviceConnection, 1, UserHandleWrapper.INSTANCE.getUserHandle(0));
        }

        @Override // com.honeyspace.common.log.LogTag
        public String getTag() {
            return tag;
        }

        public final void startPairActivity(Context context, Message message) {
            Messenger messenger2;
            k.m(context, "context");
            k.m(message, "message");
            if (!isConnected || (messenger2 = messenger) == null) {
                bind(context);
                return;
            }
            if (messenger2 != null) {
                try {
                    messenger2.send(message);
                } catch (RemoteException e3) {
                    LogTagBuildersKt.errorInfo(INSTANCE, "failed to start pair activity " + e3);
                }
            }
        }
    }

    public final class OpeningTransitionInfo {
        private MutableStateFlow<Boolean> animationOngoing;
        private Job animationOngoingJob;
        private final um.a endCallback;
        private Job openCallbackWaitingJob;
        private final ShellAnimationDelegate openDelegate;
        private boolean openOngoing;
        private final CoroutineScope scope;
        final /* synthetic */ ShellTransitionManager this$0;
        private final ShellTransition.Type type;

        /* JADX INFO: renamed from: com.honeyspace.transition.ShellTransitionManager$OpeningTransitionInfo$1, reason: invalid class name */
        @DebugMetadata(c = "com.honeyspace.transition.ShellTransitionManager$OpeningTransitionInfo$1", f = "ShellTransitionManager.kt", i = {}, l = {1362}, m = "invokeSuspend", n = {}, s = {})
        public static final class AnonymousClass1 extends SuspendLambda implements um.e {
            int label;
            final /* synthetic */ ShellTransitionManager this$1;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(ShellTransitionManager shellTransitionManager, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.this$1 = shellTransitionManager;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return OpeningTransitionInfo.this.new AnonymousClass1(this.this$1, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i6 = this.label;
                if (i6 == 0) {
                    uh.a.l0(obj);
                    MutableStateFlow<Boolean> animationOngoing = OpeningTransitionInfo.this.getAnimationOngoing();
                    final ShellTransitionManager shellTransitionManager = this.this$1;
                    final OpeningTransitionInfo openingTransitionInfo = OpeningTransitionInfo.this;
                    FlowCollector<? super Boolean> flowCollector = new FlowCollector() { // from class: com.honeyspace.transition.ShellTransitionManager.OpeningTransitionInfo.1.1

                        /* JADX INFO: renamed from: com.honeyspace.transition.ShellTransitionManager$OpeningTransitionInfo$1$1$1, reason: invalid class name and collision with other inner class name */
                        @DebugMetadata(c = "com.honeyspace.transition.ShellTransitionManager$OpeningTransitionInfo$1$1$1", f = "ShellTransitionManager.kt", i = {0}, l = {1369}, m = "invokeSuspend", n = {"$this$launch"}, s = {"L$0"})
                        public static final class C00481 extends SuspendLambda implements um.e {
                            private /* synthetic */ Object L$0;
                            int label;
                            final /* synthetic */ ShellTransitionManager this$0;
                            final /* synthetic */ OpeningTransitionInfo this$1;

                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            public C00481(ShellTransitionManager shellTransitionManager, OpeningTransitionInfo openingTransitionInfo, Continuation<? super C00481> continuation) {
                                super(2, continuation);
                                this.this$0 = shellTransitionManager;
                                this.this$1 = openingTransitionInfo;
                            }

                            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                                C00481 c00481 = new C00481(this.this$0, this.this$1, continuation);
                                c00481.L$0 = obj;
                                return c00481;
                            }

                            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                            public final Object invokeSuspend(Object obj) {
                                CoroutineScope coroutineScope;
                                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                                int i6 = this.label;
                                if (i6 == 0) {
                                    uh.a.l0(obj);
                                    CoroutineScope coroutineScope2 = (CoroutineScope) this.L$0;
                                    this.L$0 = coroutineScope2;
                                    this.label = 1;
                                    if (DelayKt.delay(500L, this) == coroutine_suspended) {
                                        return coroutine_suspended;
                                    }
                                    coroutineScope = coroutineScope2;
                                } else {
                                    if (i6 != 1) {
                                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                                    }
                                    coroutineScope = (CoroutineScope) this.L$0;
                                    uh.a.l0(obj);
                                }
                                LogTagBuildersKt.info(this.this$0, "open timeout end");
                                this.this$1.setOpenOngoing(false);
                                this.this$1.endCallback.mo181invoke();
                                CoroutineScopeKt.cancel$default(coroutineScope, null, 1, null);
                                Job job = this.this$1.animationOngoingJob;
                                if (job != null) {
                                    Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                                }
                                return n.f17980a;
                            }

                            @Override // um.e
                            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                                return ((C00481) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
                            }
                        }

                        @Override // kotlinx.coroutines.flow.FlowCollector
                        public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                            return emit(((Boolean) obj2).booleanValue(), (Continuation<? super n>) continuation);
                        }

                        public final Object emit(boolean z2, Continuation<? super n> continuation) {
                            if (z2) {
                                LogTagBuildersKt.info(shellTransitionManager, "open animation start");
                                Job job = openingTransitionInfo.openCallbackWaitingJob;
                                if (job != null) {
                                    Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                                }
                            } else if (openingTransitionInfo.openCallbackWaitingJob == null) {
                                LogTagBuildersKt.info(shellTransitionManager, "open start");
                                OpeningTransitionInfo openingTransitionInfo2 = openingTransitionInfo;
                                openingTransitionInfo2.openCallbackWaitingJob = BuildersKt__Builders_commonKt.launch$default(openingTransitionInfo2.scope, null, null, new C00481(shellTransitionManager, openingTransitionInfo, null), 3, null);
                            } else {
                                LogTagBuildersKt.info(shellTransitionManager, "open normal end");
                                openingTransitionInfo.setOpenOngoing(false);
                                openingTransitionInfo.endCallback.mo181invoke();
                                Job job2 = openingTransitionInfo.animationOngoingJob;
                                if (job2 != null) {
                                    Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
                                }
                            }
                            return n.f17980a;
                        }
                    };
                    this.label = 1;
                    if (animationOngoing.collect(flowCollector, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i6 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj);
                }
                throw new y();
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        public OpeningTransitionInfo(ShellTransitionManager shellTransitionManager, CoroutineScope coroutineScope, ShellAnimationDelegate shellAnimationDelegate, ShellTransition.Type type, um.a aVar) {
            k.m(coroutineScope, "scope");
            k.m(shellAnimationDelegate, "openDelegate");
            k.m(type, SALogging.Constants.Detail.KEY_TYPE);
            k.m(aVar, "endCallback");
            this.this$0 = shellTransitionManager;
            this.scope = coroutineScope;
            this.openDelegate = shellAnimationDelegate;
            this.type = type;
            this.endCallback = aVar;
            this.animationOngoing = StateFlowKt.MutableStateFlow(Boolean.FALSE);
            this.openOngoing = true;
            this.animationOngoingJob = BuildersKt__Builders_commonKt.launch$default(coroutineScope, shellTransitionManager.mainImmediateDispatcher, null, new AnonymousClass1(shellTransitionManager, null), 2, null);
        }

        public final MutableStateFlow<Boolean> getAnimationOngoing() {
            return this.animationOngoing;
        }

        public final float getCornerRadius() {
            return this.animationOngoing.getValue().booleanValue() ? this.openDelegate.getCornerRadius() : QuickStepContract.getWindowCornerRadius(this.this$0.context);
        }

        public final RectF getCurrentRect() {
            return this.animationOngoing.getValue().booleanValue() ? this.openDelegate.getCurrentRect() : new RectF();
        }

        public final ShellAnimationDelegate getOpenDelegate() {
            return this.openDelegate;
        }

        public final boolean getOpenOngoing() {
            return this.openOngoing;
        }

        public final mm.f getProgress() {
            return this.animationOngoing.getValue().booleanValue() ? this.openDelegate.getProgress() : new mm.f(Float.valueOf(0.0f), 0L);
        }

        public final ShellTransition.Type getType() {
            return this.type;
        }

        public final void setAnimationOngoing(MutableStateFlow<Boolean> mutableStateFlow) {
            k.m(mutableStateFlow, "<set-?>");
            this.animationOngoing = mutableStateFlow;
        }

        public final void setOpenOngoing(boolean z2) {
            this.openOngoing = z2;
        }
    }

    public static final class StartingWindowListener extends com.android.wm.shell.startingsurface.f {
        private int bgColor;
        private ShellTransitionManager transitionManager;

        public StartingWindowListener(ShellTransitionManager shellTransitionManager) {
            this.transitionManager = shellTransitionManager;
        }

        public final int getBackgroundColor() {
            return this.bgColor;
        }

        public final int getBgColor() {
            return this.bgColor;
        }

        @Override // com.android.wm.shell.startingsurface.g
        public void onTaskLaunching(int i6, int i10, int i11) {
            LinkedHashMap linkedHashMap;
            ShellTransitionManager shellTransitionManager = this.transitionManager;
            if (shellTransitionManager != null && (linkedHashMap = shellTransitionManager.taskStartParams) != null) {
            }
            this.bgColor = i11;
        }

        public final void setBgColor(int i6) {
            this.bgColor = i6;
        }

        public final void setTransitionManager(ShellTransitionManager shellTransitionManager) {
            this.transitionManager = shellTransitionManager;
        }
    }

    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;
        public static final /* synthetic */ int[] $EnumSwitchMapping$1;

        static {
            int[] iArr = new int[ShellTransition.Type.values().length];
            try {
                iArr[ShellTransition.Type.TASK_LAUNCH.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[ShellTransition.Type.APP_CLOSE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[ShellTransition.Type.RECENTS_CLOSE_REGISTER.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            $EnumSwitchMapping$0 = iArr;
            int[] iArr2 = new int[HoneySystemController.RunningTransition.values().length];
            try {
                iArr2[HoneySystemController.RunningTransition.APP_CLOSE_BY_GESTURE.ordinal()] = 1;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr2[HoneySystemController.RunningTransition.CONTENT.ordinal()] = 2;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr2[HoneySystemController.RunningTransition.APP_LAUNCH.ordinal()] = 3;
            } catch (NoSuchFieldError unused6) {
            }
            $EnumSwitchMapping$1 = iArr2;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.ShellTransitionManager$duration$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.transition.ShellTransitionManager$duration$1", f = "ShellTransitionManager.kt", i = {0}, l = {1452}, m = "invokeSuspend", n = {"$this$launch"}, s = {"L$0"})
    public static final class C02211 extends SuspendLambda implements um.e {
        final /* synthetic */ long $timeMs;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02211(long j10, Continuation<? super C02211> continuation) {
            super(2, continuation);
            this.$timeMs = j10;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            C02211 c02211 = new C02211(this.$timeMs, continuation);
            c02211.L$0 = obj;
            return c02211;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            CoroutineScope coroutineScope;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                CoroutineScope coroutineScope2 = (CoroutineScope) this.L$0;
                long j10 = this.$timeMs;
                this.L$0 = coroutineScope2;
                this.label = 1;
                if (DelayKt.delay(j10, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                coroutineScope = coroutineScope2;
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                coroutineScope = (CoroutineScope) this.L$0;
                uh.a.l0(obj);
            }
            CoroutineScopeKt.cancel$default(coroutineScope, null, 1, null);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02211) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.ShellTransitionManager$finishRunningTransition$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.transition.ShellTransitionManager$finishRunningTransition$1", f = "ShellTransitionManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02221 extends SuspendLambda implements um.e {
        int label;

        public C02221(Continuation<? super C02221> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return ShellTransitionManager.this.new C02221(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            ClosingTransitionInfo closingTransitionInfo = ShellTransitionManager.this.closeGestureTransitionInfo;
            if (closingTransitionInfo != null) {
                ShellAnimationDelegate closeDelegate = closingTransitionInfo.getCloseDelegate();
                if (closeDelegate != null) {
                    closeDelegate.endAnimation();
                }
                Animator animator = closingTransitionInfo.getAnimator();
                if (animator != null) {
                    animator.cancel();
                }
            }
            CancelClosingTransitionInfo cancelClosingTransitionInfo = ShellTransitionManager.this.cancelCloseTransitionInfo;
            if (cancelClosingTransitionInfo != null) {
                Animator animator2 = cancelClosingTransitionInfo.getAnimator();
                if (animator2 != null) {
                    animator2.cancel();
                }
                ShellAnimationDelegate closeDelegate2 = cancelClosingTransitionInfo.getCloseDelegate();
                if (closeDelegate2 != null) {
                    closeDelegate2.endAnimation();
                }
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02221) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.ShellTransitionManager$finishRunningTransition$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.transition.ShellTransitionManager$finishRunningTransition$2", f = "ShellTransitionManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements um.e {
        int label;

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return ShellTransitionManager.this.new AnonymousClass2(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            ShellAnimationDelegate openDelegate;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            OpeningTransitionInfo openTransitionInfo = ShellTransitionManager.this.getOpenTransitionInfo();
            if (openTransitionInfo != null && (openDelegate = openTransitionInfo.getOpenDelegate()) != null) {
                openDelegate.endAnimation();
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.ShellTransitionManager$handleOpenTransition$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.transition.ShellTransitionManager$handleOpenTransition$1", f = "ShellTransitionManager.kt", i = {}, l = {1201}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02231 extends SuspendLambda implements um.e {
        final /* synthetic */ Runnable $launchRunnable;
        int label;

        /* JADX INFO: renamed from: com.honeyspace.transition.ShellTransitionManager$handleOpenTransition$1$1, reason: invalid class name and collision with other inner class name */
        @DebugMetadata(c = "com.honeyspace.transition.ShellTransitionManager$handleOpenTransition$1$1", f = "ShellTransitionManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class C00491 extends SuspendLambda implements um.e {
            final /* synthetic */ Runnable $launchRunnable;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C00491(Runnable runnable, Continuation<? super C00491> continuation) {
                super(2, continuation);
                this.$launchRunnable = runnable;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new C00491(this.$launchRunnable, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                Runnable runnable = this.$launchRunnable;
                if (runnable != null) {
                    runnable.run();
                }
                return n.f17980a;
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((C00491) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02231(Runnable runnable, Continuation<? super C02231> continuation) {
            super(2, continuation);
            this.$launchRunnable = runnable;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return ShellTransitionManager.this.new C02231(this.$launchRunnable, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                CoroutineDispatcher coroutineDispatcher = ShellTransitionManager.this.mainImmediateDispatcher;
                C00491 c00491 = new C00491(this.$launchRunnable, null);
                this.label = 1;
                if (BuildersKt.withContext(coroutineDispatcher, c00491, this) == coroutine_suspended) {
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
            return ((C02231) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.ShellTransitionManager$startGestureTransition$3, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.transition.ShellTransitionManager$startGestureTransition$3", f = "ShellTransitionManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass3 extends SuspendLambda implements um.e {
        final /* synthetic */ Intent $intent;
        final /* synthetic */ ShellTransitionManager$startGestureTransition$legacyListener$1 $legacyListener;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass3(Intent intent, ShellTransitionManager$startGestureTransition$legacyListener$1 shellTransitionManager$startGestureTransition$legacyListener$1, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$intent = intent;
            this.$legacyListener = shellTransitionManager$startGestureTransition$legacyListener$1;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return ShellTransitionManager.this.new AnonymousClass3(this.$intent, this.$legacyListener, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            LogTagBuildersKt.info(ShellTransitionManager.this, "legacy startRecentsActivity");
            ActivityManagerWrapper.getInstance().startRecentsActivity(this.$intent, SystemClock.uptimeMillis(), this.$legacyListener, null, null);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.ShellTransitionManager$startPipTransition$1, reason: invalid class name and case insensitive filesystem */
    public static final class C02251 extends kotlin.jvm.internal.k implements um.c {
        public static final C02251 INSTANCE = new C02251();

        public C02251() {
            super(1);
        }

        public final void invoke(SurfaceControl surfaceControl) {
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((SurfaceControl) obj);
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.ShellTransitionManager$startSplitTask$2, reason: invalid class name and case insensitive filesystem */
    public static final class C02272 extends kotlin.jvm.internal.k implements um.a {
        public C02272() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m127invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m127invoke() {
            ShellTransitionManager.this.setOpenTransitionInfo(null);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.ShellTransitionManager$startSplitTask$3, reason: invalid class name and case insensitive filesystem */
    public static final class C02283 extends kotlin.jvm.internal.k implements um.a {
        public C02283() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m128invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m128invoke() {
            OpeningTransitionInfo openTransitionInfo = ShellTransitionManager.this.getOpenTransitionInfo();
            MutableStateFlow<Boolean> animationOngoing = openTransitionInfo != null ? openTransitionInfo.getAnimationOngoing() : null;
            if (animationOngoing == null) {
                return;
            }
            animationOngoing.setValue(Boolean.TRUE);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.transition.ShellTransitionManager$startSplitTask$4, reason: invalid class name */
    public static final class AnonymousClass4 extends kotlin.jvm.internal.k implements um.a {
        public AnonymousClass4() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m129invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m129invoke() {
            OpeningTransitionInfo openTransitionInfo = ShellTransitionManager.this.getOpenTransitionInfo();
            MutableStateFlow<Boolean> animationOngoing = openTransitionInfo != null ? openTransitionInfo.getAnimationOngoing() : null;
            if (animationOngoing == null) {
                return;
            }
            animationOngoing.setValue(Boolean.FALSE);
        }
    }

    static {
        q qVar = new q(ShellTransitionManager.class, "toHome", "<v#0>");
        a0.b(qVar);
        $$delegatedProperties = new o[]{qVar};
        Companion = new Companion(null);
        ENABLE_SHELL_TRANSITIONS = SystemProperties.getBoolean("persist.wm.debug.shell_transit", true) && SemWrapperKt.getBuildVersion() > ONE_UI_VERSION_5_1_1_SEM_PLATFORM_INT;
        LAUNCHER_COMPONENT_NAME = new ComponentName("com.sec.android.app.launcher", ACTIVITY_ALIAS_TARGET_ACTIVITY_NAME);
        transitionRunning = StateFlowKt.MutableStateFlow(Boolean.FALSE);
    }

    @Inject
    public ShellTransitionManager(@ApplicationContext Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, CoroutineDispatcher coroutineDispatcher3, com.android.wm.shell.startingsurface.d dVar, com.android.wm.shell.splitscreen.d dVar2, HoneySpaceInfo honeySpaceInfo, DisplayHelper displayHelper, g5.d dVar3, HoneySharedData honeySharedData, ContentsAnimator contentsAnimator, WallpaperAnimator wallpaperAnimator) {
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "mainImmediateDispatcher");
        k.m(coroutineDispatcher2, "mainDispatcher");
        k.m(coroutineDispatcher3, "transitionDispatcher");
        k.m(dVar, "startingWindow");
        k.m(dVar2, "splitScreen");
        k.m(honeySpaceInfo, "spaceInfo");
        k.m(displayHelper, "displayHelper");
        k.m(dVar3, "recentTasks");
        k.m(honeySharedData, "sharedData");
        k.m(contentsAnimator, "contentsAnimator");
        k.m(wallpaperAnimator, "wallpaperAnimator");
        this.context = context;
        this.scope = coroutineScope;
        this.mainImmediateDispatcher = coroutineDispatcher;
        this.mainDispatcher = coroutineDispatcher2;
        this.transitionDispatcher = coroutineDispatcher3;
        this.startingWindow = dVar;
        this.splitScreen = dVar2;
        this.spaceInfo = honeySpaceInfo;
        this.displayHelper = displayHelper;
        this.recentTasks = dVar3;
        this.sharedData = honeySharedData;
        this.contentsAnimator = contentsAnimator;
        this.wallpaperAnimator = wallpaperAnimator;
        this.tag = "ShellTransitionManager";
        this.factory$delegate = k.G(new ShellTransitionManager$factory$2(this));
        StartingWindowListener startingWindowListener = new StartingWindowListener(this);
        this.startingWindowListener = startingWindowListener;
        this.widgetConfigInfoHolder = new WidgetConfigInfoHolder(-1, "");
        this.transitionMap = u.u0(new mm.f("contentsAnimator", contentsAnimator), new mm.f("wallpaperAnimator", wallpaperAnimator));
        this.taskStartParams = new LinkedHashMap<Integer, mm.f>() { // from class: com.honeyspace.transition.ShellTransitionManager.1
            public /* bridge */ boolean containsKey(Integer num) {
                return super.containsKey((Object) num);
            }

            @Override // java.util.LinkedHashMap, java.util.HashMap, java.util.AbstractMap, java.util.Map
            public final /* bridge */ boolean containsValue(Object obj) {
                if (obj instanceof mm.f) {
                    return containsValue((mm.f) obj);
                }
                return false;
            }

            @Override // java.util.LinkedHashMap, java.util.HashMap, java.util.AbstractMap, java.util.Map
            public final /* bridge */ Set<Map.Entry<Integer, mm.f>> entrySet() {
                return getEntries();
            }

            @Override // java.util.LinkedHashMap, java.util.HashMap, java.util.AbstractMap, java.util.Map
            public final /* bridge */ /* synthetic */ Object get(Object obj) {
                if (obj instanceof Integer) {
                    return get((Integer) obj);
                }
                return null;
            }

            public /* bridge */ Set<Map.Entry<Integer, mm.f>> getEntries() {
                return super.entrySet();
            }

            public /* bridge */ Set<Integer> getKeys() {
                return super.keySet();
            }

            @Override // java.util.LinkedHashMap, java.util.HashMap, java.util.Map
            public final /* bridge */ /* synthetic */ Object getOrDefault(Object obj, Object obj2) {
                return !(obj instanceof Integer) ? obj2 : getOrDefault((Integer) obj, (mm.f) obj2);
            }

            public /* bridge */ int getSize() {
                return super.size();
            }

            public /* bridge */ Collection<mm.f> getValues() {
                return super.values();
            }

            @Override // java.util.LinkedHashMap, java.util.HashMap, java.util.AbstractMap, java.util.Map
            public final /* bridge */ Set<Integer> keySet() {
                return getKeys();
            }

            @Override // java.util.HashMap, java.util.AbstractMap, java.util.Map
            public final /* bridge */ /* synthetic */ Object remove(Object obj) {
                if (obj instanceof Integer) {
                    return remove((Integer) obj);
                }
                return null;
            }

            @Override // java.util.LinkedHashMap
            public boolean removeEldestEntry(Map.Entry<Integer, mm.f> entry) {
                k.m(entry, "entry");
                return size() > 5;
            }

            @Override // java.util.HashMap, java.util.AbstractMap, java.util.Map
            public final /* bridge */ int size() {
                return getSize();
            }

            @Override // java.util.LinkedHashMap, java.util.HashMap, java.util.AbstractMap, java.util.Map
            public final /* bridge */ Collection<mm.f> values() {
                return getValues();
            }

            @Override // java.util.HashMap, java.util.AbstractMap, java.util.Map
            public final /* bridge */ boolean containsKey(Object obj) {
                if (obj instanceof Integer) {
                    return containsKey((Integer) obj);
                }
                return false;
            }

            public /* bridge */ boolean containsValue(mm.f fVar) {
                return super.containsValue((Object) fVar);
            }

            public /* bridge */ mm.f get(Integer num) {
                return (mm.f) super.get((Object) num);
            }

            public /* bridge */ mm.f getOrDefault(Integer num, mm.f fVar) {
                return (mm.f) super.getOrDefault((Object) num, fVar);
            }

            public /* bridge */ mm.f remove(Integer num) {
                return (mm.f) super.remove((Object) num);
            }

            @Override // java.util.LinkedHashMap, java.util.HashMap, java.util.AbstractMap, java.util.Map
            public final /* bridge */ mm.f get(Object obj) {
                if (obj instanceof Integer) {
                    return get((Integer) obj);
                }
                return null;
            }

            public final /* bridge */ mm.f getOrDefault(Object obj, mm.f fVar) {
                return !(obj instanceof Integer) ? fVar : getOrDefault((Integer) obj, fVar);
            }

            @Override // java.util.HashMap, java.util.AbstractMap, java.util.Map
            public final /* bridge */ mm.f remove(Object obj) {
                if (obj instanceof Integer) {
                    return remove((Integer) obj);
                }
                return null;
            }

            public /* bridge */ boolean remove(Integer num, mm.f fVar) {
                return super.remove((Object) num, (Object) fVar);
            }

            @Override // java.util.HashMap, java.util.Map
            public final /* bridge */ boolean remove(Object obj, Object obj2) {
                if ((obj instanceof Integer) && (obj2 instanceof mm.f)) {
                    return remove((Integer) obj, (mm.f) obj2);
                }
                return false;
            }
        };
        dVar.A(startingWindowListener);
        MultiWindowService.INSTANCE.bind(context);
        PendingIntent activity = PendingIntent.getActivity(context, 0, new Intent().setPackage(context.getPackageName()), 50331656);
        k.l(activity, "getActivity(\n           …LL_IN_COMPONENT\n        )");
        this.pendingIntent = activity;
        String app_transition_animation_type = Rune.Companion.getAPP_TRANSITION_ANIMATION_TYPE();
        k.l(app_transition_animation_type, "Rune.APP_TRANSITION_ANIMATION_TYPE");
        setTransitionParams(new AppTransitionParams(app_transition_animation_type).getParams());
        FloatingIconView.Companion.setAdaptiveAnimAllowed(getTransitionParams().getAppAdaptiveIconAnimEnabled());
    }

    private final void addLaunchCookie(ShellTransition.Info info, ActivityOptions activityOptions) {
        ActivityOptionsCompat.setLaunchCookie(activityOptions, ObjectWrapper.Companion.wrap(Integer.valueOf(info.getId())));
    }

    private final CoroutineScope duration(CoroutineScope coroutineScope, long j10) {
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new C02211(j10, null), 3, null);
        return coroutineScope;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void executeRestRunnables() {
        RunnableList runnableList = this.restRunnableList;
        if (runnableList != null) {
            BuildersKt__Builders_commonKt.launch$default(this.scope, this.mainDispatcher, null, new ShellTransitionManager$executeRestRunnables$1$1(runnableList, this, null), 2, null);
            this.restRunnableList = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void finishGestureTransition$lambda$24(ShellTransitionManager shellTransitionManager) {
        k.m(shellTransitionManager, "this$0");
        ClosingTransitionInfo closingTransitionInfo = shellTransitionManager.closeGestureTransitionInfo;
        if (closingTransitionInfo != null) {
            LogTagBuildersKt.info(shellTransitionManager, "closeGestureTransitionInfo callbacks run and finish");
            Runnable startRecentsTransitionCallback = closingTransitionInfo.getStartRecentsTransitionCallback();
            if (startRecentsTransitionCallback != null) {
                startRecentsTransitionCallback.run();
            }
            Runnable startShellTransitionCallback = closingTransitionInfo.getStartShellTransitionCallback();
            if (startShellTransitionCallback != null) {
                startShellTransitionCallback.run();
            }
            shellTransitionManager.closeGestureTransitionInfo = null;
        }
    }

    private final Activity getActivity(Context context) {
        if (context != null && (context instanceof ContextWrapper)) {
            return context instanceof Activity ? (Activity) context : getActivity(((ContextWrapper) context).getBaseContext());
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void getActivityLaunchOptions$lambda$2$lambda$1(TaskRestartedDuringLaunchListener taskRestartedDuringLaunchListener) {
        k.m(taskRestartedDuringLaunchListener, "$restartedListener");
        taskRestartedDuringLaunchListener.unregister();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void getActivityLaunchOptions$lambda$6$lambda$3(ShellAnimationDelegate shellAnimationDelegate) {
        k.m(shellAnimationDelegate, "$it");
        shellAnimationDelegate.playAppEnterCancelRunnable();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void getActivityLaunchOptions$lambda$6$lambda$4(ShellAnimationDelegate shellAnimationDelegate) {
        k.m(shellAnimationDelegate, "$it");
        shellAnimationDelegate.playAppEnterCancelRunnable();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void getActivityLaunchOptions$lambda$6$lambda$5(ShellAnimationDelegate shellAnimationDelegate) {
        k.m(shellAnimationDelegate, "$it");
        shellAnimationDelegate.playTransferCallback();
    }

    private final ShellAnimationDelegateFactory getFactory() {
        return (ShellAnimationDelegateFactory) this.factory$delegate.getValue();
    }

    private final ActivityOptionsWrapper getLaunchTaskWithoutAnimationOptions(ShellTransition.TaskInfo taskInfo) {
        ActivityOptions activityOptionsMakeCustomAnimation = ActivityOptionsCompat.makeCustomAnimation(this.context, 0, 0, new c(4, taskInfo.getEndCallback()), new Handler());
        activityOptionsMakeCustomAnimation.setPendingIntentBackgroundActivityStartMode(1);
        Display display = taskInfo.getTargetView().getDisplay();
        activityOptionsMakeCustomAnimation.setLaunchDisplayId(display != null ? display.getDisplayId() : 0);
        return new ActivityOptionsWrapper(activityOptionsMakeCustomAnimation, new RunnableList());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void getLaunchTaskWithoutAnimationOptions$lambda$0(um.a aVar) {
        k.m(aVar, "$tmp0");
        aVar.mo181invoke();
    }

    private final ActivityOptionsWrapper getLegacyLaunchOptions(ShellTransition.Info info) {
        ActivityOptions activityOptionsMakeClipRevealAnimation = ActivityOptions.makeClipRevealAnimation(info.getTargetView(), 0, 0, info.getTargetView().getMeasuredWidth(), info.getTargetView().getMeasuredHeight());
        activityOptionsMakeClipRevealAnimation.setSplashScreenStyle(1);
        activityOptionsMakeClipRevealAnimation.setLaunchDisplayId(info.getTargetView().getDisplay() != null ? info.getTargetView().getDisplay().getDisplayId() : 0);
        return new ActivityOptionsWrapper(activityOptionsMakeClipRevealAnimation, new RunnableList());
    }

    private final RemoteTransition getRemoteTransition(IRemoteTransition iRemoteTransition, String str) {
        return ENABLE_SHELL_TRANSITIONS ? new RemoteTransition(iRemoteTransition, ContextCompat.getIApplicationThread(this.context), str) : new RemoteTransition(iRemoteTransition);
    }

    private final Rect getViewBounds(View view) {
        int[] iArr = new int[2];
        view.getLocationOnScreen(iArr);
        int i6 = iArr[0];
        return new Rect(i6, iArr[1], view.getWidth() + i6, view.getHeight() + iArr[1]);
    }

    private final boolean handleOpenTransition(Runnable runnable) {
        ShellAnimationDelegate openDelegate;
        MutableStateFlow<Boolean> animationOngoing;
        OpeningTransitionInfo openingTransitionInfo = this.openTransitionInfo;
        if (!((openingTransitionInfo == null || (animationOngoing = openingTransitionInfo.getAnimationOngoing()) == null || !animationOngoing.getValue().booleanValue()) ? false : true)) {
            return false;
        }
        LogTagBuildersKt.info(this, "end openTransition before start");
        OpeningTransitionInfo openingTransitionInfo2 = this.openTransitionInfo;
        if (openingTransitionInfo2 != null && (openDelegate = openingTransitionInfo2.getOpenDelegate()) != null) {
            openDelegate.endAnimation();
        }
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.transitionDispatcher, null, new C02231(runnable, null), 2, null);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void handleRecentActivityAppeared(int i6, RemoteAnimationTarget[] remoteAnimationTargetArr) {
        for (RemoteAnimationTarget remoteAnimationTarget : remoteAnimationTargetArr) {
            if (remoteAnimationTarget.windowConfiguration.getActivityType() == 3) {
                int displayRotation = remoteAnimationTarget.taskInfo.configuration.windowConfiguration.getDisplayRotation();
                boolean z2 = displayRotation >= 0 && displayRotation % 2 != 0;
                boolean z3 = i6 == 2;
                LogTagBuildersKt.info(this, "recentLand: " + z2 + ", launcherLand: " + z3);
                ContentsAnimation.DefaultImpls.updateBackground$default(getScreenMgr(), RecentScreen.Transition.INSTANCE, false, 2, null);
                if ((!z2 || z3) && (z2 || !z3)) {
                    getScreenMgr().updateBackground(RecentScreen.Normal.INSTANCE, true);
                } else {
                    getScreenMgr().updateBackground(RecentScreen.NormalLand.INSTANCE, true);
                }
            }
        }
    }

    private final boolean hasControlRemoteAppTransitionPermission() {
        return this.context.checkSelfPermission(CONTROL_REMOTE_APP_TRANSITION_PERMISSION) == 0;
    }

    private final boolean isNewDex() {
        MutableStateFlow state = HoneySharedDataKt.getState(this.sharedData, "IsNewDex");
        return state != null && ((Boolean) state.getValue()).booleanValue();
    }

    private final boolean isPhoneType() {
        Rune.Companion companion = Rune.Companion;
        return (companion.getSUPPORT_FOLDABLE_COVER_HOME() || companion.getSUPPORT_TABLET_TYPE()) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void myHomeResumed() {
        LogTagBuildersKt.info(this, "myHomeResumed");
        OpeningTransitionInfo openingTransitionInfo = this.openTransitionInfo;
        if (openingTransitionInfo == null || openingTransitionInfo.getOpenDelegate() == null) {
            return;
        }
        JankWrapper jankWrapper = JankWrapper.INSTANCE;
        jankWrapper.cancel(jankWrapper.getCurrentCuj());
    }

    private final void setRemoteTransition(Activity activity, ShellTransition.Type type) {
        Window window;
        View decorView;
        Window window2;
        View decorView2;
        int i6 = WhenMappings.$EnumSwitchMapping$0[type.ordinal()];
        kotlin.jvm.internal.f fVar = null;
        int i10 = 0;
        int i11 = 1;
        if (i6 != 2) {
            if (i6 != 3) {
                return;
            }
            ShellAnimationRunner shellAnimationRunner = new ShellAnimationRunner(this.scope, this.transitionDispatcher);
            this.recentsCloseRunner = shellAnimationRunner;
            ShellAnimationDelegateFactory factory = getFactory();
            ShellTransition.Type type2 = ShellTransition.Type.RECENTS_CLOSE_REGISTER;
            ShellAnimationDelegate delegate = factory.getDelegate(type2, this.transitionMap);
            if (activity != null && (window2 = activity.getWindow()) != null && (decorView2 = window2.getDecorView()) != null) {
                ShellAnimationDelegate.DefaultImpls.setInfo$default(delegate, new ShellTransition.Info(i10, i11, fVar).setType(type2).setTargetView(decorView2).setNeedContentsAnimation(true), null, null, 6, null);
            }
            shellAnimationRunner.setDelegate(delegate, true);
            IRemoteTransition remoteTransition = shellAnimationRunner.toRemoteTransition();
            k.l(remoteTransition, "closeRunner.toRemoteTransition()");
            this.recentsCloseTransition = getRemoteTransition(remoteTransition, "QuickstepLaunchHomeFromRecents");
            return;
        }
        ShellAnimationRunner shellAnimationRunner2 = new ShellAnimationRunner(this.scope, this.transitionDispatcher);
        this.appCloseRunner = shellAnimationRunner2;
        ShellAnimationDelegate delegate2 = getFactory().getDelegate(ShellTransition.Type.APP_CLOSE, this.transitionMap);
        this.appCloseDelegate = delegate2;
        if (activity != null && (window = activity.getWindow()) != null && (decorView = window.getDecorView()) != null) {
            LogTagBuildersKt.infoToFile$default(this, activity, this.scope, "setRemoteTransition with rootView:" + decorView, null, 8, null);
            ShellAnimationDelegate.DefaultImpls.setInfo$default(delegate2, new ShellTransition.Info(i10, i11, fVar).setTargetView(decorView), null, null, 6, null);
        }
        shellAnimationRunner2.setDelegate(delegate2, true);
        IRemoteTransition remoteTransition2 = shellAnimationRunner2.toRemoteTransition();
        k.l(remoteTransition2, "closeRunner.toRemoteTransition()");
        this.appCloseTransition = getRemoteTransition(remoteTransition2, "QuickstepLaunchHome");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startCloseTransition$lambda$26(ShellTransitionManager shellTransitionManager, ComponentName componentName, boolean z2, Activity activity, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, RectF rectF, float f10, RectF rectF2, Runnable runnable) {
        RectF currentRect;
        k.m(shellTransitionManager, "this$0");
        OpeningTransitionInfo openingTransitionInfo = shellTransitionManager.openTransitionInfo;
        float cornerRadius = openingTransitionInfo != null ? openingTransitionInfo.getCornerRadius() : f10;
        OpeningTransitionInfo openingTransitionInfo2 = shellTransitionManager.openTransitionInfo;
        shellTransitionManager.startCloseTransition(componentName, z2, activity, remoteAnimationTargetArr, remoteAnimationTargetArr2, remoteAnimationTargetArr3, rectF, cornerRadius, (openingTransitionInfo2 == null || (currentRect = openingTransitionInfo2.getCurrentRect()) == null) ? rectF2 : currentRect, runnable);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startGestureTransition$lambda$20(ShellTransitionManager shellTransitionManager, boolean z2, boolean z3, int i6, Intent intent, RecentsAnimation recentsAnimation, boolean z9) {
        k.m(shellTransitionManager, "this$0");
        k.m(intent, "$intent");
        k.m(recentsAnimation, "$listener");
        shellTransitionManager.startGestureTransition(z2, z3, i6, intent, recentsAnimation, z9);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startGestureTransition$lambda$21(ShellTransitionManager shellTransitionManager, Intent intent, ActivityOptions activityOptions, IRecentsAnimationRunner iRecentsAnimationRunner) {
        k.m(shellTransitionManager, "this$0");
        k.m(intent, "$intent");
        k.m(iRecentsAnimationRunner, "$runner");
        shellTransitionManager.recentTasks.S(shellTransitionManager.pendingIntent, intent, activityOptions.toBundle(), ContextCompat.getIApplicationThread(shellTransitionManager.context), iRecentsAnimationRunner);
    }

    public static /* synthetic */ void startPipTransition$default(ShellTransitionManager shellTransitionManager, Map map, Activity activity, um.c cVar, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            activity = null;
        }
        if ((i6 & 4) != 0) {
            cVar = C02251.INSTANCE;
        }
        shellTransitionManager.startPipTransition(map, activity, cVar);
    }

    private static final boolean startPipTransition$lambda$33(Map<String, ? extends Object> map) {
        return ((Boolean) zn.a.y(map, $$delegatedProperties[0].getName())).booleanValue();
    }

    public static /* synthetic */ void startShellTransition$default(ShellTransitionManager shellTransitionManager, ShellTransition.Info info, boolean z2, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            z2 = false;
        }
        shellTransitionManager.startShellTransition(info, z2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startShellTransition$lambda$47(ShellTransitionManager shellTransitionManager, ShellTransition.Info info) {
        k.m(shellTransitionManager, "this$0");
        k.m(info, "$info");
        shellTransitionManager.startShellTransition(info, true);
    }

    public static /* synthetic */ void startShellTransitionForShortcut$default(ShellTransitionManager shellTransitionManager, ShellTransition.Info info, ShortcutItem shortcutItem, boolean z2, boolean z3, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            z2 = false;
        }
        if ((i6 & 8) != 0) {
            z3 = false;
        }
        shellTransitionManager.startShellTransitionForShortcut(info, shortcutItem, z2, z3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startShellTransitionForShortcut$lambda$51(ShellTransitionManager shellTransitionManager, ShellTransition.Info info, ShortcutItem shortcutItem, boolean z2) {
        k.m(shellTransitionManager, "this$0");
        k.m(info, "$info");
        k.m(shortcutItem, "$item");
        shellTransitionManager.startShellTransitionForShortcut(info, shortcutItem, z2, true);
    }

    private final boolean useTransferCallback() {
        OpeningTransitionInfo openingTransitionInfo = this.openTransitionInfo;
        if (openingTransitionInfo != null && openingTransitionInfo.getOpenOngoing()) {
            OpeningTransitionInfo openingTransitionInfo2 = this.openTransitionInfo;
            if ((openingTransitionInfo2 != null ? openingTransitionInfo2.getType() : null) == ShellTransition.Type.APP_LAUNCH) {
                return true;
            }
        }
        return false;
    }

    public final void enableInputConsumer() {
        RecentsAnimationController recentsAnimationController = this.recentsAnimationController;
        if (recentsAnimationController != null) {
            recentsAnimationController.enableInputConsumer();
        }
    }

    public final void finishGestureTransition(boolean z2, boolean z3) {
        LogTagBuildersKt.info(this, "finishGestureTransition");
        this.isRunningGestureTransition = false;
        c cVar = new c(3, this);
        RecentsAnimationController recentsAnimationController = this.recentsAnimationController;
        n nVar = null;
        if (recentsAnimationController != null) {
            recentsAnimationController.finish(z2, z3);
            if (transitionRunning.getValue().booleanValue()) {
                BuildersKt__Builders_commonKt.launch$default(this.scope, this.transitionDispatcher, null, new ShellTransitionManager$finishGestureTransition$1$1(this, cVar, null), 2, null);
            } else {
                cVar.run();
            }
            this.recentsAnimationController = null;
            nVar = n.f17980a;
        }
        if (nVar == null) {
            cVar.run();
        }
        executeRestRunnables();
    }

    public final void finishRunningTransition(HoneySystemController.RunningTransition runningTransition) {
        k.m(runningTransition, "transition");
        int i6 = WhenMappings.$EnumSwitchMapping$1[runningTransition.ordinal()];
        if (i6 == 1) {
            BuildersKt__Builders_commonKt.launch$default(this.scope, this.mainImmediateDispatcher, null, new C02221(null), 2, null);
        } else if (i6 == 2) {
            this.contentsAnimator.end();
        } else {
            if (i6 != 3) {
                return;
            }
            BuildersKt__Builders_commonKt.launch$default(this.scope, this.mainImmediateDispatcher, null, new AnonymousClass2(null), 2, null);
        }
    }

    public final ActivityOptionsWrapper getActivityLaunchOptions(ShellTransition.Info info) {
        k.m(info, "info");
        if (!hasControlRemoteAppTransitionPermission()) {
            return getLegacyLaunchOptions(info);
        }
        if (info.getType() == ShellTransition.Type.TASK_LAUNCH) {
            ShellTransition.TaskInfo taskInfo = (ShellTransition.TaskInfo) info;
            if (!taskInfo.getAnimate()) {
                return getLaunchTaskWithoutAnimationOptions(taskInfo);
            }
        }
        TransitionUtils.Companion.init(info.getTargetView());
        TaskRestartedDuringLaunchListener taskRestartedDuringLaunchListener = new TaskRestartedDuringLaunchListener();
        RunnableList runnableList = new RunnableList();
        taskRestartedDuringLaunchListener.register(new c(1, runnableList));
        runnableList.add(new c(2, taskRestartedDuringLaunchListener));
        long app_open_app_enter_scale_duration_ms = getTransitionParams().getAPP_OPEN_APP_ENTER_SCALE_DURATION_MS();
        long j10 = (app_open_app_enter_scale_duration_ms - ((long) 120)) - ((long) 96);
        IRemoteAnimationRunner shellAnimationRunner = new ShellAnimationRunner(this.scope, this.transitionDispatcher);
        final ShellAnimationDelegate delegate = getFactory().getDelegate(info.getType(), this.transitionMap);
        delegate.setInfo(info, this.taskStartParams, runnableList);
        final int i6 = 0;
        ShellAnimationRunner.setDelegate$default(shellAnimationRunner, delegate, false, 2, null);
        this.openTransitionInfo = new OpeningTransitionInfo(this, this.scope, delegate, info.getType(), new ShellTransitionManager$getActivityLaunchOptions$1$1(this));
        shellAnimationRunner.setCallbacks(new ShellTransitionManager$getActivityLaunchOptions$1$2(this), new ShellTransitionManager$getActivityLaunchOptions$1$3(this));
        if (info.getType() == ShellTransition.Type.WIDGET_LAUNCH) {
            shellAnimationRunner.registerAnimationMergeCallback(new Runnable() { // from class: com.honeyspace.transition.e
                @Override // java.lang.Runnable
                public final void run() {
                    int i10 = i6;
                    ShellAnimationDelegate shellAnimationDelegate = delegate;
                    switch (i10) {
                        case 0:
                            ShellTransitionManager.getActivityLaunchOptions$lambda$6$lambda$3(shellAnimationDelegate);
                            break;
                        case 1:
                            ShellTransitionManager.getActivityLaunchOptions$lambda$6$lambda$4(shellAnimationDelegate);
                            break;
                        default:
                            ShellTransitionManager.getActivityLaunchOptions$lambda$6$lambda$5(shellAnimationDelegate);
                            break;
                    }
                }
            }, null, 0L);
        } else {
            final int i10 = 1;
            final int i11 = 2;
            shellAnimationRunner.registerAnimationMergeCallback(new Runnable() { // from class: com.honeyspace.transition.e
                @Override // java.lang.Runnable
                public final void run() {
                    int i12 = i10;
                    ShellAnimationDelegate shellAnimationDelegate = delegate;
                    switch (i12) {
                        case 0:
                            ShellTransitionManager.getActivityLaunchOptions$lambda$6$lambda$3(shellAnimationDelegate);
                            break;
                        case 1:
                            ShellTransitionManager.getActivityLaunchOptions$lambda$6$lambda$4(shellAnimationDelegate);
                            break;
                        default:
                            ShellTransitionManager.getActivityLaunchOptions$lambda$6$lambda$5(shellAnimationDelegate);
                            break;
                    }
                }
            }, new Runnable() { // from class: com.honeyspace.transition.e
                @Override // java.lang.Runnable
                public final void run() {
                    int i12 = i11;
                    ShellAnimationDelegate shellAnimationDelegate = delegate;
                    switch (i12) {
                        case 0:
                            ShellTransitionManager.getActivityLaunchOptions$lambda$6$lambda$3(shellAnimationDelegate);
                            break;
                        case 1:
                            ShellTransitionManager.getActivityLaunchOptions$lambda$6$lambda$4(shellAnimationDelegate);
                            break;
                        default:
                            ShellTransitionManager.getActivityLaunchOptions$lambda$6$lambda$5(shellAnimationDelegate);
                            break;
                    }
                }
            }, 0L);
        }
        RemoteAnimationAdapter remoteAnimationAdapter = new RemoteAnimationAdapter(shellAnimationRunner, app_open_app_enter_scale_duration_ms, j10);
        IRemoteTransition remoteTransition = shellAnimationRunner.toRemoteTransition();
        k.l(remoteTransition, "runner.toRemoteTransition()");
        ActivityOptions activityOptionsMakeRemoteAnimation = ActivityOptionsCompat.makeRemoteAnimation(remoteAnimationAdapter, getRemoteTransition(remoteTransition, "QuickstepLaunch"));
        k.l(activityOptionsMakeRemoteAnimation, "makeRemoteAnimation(\n   …ickstepLaunch\")\n        )");
        if (WhenMappings.$EnumSwitchMapping$0[info.getType().ordinal()] == 1) {
            ActivityOptionsCompat.setRecentSourceInfo(activityOptionsMakeRemoteAnimation, SystemClock.uptimeMillis());
        } else {
            ActivityOptionsCompat.setLauncherSourceInfo(activityOptionsMakeRemoteAnimation, SystemClock.uptimeMillis());
        }
        activityOptionsMakeRemoteAnimation.setSplashScreenStyle(1);
        activityOptionsMakeRemoteAnimation.setPendingIntentBackgroundActivityStartMode(1);
        activityOptionsMakeRemoteAnimation.setLaunchDisplayId(0);
        Display classicDexDisplay = this.displayHelper.getClassicDexDisplay();
        if (classicDexDisplay != null && this.spaceInfo.isDexSpace()) {
            activityOptionsMakeRemoteAnimation.setLaunchDisplayId(classicDexDisplay.getDisplayId());
        }
        addLaunchCookie(info, activityOptionsMakeRemoteAnimation);
        return new ActivityOptionsWrapper(activityOptionsMakeRemoteAnimation, runnableList);
    }

    public final OpeningTransitionInfo getOpenTransitionInfo() {
        return this.openTransitionInfo;
    }

    public final PictureInPictureSurfaceTransaction getPipTransaction() {
        ShellAnimationDelegate shellAnimationDelegate = this.homePipDelegate;
        if (shellAnimationDelegate != null) {
            return shellAnimationDelegate.getPipTransaction();
        }
        return null;
    }

    public final ShellTransitions getProxy() {
        ShellTransitions shellTransitions = this.proxy;
        if (shellTransitions != null) {
            return shellTransitions;
        }
        k.Z("proxy");
        throw null;
    }

    public final HoneyScreenManager getScreenMgr() {
        HoneyScreenManager honeyScreenManager = this.screenMgr;
        if (honeyScreenManager != null) {
            return honeyScreenManager;
        }
        k.Z("screenMgr");
        throw null;
    }

    public final ThumbnailData getScreenshotTask(int i6) {
        RecentsAnimationController recentsAnimationController = this.recentsAnimationController;
        if (recentsAnimationController != null) {
            return recentsAnimationController.getScreenshotTask(i6);
        }
        return null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final AppTransitionParams.TransitionParams getTransitionParams() {
        AppTransitionParams.TransitionParams transitionParams = this.transitionParams;
        if (transitionParams != null) {
            return transitionParams;
        }
        k.Z("transitionParams");
        throw null;
    }

    public final WidgetConfigInfoHolder getWidgetIdHolder() {
        return this.widgetConfigInfoHolder;
    }

    public final boolean handleOnGoingTransitionBeforeStart(Runnable runnable) {
        ClosingTransitionInfo closingTransitionInfo = this.closeGestureTransitionInfo;
        if (closingTransitionInfo != null) {
            LogTagBuildersKt.info(this, "closeGestureTransitionInfo handling");
            closingTransitionInfo.setStartShellTransitionCallback(runnable);
            ShellAnimationDelegate closeDelegate = closingTransitionInfo.getCloseDelegate();
            if (closeDelegate != null) {
                closeDelegate.endAnimation();
            }
            Animator animator = closingTransitionInfo.getAnimator();
            if (animator != null) {
                animator.cancel();
            }
            TopTasksDrawManager.Companion.clear();
            return true;
        }
        CancelClosingTransitionInfo cancelClosingTransitionInfo = this.cancelCloseTransitionInfo;
        if (cancelClosingTransitionInfo == null) {
            return handleOpenTransition(runnable);
        }
        LogTagBuildersKt.info(this, "end cancelTransitionInfo before start");
        Animator animator2 = cancelClosingTransitionInfo.getAnimator();
        if (animator2 != null) {
            animator2.cancel();
        }
        ShellAnimationDelegate closeDelegate2 = cancelClosingTransitionInfo.getCloseDelegate();
        if (closeDelegate2 != null) {
            closeDelegate2.endAnimation();
        }
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.transitionDispatcher, null, new ShellTransitionManager$handleOnGoingTransitionBeforeStart$2$1(this, runnable, null), 2, null);
        return true;
    }

    public final boolean isOpenTransitionOnGoing() {
        OpeningTransitionInfo openingTransitionInfo = this.openTransitionInfo;
        return openingTransitionInfo != null && openingTransitionInfo.getOpenOngoing();
    }

    public final boolean isRunningAppLaunchTransition() {
        OpeningTransitionInfo openingTransitionInfo = this.openTransitionInfo;
        return openingTransitionInfo != null && openingTransitionInfo.getOpenOngoing();
    }

    public final boolean isRunningCloseTransition() {
        return (this.cancelCloseTransitionInfo == null && this.closeGestureTransitionInfo == null) ? false : true;
    }

    public final boolean isRunningContentsAnimator() {
        return this.contentsAnimator.isRunning();
    }

    public final boolean isRunningGestureTransition() {
        return this.isRunningGestureTransition;
    }

    public final boolean isRunningTaskLaunchTransition() {
        OpeningTransitionInfo openingTransitionInfo = this.openTransitionInfo;
        if (openingTransitionInfo != null && openingTransitionInfo.getOpenOngoing()) {
            OpeningTransitionInfo openingTransitionInfo2 = this.openTransitionInfo;
            if ((openingTransitionInfo2 != null ? openingTransitionInfo2.getOpenDelegate() : null) instanceof TaskLaunchAnimationDelegate) {
                return true;
            }
        }
        return false;
    }

    public final void registerRemoteTransitions(Activity activity, ShellTransition.Type type) {
        RemoteTransition remoteTransition;
        Window window;
        final View decorView;
        Lifecycle lifecycle;
        k.m(type, SALogging.Constants.Detail.KEY_TYPE);
        if (ENABLE_SHELL_TRANSITIONS) {
            getProxy().shareTransactionQueue();
        }
        if (this.lifecycleObserver == null) {
            DefaultLifecycleObserver defaultLifecycleObserver = new DefaultLifecycleObserver() { // from class: com.honeyspace.transition.ShellTransitionManager.registerRemoteTransitions.1
                @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
                public void onResume(LifecycleOwner lifecycleOwner) {
                    k.m(lifecycleOwner, "owner");
                    ShellTransitionManager.this.myHomeResumed();
                }

                @Override // androidx.lifecycle.DefaultLifecycleObserver, androidx.lifecycle.FullLifecycleObserver
                public void onStop(LifecycleOwner lifecycleOwner) {
                    k.m(lifecycleOwner, "owner");
                    ShellTransitionManager.this.wallpaperAnimator.end();
                    ShellTransitionManager.this.contentsAnimator.end();
                }
            };
            androidx.activity.i iVar = activity instanceof androidx.activity.i ? (androidx.activity.i) activity : null;
            if (iVar != null && (lifecycle = iVar.getLifecycle()) != null) {
                lifecycle.addObserver(defaultLifecycleObserver);
            }
            this.lifecycleObserver = defaultLifecycleObserver;
            if (activity != null && (window = activity.getWindow()) != null && (decorView = window.getDecorView()) != null) {
                if (y0.d(decorView)) {
                    this.wallpaperAnimator.setToken(decorView.getWindowToken());
                } else {
                    decorView.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() { // from class: com.honeyspace.transition.ShellTransitionManager$registerRemoteTransitions$lambda$10$$inlined$doOnAttach$1
                        @Override // android.view.View.OnAttachStateChangeListener
                        public void onViewAttachedToWindow(View view) {
                            k.m(view, "view");
                            decorView.removeOnAttachStateChangeListener(this);
                            this.wallpaperAnimator.setToken(decorView.getWindowToken());
                        }

                        @Override // android.view.View.OnAttachStateChangeListener
                        public void onViewDetachedFromWindow(View view) {
                            k.m(view, "view");
                        }
                    });
                }
            }
        }
        if (hasControlRemoteAppTransitionPermission()) {
            setRemoteTransition(activity, type);
            TransitionFilter transitionFilter = new TransitionFilter();
            transitionFilter.mNotFlags = 256;
            transitionFilter.mRequirements = new TransitionFilter.Requirement[]{new TransitionFilter.Requirement(), new TransitionFilter.Requirement()};
            transitionFilter.mRequirements[0].mActivityType = 2;
            transitionFilter.mRequirements[0].mTopActivity = LAUNCHER_COMPONENT_NAME;
            transitionFilter.mRequirements[0].mModes = new int[]{1, 3};
            transitionFilter.mRequirements[0].mOrder = 1;
            TransitionFilter.Requirement requirement = transitionFilter.mRequirements[1];
            ShellTransition.Type type2 = ShellTransition.Type.APP_CLOSE;
            requirement.mActivityType = type == type2 ? 1 : 3;
            transitionFilter.mRequirements[1].mModes = new int[]{2, 4};
            ShellTransitions proxy = getProxy();
            if (type == type2) {
                remoteTransition = this.appCloseTransition;
                k.j(remoteTransition);
            } else {
                remoteTransition = this.recentsCloseTransition;
                k.j(remoteTransition);
            }
            proxy.registerRemoteTransition(remoteTransition, transitionFilter);
        }
    }

    public final void resetStartingWindowListener() {
        this.startingWindowListener.setTransitionManager(null);
        this.startingWindow.A(null);
    }

    public final void runTheRest(Runnable runnable) {
        k.m(runnable, "rest");
        LogTagBuildersKt.info(this, "runTheRest() called");
        RunnableList runnableList = this.restRunnableList;
        if (runnableList == null) {
            BuildersKt__Builders_commonKt.launch$default(this.scope, this.mainDispatcher, null, new ShellTransitionManager$runTheRest$2$1(this, runnable, null), 2, null);
        } else {
            LogTagBuildersKt.info(this, "runTheRest, add. if already destroyed, immediately execute");
            runnableList.add(runnable);
        }
    }

    public final void setCancelAnimationDelegate() {
        ShellAnimationDelegate openDelegate;
        OpeningTransitionInfo openingTransitionInfo = this.openTransitionInfo;
        if (openingTransitionInfo == null || (openDelegate = openingTransitionInfo.getOpenDelegate()) == null) {
            return;
        }
        openDelegate.setCancelAnimationDelegate(this);
    }

    public final void setFinishTaskTransaction(int i6, PictureInPictureSurfaceTransaction pictureInPictureSurfaceTransaction, SurfaceControl surfaceControl) {
        k.m(pictureInPictureSurfaceTransaction, "finishTransaction");
        LogTagBuildersKt.info(this, "setFinishTaskTransaction " + surfaceControl);
        RecentsAnimationController recentsAnimationController = this.recentsAnimationController;
        if (recentsAnimationController != null) {
            recentsAnimationController.setFinishTaskTransaction(i6, pictureInPictureSurfaceTransaction, surfaceControl);
        }
    }

    public final void setOpenTransitionInfo(OpeningTransitionInfo openingTransitionInfo) {
        this.openTransitionInfo = openingTransitionInfo;
    }

    public final void setProxy(ShellTransitions shellTransitions) {
        k.m(shellTransitions, "<set-?>");
        this.proxy = shellTransitions;
    }

    public final void setRunningGestureTransition(boolean z2) {
        this.isRunningGestureTransition = z2;
    }

    public final void setScreenMgr(HoneyScreenManager honeyScreenManager) {
        k.m(honeyScreenManager, "<set-?>");
        this.screenMgr = honeyScreenManager;
    }

    public final void setTransitionParams(AppTransitionParams.TransitionParams transitionParams) {
        k.m(transitionParams, "<set-?>");
        this.transitionParams = transitionParams;
    }

    public final void setWillFinishToHome(boolean z2) {
        RecentsAnimationController recentsAnimationController = this.recentsAnimationController;
        if (recentsAnimationController != null) {
            recentsAnimationController.setWillFinishToHome(z2);
        }
    }

    public final boolean startActivityFromRecents(Task.TaskKey taskKey, ActivityOptions activityOptions) {
        k.m(taskKey, "key");
        k.m(activityOptions, ParserConstants.ATTR_OPTIONS);
        LogTagBuildersKt.info(this, "startActivityFromRecents");
        return ActivityManagerWrapper.getInstance().startActivityFromRecents(taskKey, activityOptions);
    }

    /* JADX WARN: Code duplicated, block: B:14:0x005d  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.transition.delegate.CancelAnimationDelegate
    public void startCancelAnimation(View view, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RectF rectF, float f10, final Runnable runnable) {
        RectF rect;
        k.m(view, "rootView");
        LogTagBuildersKt.info(this, "startCancelAnimation");
        ShellAnimationDelegate delegate = getFactory().getDelegate(ShellTransition.Type.APP_CLOSE, this.transitionMap);
        this.cancelCloseTransitionInfo = new CancelClosingTransitionInfo(delegate, 0 == true ? 1 : 0, 2, 0 == true ? 1 : 0);
        ShellAnimationDelegate.DefaultImpls.setInfo$default(delegate, new ShellTransition.Info(0, 1, 0 == true ? 1 : 0).setTargetView(view), null, null, 6, null);
        if (k.c(rectF != null ? Float.valueOf(rectF.width()) : null, 0.0f)) {
            rect = ShellTransitionManagerKt.toRect(view);
        } else {
            if (k.c(rectF != null ? Float.valueOf(rectF.height()) : null, 0.0f)) {
                rect = ShellTransitionManagerKt.toRect(view);
            } else {
                rect = rectF;
            }
        }
        AnimatorSet currentShellAnimator$default = ShellAnimationDelegate.DefaultImpls.getCurrentShellAnimator$default(delegate, remoteAnimationTargetArr, remoteAnimationTargetArr2, null, rect, null, f10, true, true, 20, null);
        if (currentShellAnimator$default != null) {
            CancelClosingTransitionInfo cancelClosingTransitionInfo = this.cancelCloseTransitionInfo;
            if (cancelClosingTransitionInfo != null) {
                cancelClosingTransitionInfo.setAnimator(currentShellAnimator$default);
            }
            currentShellAnimator$default.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.transition.ShellTransitionManager$startCancelAnimation$lambda$46$lambda$45$lambda$44$$inlined$doOnEnd$1
                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationCancel(Animator animator) {
                    k.m(animator, "animator");
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    k.m(animator, "animator");
                    LogTagBuildersKt.info(this.this$0, "startCancelAnimation endCallback run");
                    this.this$0.cancelCloseTransitionInfo = null;
                    Runnable runnable2 = runnable;
                    if (runnable2 != null) {
                        runnable2.run();
                    }
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationRepeat(Animator animator) {
                    k.m(animator, "animator");
                }

                @Override // android.animation.Animator.AnimatorListener
                public void onAnimationStart(Animator animator) {
                    k.m(animator, "animator");
                }
            });
            currentShellAnimator$default.start();
        }
    }

    public final void startCloseRecents(ShellTransition.Info info) {
        k.m(info, "info");
        this.context.startActivity(info.getIntent(), getActivityLaunchOptions(info).toBundle());
    }

    public final void startCloseTransition(final ComponentName componentName, final boolean z2, final Activity activity, final RemoteAnimationTarget[] remoteAnimationTargetArr, final RemoteAnimationTarget[] remoteAnimationTargetArr2, final RemoteAnimationTarget[] remoteAnimationTargetArr3, final RectF rectF, final float f10, final RectF rectF2, final Runnable runnable) {
        Window window;
        View decorView;
        if (handleOpenTransition(new Runnable() { // from class: com.honeyspace.transition.h
            @Override // java.lang.Runnable
            public final void run() {
                ShellTransitionManager.startCloseTransition$lambda$26(this.f6454e, componentName, z2, activity, remoteAnimationTargetArr, remoteAnimationTargetArr2, remoteAnimationTargetArr3, rectF, f10, rectF2, runnable);
            }
        })) {
            return;
        }
        LogTagBuildersKt.info(this, "startCloseTransition, toHome: " + z2 + ", startRect: " + rectF2);
        getScreenMgr().updateBackground(RecentScreen.Normal.INSTANCE, z2 ^ true);
        if (z2) {
            final ShellAnimationDelegate delegate = getFactory().getDelegate(ShellTransition.Type.APP_CLOSE, this.transitionMap);
            if (activity == null || (window = activity.getWindow()) == null || (decorView = window.getDecorView()) == null) {
                return;
            }
            ShellAnimationDelegate.DefaultImpls.setInfo$default(delegate, new ShellTransition.Info(0, 1, null).setTargetView(decorView), null, null, 6, null);
            final AnimatorSet currentShellAnimator$default = ShellAnimationDelegate.DefaultImpls.getCurrentShellAnimator$default(delegate, remoteAnimationTargetArr, remoteAnimationTargetArr2, remoteAnimationTargetArr3, rectF2, rectF, f10, false, false, 192, null);
            if (currentShellAnimator$default != null) {
                currentShellAnimator$default.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.transition.ShellTransitionManager$startCloseTransition$lambda$32$lambda$31$lambda$30$$inlined$doOnStart$1
                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationCancel(Animator animator) {
                        k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationRepeat(Animator animator) {
                        k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationStart(Animator animator) {
                        k.m(animator, "animator");
                        this.this$0.closeGestureTransitionInfo = new ShellTransitionManager.ClosingTransitionInfo(componentName, null, null, runnable, delegate, currentShellAnimator$default, 6, null);
                    }
                });
                currentShellAnimator$default.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.transition.ShellTransitionManager$startCloseTransition$lambda$32$lambda$31$lambda$30$$inlined$doOnEnd$1
                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationCancel(Animator animator) {
                        k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        k.m(animator, "animator");
                        LogTagBuildersKt.info(this.this$0, "startCloseTransition, normal end called");
                        ShellTransitionManager.ClosingTransitionInfo closingTransitionInfo = this.this$0.closeGestureTransitionInfo;
                        if (closingTransitionInfo != null) {
                            Runnable closeTransitionEndCallback = closingTransitionInfo.getCloseTransitionEndCallback();
                            if (closeTransitionEndCallback != null) {
                                closeTransitionEndCallback.run();
                            }
                            closingTransitionInfo.setCloseTransitionEndCallback(null);
                        }
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationRepeat(Animator animator) {
                        k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationStart(Animator animator) {
                        k.m(animator, "animator");
                    }
                });
                JankWrapper.INSTANCE.addCujInstrumentation(currentShellAnimator$default, JankWrapper.CUJ.APP_CLOSE_TO_HOME, decorView, "gesture");
                currentShellAnimator$default.start();
            }
        }
    }

    /* JADX WARN: Type inference failed for: r8v1, types: [com.honeyspace.transition.ShellTransitionManager$startGestureTransition$legacyListener$1] */
    public final void startGestureTransition(final boolean z2, final boolean z3, final int i6, final Intent intent, final RecentsAnimation recentsAnimation, final boolean z9) {
        Object objLaunch$default;
        k.m(intent, "intent");
        k.m(recentsAnimation, "listener");
        if (useTransferCallback() || !handleOpenTransition(new Runnable() { // from class: com.honeyspace.transition.f
            @Override // java.lang.Runnable
            public final void run() {
                ShellTransitionManager.startGestureTransition$lambda$20(this.f6422e, z2, z3, i6, intent, recentsAnimation, z9);
            }
        })) {
            LogTagBuildersKt.info(this, "startGestureTransition homeIsOnTop: " + z9);
            final ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
            if (!z9 || z3) {
                ActivityOptionsCompat.setTransientLaunch(activityOptionsMakeBasic);
            }
            ActivityOptionsCompat.setRecentSourceInfo(activityOptionsMakeBasic, SystemClock.uptimeMillis());
            final IRecentsAnimationRunner shellTransitionManager$startGestureTransition$runner$1 = new ShellTransitionManager$startGestureTransition$runner$1(this, z2, z9, z3, recentsAnimation, i6);
            this.isRunningGestureTransition = true;
            RunnableList runnableList = this.restRunnableList;
            LogTagBuildersKt.info(this, "set restRunnableList: " + (runnableList != null ? Boolean.valueOf(runnableList.isEmpty()) : null));
            RunnableList runnableList2 = this.restRunnableList;
            if (runnableList2 == null) {
                runnableList2 = new RunnableList();
            }
            this.restRunnableList = runnableList2;
            try {
                if (!ENABLE_SHELL_TRANSITIONS) {
                    BuildersKt__Builders_commonKt.launch$default(this.scope, this.transitionDispatcher, null, new AnonymousClass3(intent, new RecentsAnimationListener() { // from class: com.honeyspace.transition.ShellTransitionManager$startGestureTransition$legacyListener$1
                        @Override // com.android.systemui.shared.system.RecentsAnimationListener
                        public void onAnimationCanceled(HashMap<Integer, ThumbnailData> map) {
                            LogTagBuildersKt.info(this.this$0, "legacy onAnimationCanceled");
                            shellTransitionManager$startGestureTransition$runner$1.onAnimationCanceled((int[]) null, (TaskSnapshot[]) null);
                        }

                        @Override // com.android.systemui.shared.system.RecentsAnimationListener
                        public void onAnimationStart(RecentsAnimationControllerCompat recentsAnimationControllerCompat, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, Rect rect, Rect rect2) {
                            k.m(recentsAnimationControllerCompat, "p0");
                            LogTagBuildersKt.info(this.this$0, "legacy onAnimationStart");
                            this.this$0.recentsAnimationController = new RecentsAnimationController(z2, z9, z3, this.this$0.getScreenMgr(), recentsAnimationControllerCompat, this.this$0.scope, this.this$0.transitionDispatcher);
                            shellTransitionManager$startGestureTransition$runner$1.onAnimationStart((IRecentsAnimationController) null, remoteAnimationTargetArr, remoteAnimationTargetArr2, rect, rect2);
                        }

                        @Override // com.android.systemui.shared.system.RecentsAnimationListener
                        public void onTasksAppeared(RemoteAnimationTarget[] remoteAnimationTargetArr) {
                            LogTagBuildersKt.info(this.this$0, "legacy onTasksAppeared");
                            shellTransitionManager$startGestureTransition$runner$1.onTasksAppeared(remoteAnimationTargetArr);
                        }
                    }, null), 2, null);
                    return;
                }
                Runnable runnable = new Runnable() { // from class: com.honeyspace.transition.g
                    @Override // java.lang.Runnable
                    public final void run() {
                        ShellTransitionManager.startGestureTransition$lambda$21(this.f6450e, intent, activityOptionsMakeBasic, shellTransitionManager$startGestureTransition$runner$1);
                    }
                };
                ClosingTransitionInfo closingTransitionInfo = this.closeGestureTransitionInfo;
                if (closingTransitionInfo != null) {
                    if (closingTransitionInfo.getStartRecentsTransitionCallback() == null && z2) {
                        LogTagBuildersKt.info(this, "Recents animation starting by recents key is pending");
                        closingTransitionInfo.setStartRecentsTransitionCallback(runnable);
                        objLaunch$default = n.f17980a;
                    } else {
                        objLaunch$default = BuildersKt__Builders_commonKt.launch$default(this.scope, this.transitionDispatcher, null, new ShellTransitionManager$startGestureTransition$2$1(this, shellTransitionManager$startGestureTransition$runner$1, null), 2, null);
                    }
                    if (objLaunch$default != null) {
                        return;
                    }
                }
                runnable.run();
            } catch (RemoteException e3) {
                LogTagBuildersKt.info(this, String.valueOf(e3));
            }
        }
    }

    public final void startHomeQuickSwitchAnimation(float f10, boolean z2) {
        getScreenMgr().playQuickSwitchAnimation(f10, z2);
    }

    public final void startPairActivity(Message message, PairAppsItem pairAppsItem, View view) {
        k.m(message, "message");
        k.m(pairAppsItem, ParserConstants.TAG_ITEM);
        k.m(view, "view");
        if (isPhoneType()) {
            PairAppsShellTransitionRunner pairAppsShellTransitionRunner = new PairAppsShellTransitionRunner(this.scope, getTransitionParams(), getScreenMgr(), this.transitionMap);
            ShellTransition.Info icon = new ShellTransition.Info(0, 1, null).setTargetView(view).setIcon(pairAppsItem.getIcon().getValue());
            IconStyle value = pairAppsItem.getStyle().getValue();
            pairAppsShellTransitionRunner.setInfo(icon.setIconSize(value != null ? value.getIconSize() : 0));
            TransitionUtils.Companion.init(view);
            message.getData().putParcelable(KEY_REMOTE_TRANSITION, (Parcelable) getRemoteTransition((IRemoteTransition) pairAppsShellTransitionRunner, "startPairActivity"));
        }
        MultiWindowService.INSTANCE.startPairActivity(this.context, message);
    }

    public final void startPipTransition(Map<String, ? extends Object> map, Activity activity, final um.c cVar) {
        Window window;
        View decorView;
        k.m(map, "transitionInfo");
        k.m(cVar, "endCallback");
        LogTagBuildersKt.info(this, "startPipTransition, toHome: " + startPipTransition$lambda$33(map));
        int i6 = 0;
        kotlin.jvm.internal.f fVar = null;
        if (!startPipTransition$lambda$33(map)) {
            ContentsAnimation.DefaultImpls.updateBackground$default(getScreenMgr(), RecentScreen.Normal.INSTANCE, false, 2, null);
            return;
        }
        ShellAnimationDelegate delegate = getFactory().getDelegate(ShellTransition.Type.HOME_PIP, this.transitionMap);
        final HomePipAnimationDelegate homePipAnimationDelegate = delegate instanceof HomePipAnimationDelegate ? (HomePipAnimationDelegate) delegate : null;
        if (activity != null && (window = activity.getWindow()) != null && (decorView = window.getDecorView()) != null) {
            ShellAnimationDelegate.DefaultImpls.setInfo$default(delegate, new ShellTransition.Info(i6, 1, fVar).setTargetView(decorView), null, null, 6, null);
            AnimatorSet currentShellAnimator = delegate.getCurrentShellAnimator(map);
            if (currentShellAnimator != null) {
                currentShellAnimator.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.transition.ShellTransitionManager$startPipTransition$lambda$38$lambda$37$lambda$36$$inlined$doOnStart$1
                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationCancel(Animator animator) {
                        k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationRepeat(Animator animator) {
                        k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationStart(Animator animator) {
                        k.m(animator, "animator");
                        this.this$0.closeGestureTransitionInfo = new ShellTransitionManager.ClosingTransitionInfo(null, null, null, null, null, null, 63, null);
                    }
                });
                currentShellAnimator.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.transition.ShellTransitionManager$startPipTransition$lambda$38$lambda$37$lambda$36$$inlined$doOnEnd$1
                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationCancel(Animator animator) {
                        k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        k.m(animator, "animator");
                        LogTagBuildersKt.info(this.this$0, "startCloseTransition endCallback run");
                        um.c cVar2 = cVar;
                        HomePipAnimationDelegate homePipAnimationDelegate2 = homePipAnimationDelegate;
                        cVar2.invoke(homePipAnimationDelegate2 != null ? homePipAnimationDelegate2.getContentOverlay() : null);
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationRepeat(Animator animator) {
                        k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationStart(Animator animator) {
                        k.m(animator, "animator");
                    }
                });
                currentShellAnimator.start();
            }
        }
        this.homePipDelegate = delegate;
    }

    public final void startShellTransition(ShellTransition.Info info, boolean z2) {
        Intent intent;
        String string;
        Activity activity;
        k.m(info, "info");
        if ((z2 || !handleOnGoingTransitionBeforeStart(new f.e(19, this, info))) && (intent = info.getIntent()) != null) {
            LogTagBuildersKt.info(this, "startShellTransition " + info);
            ActivityOptionsWrapper activityLaunchOptions = getActivityLaunchOptions(info);
            Context context = info.getTargetView().getContext();
            try {
                if (intent.getComponent() == null || (intent.getFlags() & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0) {
                    Bundle bundle = activityLaunchOptions.toBundle();
                    bundle.putBoolean(FORCE_LAUNCH_TASK_ON_HOME, true);
                    new ContextReflection().startActivityAsUser(context, intent, bundle, info.getUser());
                    if (isNewDex() && (activity = getActivity(context)) != null) {
                        activity.moveTaskToBack(true);
                    }
                } else {
                    intent.setSourceBounds(getViewBounds(info.getTargetView()));
                    Activity activity2 = getActivity(info.getTargetView().getContext());
                    if ((info.getUser() == null || info.getUser().equals(Process.myUserHandle())) && activity2 != null) {
                        activity2.startActivity(intent, activityLaunchOptions.toBundle());
                    } else {
                        Context context2 = info.getTargetView().getContext();
                        k.l(context2, "info.targetView.context");
                        ((LauncherApps) ContextExtensionKt.getHomeContext(context2).getSystemService(LauncherApps.class)).startMainActivity(intent.getComponent(), info.getUser(), intent.getSourceBounds(), activityLaunchOptions.toBundle());
                    }
                }
                string = "";
            } catch (ActivityNotFoundException e3) {
                string = e3.toString();
            } catch (IllegalArgumentException e10) {
                string = e10.toString();
            } catch (NullPointerException e11) {
                string = e11.toString();
            } catch (SecurityException e12) {
                string = e12.toString();
            }
            if (string.length() > 0) {
                try {
                    intent.removeCategory("android.intent.category.LAUNCHER");
                    intent.addCategory("android.intent.category.DEFAULT");
                    intent.addFlags(268435456);
                    context.startActivity(intent, activityLaunchOptions.toBundle());
                } catch (Exception unused) {
                    Toast.makeText(context, R.string.app_disabled, 0).show();
                    LogTagBuildersKt.warn(this, "Unable to launch. exception: " + string + ", intent = " + intent);
                }
            }
        }
    }

    public final void startShellTransitionForShortcut(final ShellTransition.Info info, final ShortcutItem shortcutItem, final boolean z2, boolean z3) {
        k.m(info, "info");
        k.m(shortcutItem, ParserConstants.TAG_ITEM);
        if (z3 || !handleOnGoingTransitionBeforeStart(new Runnable() { // from class: com.honeyspace.transition.d
            @Override // java.lang.Runnable
            public final void run() {
                ShellTransitionManager.startShellTransitionForShortcut$lambda$51(this.f6403e, info, shortcutItem, z2);
            }
        })) {
            try {
                if (z2) {
                    LauncherApps launcherApps = (LauncherApps) info.getTargetView().getContext().getSystemService(LauncherApps.class);
                    String str = shortcutItem.getIntent().getPackage();
                    if (str == null) {
                        str = "";
                    }
                    launcherApps.startShortcut(str, shortcutItem.getShortcutId(), shortcutItem.getIntent().getSourceBounds(), getActivityLaunchOptions(info).toBundle(), shortcutItem.getUser());
                    return;
                }
                Context activity = getActivity(info.getTargetView().getContext());
                if (activity == null) {
                    activity = info.getTargetView().getContext();
                }
                LogTagBuildersKt.info(this, "activity " + activity + " view context " + info.getTargetView().getContext());
                activity.startActivity(shortcutItem.getIntent(), getActivityLaunchOptions(info).toBundle());
            } catch (ActivityNotFoundException e3) {
                LogTagBuildersKt.info(this, "fail to start shortcut - " + e3);
                Toast.makeText(this.context, R.string.activity_not_found, 0).show();
            } catch (IllegalStateException e10) {
                LogTagBuildersKt.info(this, "fail to start shortcut - " + e10);
            }
        }
    }

    public final void startSplitTask(ShellTransition.TaskInfo taskInfo) {
        k.m(taskInfo, "info");
        if (hasControlRemoteAppTransitionPermission()) {
            ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
            if (taskInfo.getFreezeTaskList()) {
                ActivityOptionsCompat.setFreezeRecentTasksList(activityOptionsMakeBasic);
            }
            TransitionUtils.Companion.init(taskInfo.getTargetView());
            SplitTaskShellTransitionRunner splitTaskShellTransitionRunner = new SplitTaskShellTransitionRunner(this.scope);
            this.openTransitionInfo = new OpeningTransitionInfo(this, this.scope, new ShellAnimationDelegate() { // from class: com.honeyspace.transition.ShellTransitionManager.startSplitTask.1
                @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
                public void destroy() {
                    ShellAnimationDelegate.DefaultImpls.destroy(this);
                }

                @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
                public void endAnimation() {
                    ShellAnimationDelegate.DefaultImpls.endAnimation(this);
                }

                @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
                public ComponentName getComponentName() {
                    return ShellAnimationDelegate.DefaultImpls.getComponentName(this);
                }

                @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
                public float getCornerRadius() {
                    return ShellAnimationDelegate.DefaultImpls.getCornerRadius(this);
                }

                @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
                public RectF getCurrentRect() {
                    return ShellAnimationDelegate.DefaultImpls.getCurrentRect(this);
                }

                @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
                public AnimatorSet getCurrentShellAnimator(Map<String, ? extends Object> map) {
                    return ShellAnimationDelegate.DefaultImpls.getCurrentShellAnimator(this, map);
                }

                @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
                public int getLaunchId() {
                    return ShellAnimationDelegate.DefaultImpls.getLaunchId(this);
                }

                @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
                public PictureInPictureSurfaceTransaction getPipTransaction() {
                    return ShellAnimationDelegate.DefaultImpls.getPipTransaction(this);
                }

                @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
                public mm.f getProgress() {
                    return ShellAnimationDelegate.DefaultImpls.getProgress(this);
                }

                @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate, com.android.systemui.animation.RemoteAnimationDelegate
                public void onAnimationCancelled() {
                    ShellAnimationDelegate.DefaultImpls.onAnimationCancelled(this);
                }

                @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
                public void playAppEnterCancelRunnable() {
                    ShellAnimationDelegate.DefaultImpls.playAppEnterCancelRunnable(this);
                }

                @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
                public void playTransferCallback() {
                    ShellAnimationDelegate.DefaultImpls.playTransferCallback(this);
                }

                @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
                public void setCancelAnimationDelegate(CancelAnimationDelegate cancelAnimationDelegate) {
                    ShellAnimationDelegate.DefaultImpls.setCancelAnimationDelegate(this, cancelAnimationDelegate);
                }

                @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
                public void setInfo(ShellTransition.Info info, LinkedHashMap<Integer, mm.f> linkedHashMap, RunnableList runnableList) {
                    ShellAnimationDelegate.DefaultImpls.setInfo(this, info, linkedHashMap, runnableList);
                }

                @Override // com.honeyspace.transition.delegate.ShellAnimationDelegate
                public AnimatorSet getCurrentShellAnimator(RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, RectF rectF, RectF rectF2, float f10, boolean z2, boolean z3) {
                    return ShellAnimationDelegate.DefaultImpls.getCurrentShellAnimator(this, remoteAnimationTargetArr, remoteAnimationTargetArr2, remoteAnimationTargetArr3, rectF, rectF2, f10, z2, z3);
                }

                @Override // com.android.systemui.animation.RemoteAnimationDelegate
                public void onAnimationStart(int i6, RemoteAnimationTarget[] remoteAnimationTargetArr, RemoteAnimationTarget[] remoteAnimationTargetArr2, RemoteAnimationTarget[] remoteAnimationTargetArr3, AnimationResult animationResult) {
                    ShellAnimationDelegate.DefaultImpls.onAnimationStart(this, i6, remoteAnimationTargetArr, remoteAnimationTargetArr2, remoteAnimationTargetArr3, animationResult);
                }
            }, taskInfo.getType(), new C02272());
            splitTaskShellTransitionRunner.setCallbacks(new C02283(), new AnonymousClass4());
            splitTaskShellTransitionRunner.setInfo(taskInfo);
            RemoteTransition remoteTransition = getRemoteTransition((IRemoteTransition) splitTaskShellTransitionRunner, "LaunchSplitPair");
            Rune.Companion companion = Rune.Companion;
            boolean z2 = companion.getSUPPORT_TABLET_TYPE() || (companion.getSUPPORT_FOLDABLE_COVER_HOME() && ContextExtensionKt.isMainDisplay(this.context));
            int i6 = taskInfo.getTasks().get(0).key.f4893id;
            int i10 = taskInfo.getTasks().get(1).key.f4893id;
            int cellTaskId = taskInfo.getCellTaskId();
            int splitPosition = taskInfo.getSplitPosition();
            float splitRatio = taskInfo.getSplitRatio();
            boolean stackedVertically = taskInfo.getStackedVertically();
            int cellPosition = taskInfo.getCellPosition();
            float cellRatio = taskInfo.getCellRatio();
            StringBuilder sbS = android.support.v4.media.e.s("startSplitTask, taskId1: ", i6, ", taskId2: ", i10, ", taskId3: ");
            i4.e.u(sbS, cellTaskId, ", splitPosition: ", splitPosition, ", splitRatio: ");
            sbS.append(splitRatio);
            sbS.append(", stackedVertically: ");
            sbS.append(stackedVertically);
            sbS.append(", cellPosition: ");
            sbS.append(cellPosition);
            sbS.append(", cellRatio: ");
            sbS.append(cellRatio);
            sbS.append(", isSupport3Split: ");
            sbS.append(z2);
            LogTagBuildersKt.info(this, sbS.toString());
            if (z2) {
                this.splitScreen.q(taskInfo.getTasks().get(0).key.f4893id, activityOptionsMakeBasic.toBundle(), taskInfo.getTasks().get(1).key.f4893id, null, taskInfo.getCellTaskId(), null, taskInfo.getSplitPosition(), taskInfo.getSplitRatio(), taskInfo.getCellPosition(), taskInfo.getCellRatio(), taskInfo.getStackedVertically(), remoteTransition, null);
            } else {
                this.splitScreen.k(taskInfo.getTasks().get(0).key.f4893id, activityOptionsMakeBasic.toBundle(), taskInfo.getTasks().get(1).key.f4893id, null, taskInfo.getSplitPosition(), taskInfo.getSplitRatio(), remoteTransition, null);
            }
        }
    }

    public final void startSplitTaskWithoutAnimation(int i6) {
        this.splitScreen.k(i6, null, -1, null, -1, 0.0f, null, null);
    }

    public final void unregisterRemoteTransitions(Activity activity) {
        ShellAnimationDelegate delegate;
        Lifecycle lifecycle;
        FloatingIconView.Companion.clear();
        TopTasksDrawManager.Companion.clear();
        if (ENABLE_SHELL_TRANSITIONS) {
            getProxy().unshareTransactionQueue();
        }
        this.wallpaperAnimator.setToken(null);
        LifecycleObserver lifecycleObserver = this.lifecycleObserver;
        if (lifecycleObserver != null) {
            androidx.activity.i iVar = activity instanceof androidx.activity.i ? (androidx.activity.i) activity : null;
            if (iVar != null && (lifecycle = iVar.getLifecycle()) != null) {
                lifecycle.removeObserver(lifecycleObserver);
            }
            this.lifecycleObserver = null;
        }
        if (hasControlRemoteAppTransitionPermission()) {
            RemoteTransition remoteTransition = this.appCloseTransition;
            if (remoteTransition != null) {
                getProxy().unregisterRemoteTransition(remoteTransition);
                this.appCloseTransition = null;
                ShellAnimationRunner shellAnimationRunner = this.appCloseRunner;
                if (shellAnimationRunner != null) {
                    shellAnimationRunner.setDelegate(null, true);
                }
                this.appCloseRunner = null;
                ShellAnimationDelegate shellAnimationDelegate = this.appCloseDelegate;
                if (shellAnimationDelegate != null) {
                    shellAnimationDelegate.destroy();
                }
                this.appCloseDelegate = null;
            }
            RemoteTransition remoteTransition2 = this.recentsCloseTransition;
            if (remoteTransition2 != null) {
                getProxy().unregisterRemoteTransition(remoteTransition2);
                this.recentsCloseTransition = null;
                ShellAnimationRunner shellAnimationRunner2 = this.recentsCloseRunner;
                if (shellAnimationRunner2 != null && (delegate = shellAnimationRunner2.getDelegate()) != null) {
                    delegate.destroy();
                }
                ShellAnimationRunner shellAnimationRunner3 = this.recentsCloseRunner;
                if (shellAnimationRunner3 != null) {
                    shellAnimationRunner3.setDelegate(null, true);
                }
                this.recentsCloseRunner = null;
            }
        }
    }
}
