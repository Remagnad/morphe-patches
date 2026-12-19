package com.honeyspace.recents;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.AppOpsManager;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.content.res.Resources;
import android.view.Window;
import android.view.WindowManager;
import androidx.fragment.app.y;
import com.android.systemui.shared.launcher.TaskInfoCompat;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.system.ActivityManagerWrapper;
import com.android.systemui.shared.system.PackageManagerWrapper;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.usecase.TopTaskUseCase;
import com.honeyspace.recents.data.DisplayInfo;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.OverviewEventSource;
import com.honeyspace.sdk.source.entity.GestureEvent;
import com.honeyspace.sdk.source.entity.InitBeforeEnter;
import com.honeyspace.sdk.source.entity.OverviewEvent;
import com.honeyspace.sdk.source.entity.RecentsAnimation;
import com.honeyspace.sdk.source.entity.RecentsToggleEvent;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.ModelFeature;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import h8.g0;
import h8.n1;
import java.lang.ref.WeakReference;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.j;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;
import mm.d;
import mm.n;
import sf.c;
import um.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class OverviewEventHandler implements LogTag {
    public static final String CLOSE_SYSTEM_WINDOWS_REASON_RECENTS = "recentapps";
    public static final Companion Companion = new Companion(null);
    public static final String PIP_INTENT_TO_RECENT = "INTENT_EXTRA_PIP_TO_RECENT";
    private final d activityManager$delegate;
    private final AppOpsManager appOps;
    private final Context context;
    private WeakReference<Activity> currentActivity;
    private final CoroutineDispatcher defaultDispatcher;
    private int displayDeviceType;
    private final DisplayInfo displayInfo;
    private final MutableSharedFlow<Integer> fgsNumber;
    private c fullscreenProgress;
    private final g0 gestureEvent;
    private final GlobalSettingsDataSource globalSettingsDataSource;
    private boolean isOverviewResumeBeforeTurnedOff;
    private boolean isRecentsAnimationRunning;
    private a onRecentAnimationFinishCallback;
    private final MutableSharedFlow<OverviewEvent> overviewCommand;
    private final OverviewEventSource overviewEventSource;
    private boolean requestFocus;
    private final CoroutineScope scope;
    private final OverviewEventHandler$screenOffReceiver$1 screenOffReceiver;
    private long systemUiFlags;
    private final String tag;
    private final n1 taskPosition;
    private final TopTaskUseCase topTaskUseCase;

    /* JADX INFO: renamed from: com.honeyspace.recents.OverviewEventHandler$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.recents.OverviewEventHandler$1", f = "OverviewEventHandler.kt", i = {}, l = {100}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return OverviewEventHandler.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                Flow<OverviewEvent> overviewEvent = OverviewEventHandler.this.overviewEventSource.getOverviewEvent();
                C00441 c00441 = new C00441(OverviewEventHandler.this);
                this.label = 1;
                if (overviewEvent.collect(c00441, this) == coroutine_suspended) {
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

        /* JADX INFO: renamed from: com.honeyspace.recents.OverviewEventHandler$1$1, reason: invalid class name and collision with other inner class name */
        public static final class C00441<T> implements FlowCollector {
            final /* synthetic */ OverviewEventHandler this$0;

            /* JADX INFO: renamed from: com.honeyspace.recents.OverviewEventHandler$1$1$2, reason: invalid class name */
            public /* synthetic */ class AnonymousClass2 extends j implements a {
                public AnonymousClass2(Object obj) {
                    super(0, obj, OverviewEventHandler.class, "startOverviewToggleEvent", "startOverviewToggleEvent()V");
                }

                @Override // um.a
                /* JADX INFO: renamed from: invoke */
                public /* bridge */ /* synthetic */ Object mo181invoke() {
                    m99invoke();
                    return n.f17980a;
                }

                /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
                public final void m99invoke() {
                    ((OverviewEventHandler) this.receiver).startOverviewToggleEvent();
                }
            }

            public C00441(OverviewEventHandler overviewEventHandler) {
                this.this$0 = overviewEventHandler;
            }

            /* JADX WARN: Code duplicated, block: B:32:0x00ad  */
            /* JADX WARN: Code duplicated, block: B:7:0x0013  */
            public final Object emit(OverviewEvent overviewEvent, Continuation<? super n> continuation) {
                OverviewEventHandler$1$1$emit$1 overviewEventHandler$1$1$emit$1;
                OverviewEventHandler overviewEventHandler;
                if (continuation instanceof OverviewEventHandler$1$1$emit$1) {
                    overviewEventHandler$1$1$emit$1 = (OverviewEventHandler$1$1$emit$1) continuation;
                    int i6 = overviewEventHandler$1$1$emit$1.label;
                    if ((i6 & Integer.MIN_VALUE) != 0) {
                        overviewEventHandler$1$1$emit$1.label = i6 - Integer.MIN_VALUE;
                    } else {
                        overviewEventHandler$1$1$emit$1 = new OverviewEventHandler$1$1$emit$1(this, continuation);
                    }
                } else {
                    overviewEventHandler$1$1$emit$1 = new OverviewEventHandler$1$1$emit$1(this, continuation);
                }
                Object obj = overviewEventHandler$1$1$emit$1.result;
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i10 = overviewEventHandler$1$1$emit$1.label;
                n nVar = n.f17980a;
                switch (i10) {
                    case 0:
                        uh.a.l0(obj);
                        if (overviewEvent instanceof OverviewEvent.OverviewShown) {
                            OverviewEvent.OverviewShown overviewShown = (OverviewEvent.OverviewShown) overviewEvent;
                            LogTagBuildersKt.info(this.this$0, "OverviewShown: " + overviewShown.getTriggeredFromAltTab());
                            if (this.this$0.getNewDexEnabled() && overviewShown.getTriggeredFromAltTab()) {
                                return nVar;
                            }
                            if (!this.this$0.isOverviewResumed()) {
                                OverviewEventHandler overviewEventHandler2 = this.this$0;
                                boolean triggeredFromAltTab = overviewShown.getTriggeredFromAltTab();
                                overviewEventHandler$1$1$emit$1.L$0 = this;
                                overviewEventHandler$1$1$emit$1.L$1 = overviewEvent;
                                overviewEventHandler$1$1$emit$1.label = 1;
                                if (overviewEventHandler2.sendRecentsToggleEvent(triggeredFromAltTab, overviewEventHandler$1$1$emit$1) == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                            }
                            if (((OverviewEvent.OverviewShown) overviewEvent).getTriggeredFromAltTab()) {
                                this.this$0.closeSystemWindow();
                            }
                        } else if (overviewEvent instanceof OverviewEvent.OverviewHidden) {
                            OverviewEvent.OverviewHidden overviewHidden = (OverviewEvent.OverviewHidden) overviewEvent;
                            LogTagBuildersKt.info(this.this$0, "OverviewHidden: " + overviewHidden.getTriggeredFromAltTab() + overviewHidden.getTriggeredFromHomeKey());
                            if (this.this$0.isOverviewResumed()) {
                                MutableSharedFlow<OverviewEvent> overviewCommand = this.this$0.getOverviewCommand();
                                overviewEventHandler$1$1$emit$1.label = 2;
                                return overviewCommand.emit(overviewEvent, overviewEventHandler$1$1$emit$1) == coroutine_suspended ? coroutine_suspended : nVar;
                            }
                        } else {
                            if (overviewEvent instanceof OverviewEvent.OverviewToggleEvent) {
                                OverviewEventHandler overviewEventHandler3 = this.this$0;
                                LogTagBuildersKt.info(overviewEventHandler3, "OverviewToggleEvent: " + overviewEventHandler3.isOverviewResumed() + " / " + this.this$0.canOpenRecents());
                                if (this.this$0.isScreenPinningActive()) {
                                    LogTagBuildersKt.info(this.this$0, "screenPinned");
                                    return nVar;
                                }
                                if (!this.this$0.hasNavigationBar() && this.this$0.isInPinnedMode()) {
                                    LogTagBuildersKt.info(this.this$0, "no soft key and pinned");
                                    return nVar;
                                }
                                ActivityManager.RunningTaskInfo runningTask = ActivityManagerWrapper.getInstance().getRunningTask(true);
                                if (runningTask != null) {
                                    OverviewEventHandler overviewEventHandler4 = this.this$0;
                                    if (overviewEventHandler4.isRunningTaskPip(runningTask)) {
                                        LogTagBuildersKt.info(overviewEventHandler4, "startPip");
                                        MutableSharedFlow<OverviewEvent> overviewCommand2 = overviewEventHandler4.getOverviewCommand();
                                        OverviewEvent.PipStart pipStart = new OverviewEvent.PipStart(runningTask.taskId);
                                        overviewEventHandler$1$1$emit$1.L$0 = overviewEventHandler4;
                                        overviewEventHandler$1$1$emit$1.label = 3;
                                        if (overviewCommand2.emit(pipStart, overviewEventHandler$1$1$emit$1) == coroutine_suspended) {
                                            return coroutine_suspended;
                                        }
                                        overviewEventHandler = overviewEventHandler4;
                                        overviewEventHandler.startPip();
                                        return nVar;
                                    }
                                }
                                this.this$0.closeSystemWindow();
                                if (!this.this$0.isOverviewResumed()) {
                                    OverviewEventHandler overviewEventHandler5 = this.this$0;
                                    overviewEventHandler$1$1$emit$1.label = 5;
                                    return overviewEventHandler5.sendRecentsToggleEvent(false, overviewEventHandler$1$1$emit$1) == coroutine_suspended ? coroutine_suspended : nVar;
                                }
                                if (this.this$0.isRecentsAnimationRunning) {
                                    if (this.this$0.onRecentAnimationFinishCallback == null) {
                                        this.this$0.onRecentAnimationFinishCallback = new AnonymousClass2(this.this$0);
                                    }
                                    return nVar;
                                }
                                if (this.this$0.canOpenRecents()) {
                                    MutableSharedFlow<OverviewEvent> overviewCommand3 = this.this$0.getOverviewCommand();
                                    overviewEventHandler$1$1$emit$1.label = 4;
                                    if (overviewCommand3.emit(overviewEvent, overviewEventHandler$1$1$emit$1) == coroutine_suspended) {
                                        return coroutine_suspended;
                                    }
                                }
                                return nVar;
                            }
                            if (overviewEvent instanceof OverviewEvent.FGSNumChanged) {
                                MutableSharedFlow<Integer> fgsNumber = this.this$0.getFgsNumber();
                                Integer numBoxInt = Boxing.boxInt(((OverviewEvent.FGSNumChanged) overviewEvent).getFgsNum());
                                overviewEventHandler$1$1$emit$1.label = 6;
                                return fgsNumber.emit(numBoxInt, overviewEventHandler$1$1$emit$1) == coroutine_suspended ? coroutine_suspended : nVar;
                            }
                            if (overviewEvent instanceof OverviewEvent.SystemUiStateChanged) {
                                this.this$0.systemUiFlags = ((OverviewEvent.SystemUiStateChanged) overviewEvent).getStateFlags();
                            } else if (overviewEvent instanceof OverviewEvent.FinishOverview) {
                                LogTagBuildersKt.info(this.this$0, "FinishOverview");
                                Activity activity = this.this$0.getCurrentActivity().get();
                                if (activity != null) {
                                    activity.finish();
                                }
                            } else if ((overviewEvent instanceof OverviewEvent.ScreenTurningOff) && this.this$0.isOverviewResumed()) {
                                LogTagBuildersKt.info(this.this$0, "OverviewEvent.ScreenTurningOff isOverviewResumed");
                                this.this$0.isOverviewResumeBeforeTurnedOff = true;
                            }
                        }
                        return nVar;
                    case 1:
                        OverviewEvent overviewEvent2 = (OverviewEvent) overviewEventHandler$1$1$emit$1.L$1;
                        C00441<T> c00441 = (C00441) overviewEventHandler$1$1$emit$1.L$0;
                        uh.a.l0(obj);
                        overviewEvent = overviewEvent2;
                        this = c00441;
                        if (((OverviewEvent.OverviewShown) overviewEvent).getTriggeredFromAltTab()) {
                            this.this$0.closeSystemWindow();
                        }
                        return nVar;
                    case 2:
                        uh.a.l0(obj);
                    case 3:
                        overviewEventHandler = (OverviewEventHandler) overviewEventHandler$1$1$emit$1.L$0;
                        uh.a.l0(obj);
                        overviewEventHandler.startPip();
                        return nVar;
                    case 4:
                        uh.a.l0(obj);
                        return nVar;
                    case 5:
                        uh.a.l0(obj);
                    case 6:
                        uh.a.l0(obj);
                    default:
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
            }

            @Override // kotlinx.coroutines.flow.FlowCollector
            public /* bridge */ /* synthetic */ Object emit(Object obj, Continuation continuation) {
                return emit((OverviewEvent) obj, (Continuation<? super n>) continuation);
            }
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.recents.OverviewEventHandler$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.recents.OverviewEventHandler$2", f = "OverviewEventHandler.kt", i = {}, l = {181}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        int label;

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return OverviewEventHandler.this.new AnonymousClass2(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                g0 g0Var = OverviewEventHandler.this.gestureEvent;
                final OverviewEventHandler overviewEventHandler = OverviewEventHandler.this;
                FlowCollector flowCollector = new FlowCollector() { // from class: com.honeyspace.recents.OverviewEventHandler.2.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit((GestureEvent) obj2, (Continuation<? super n>) continuation);
                    }

                    public final Object emit(GestureEvent gestureEvent, Continuation<? super n> continuation) {
                        if (gestureEvent instanceof RecentsAnimation) {
                            overviewEventHandler.isRecentsAnimationRunning = ((RecentsAnimation) gestureEvent).getStarted();
                            if (!overviewEventHandler.isRecentsAnimationRunning) {
                                OverviewEventHandler overviewEventHandler2 = overviewEventHandler;
                                LogTagBuildersKt.info(overviewEventHandler2, "onRecentAnimationFinishCallback: " + (overviewEventHandler2.onRecentAnimationFinishCallback != null));
                                a aVar = overviewEventHandler.onRecentAnimationFinishCallback;
                                if (aVar != null) {
                                    aVar.mo181invoke();
                                }
                                overviewEventHandler.onRecentAnimationFinishCallback = null;
                            }
                        }
                        return n.f17980a;
                    }
                };
                this.label = 1;
                if (g0Var.collect(flowCollector, this) == coroutine_suspended) {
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
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.recents.OverviewEventHandler$closeSystemWindow$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.recents.OverviewEventHandler$closeSystemWindow$1", f = "OverviewEventHandler.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02131 extends SuspendLambda implements e {
        int label;

        public C02131(Continuation<? super C02131> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new C02131(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            ActivityManagerWrapper.getInstance().closeSystemWindows("recentapps");
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02131) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.recents.OverviewEventHandler$hideFreeForm$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.recents.OverviewEventHandler$hideFreeForm$1", f = "OverviewEventHandler.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02141 extends SuspendLambda implements e {
        int label;

        public C02141(Continuation<? super C02141> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return OverviewEventHandler.this.new C02141(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Window window;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            Activity activity = OverviewEventHandler.this.getCurrentActivity().get();
            if (activity != null && (window = activity.getWindow()) != null) {
                WindowManager.LayoutParams attributes = window.getAttributes();
                attributes.semAddExtensionFlags(67108864);
                window.setAttributes(attributes);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02141) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.recents.OverviewEventHandler$initDisplayInfoCollect$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.recents.OverviewEventHandler$initDisplayInfoCollect$1", f = "OverviewEventHandler.kt", i = {}, l = {199}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02151 extends SuspendLambda implements e {
        int label;

        public C02151(Continuation<? super C02151> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return OverviewEventHandler.this.new C02151(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                Flow<Integer> flowCreateCallback = OverviewEventHandler.this.displayInfo.createCallback();
                final OverviewEventHandler overviewEventHandler = OverviewEventHandler.this;
                FlowCollector<? super Integer> flowCollector = new FlowCollector() { // from class: com.honeyspace.recents.OverviewEventHandler.initDisplayInfoCollect.1.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit(((Number) obj2).intValue(), (Continuation<? super n>) continuation);
                    }

                    public final Object emit(int i10, Continuation<? super n> continuation) {
                        LogTagBuildersKt.info(overviewEventHandler, "semDisplayDeviceType : " + i10);
                        int i11 = overviewEventHandler.displayDeviceType;
                        n nVar = n.f17980a;
                        if (i11 == i10) {
                            return nVar;
                        }
                        overviewEventHandler.displayDeviceType = i10;
                        if (i10 == 5 && overviewEventHandler.topTaskUseCase.isRecentsTaks()) {
                            overviewEventHandler.startScreenTurningOff();
                        }
                        return nVar;
                    }
                };
                this.label = 1;
                if (flowCreateCallback.collect(flowCollector, this) == coroutine_suspended) {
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
            return ((C02151) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.recents.OverviewEventHandler$sendInitBeforeEvent$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.recents.OverviewEventHandler$sendInitBeforeEvent$1", f = "OverviewEventHandler.kt", i = {}, l = {286}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02161 extends SuspendLambda implements e {
        final /* synthetic */ boolean $requestFocus;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02161(boolean z2, Continuation<? super C02161> continuation) {
            super(2, continuation);
            this.$requestFocus = z2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return OverviewEventHandler.this.new C02161(this.$requestFocus, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                g0 g0Var = OverviewEventHandler.this.gestureEvent;
                InitBeforeEnter initBeforeEnter = new InitBeforeEnter(this.$requestFocus, null, false, false, false, true, 30, null);
                this.label = 1;
                if (g0Var.emit(initBeforeEnter, this) == coroutine_suspended) {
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
            return ((C02161) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.recents.OverviewEventHandler$sendRecentsToggleEvent$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.recents.OverviewEventHandler", f = "OverviewEventHandler.kt", i = {0}, l = {243, AppTransitionParams.TransitionParams.CLOSING_TRANSITION_DURATION_MS}, m = "sendRecentsToggleEvent", n = {"this"}, s = {"L$0"})
    public static final class C02171 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        public C02171(Continuation<? super C02171> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return OverviewEventHandler.this.sendRecentsToggleEvent(false, this);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.recents.OverviewEventHandler$startOverviewToggleEvent$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.recents.OverviewEventHandler$startOverviewToggleEvent$1", f = "OverviewEventHandler.kt", i = {}, l = {221}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02181 extends SuspendLambda implements e {
        int label;

        public C02181(Continuation<? super C02181> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return OverviewEventHandler.this.new C02181(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow<OverviewEvent> overviewCommand = OverviewEventHandler.this.getOverviewCommand();
                OverviewEvent.OverviewToggleEvent overviewToggleEvent = OverviewEvent.OverviewToggleEvent.INSTANCE;
                this.label = 1;
                if (overviewCommand.emit(overviewToggleEvent, this) == coroutine_suspended) {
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
            return ((C02181) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.recents.OverviewEventHandler$startScreenTurningOff$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.recents.OverviewEventHandler$startScreenTurningOff$1", f = "OverviewEventHandler.kt", i = {}, l = {215}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02191 extends SuspendLambda implements e {
        int label;

        public C02191(Continuation<? super C02191> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return OverviewEventHandler.this.new C02191(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow<OverviewEvent> overviewCommand = OverviewEventHandler.this.getOverviewCommand();
                OverviewEvent.ScreenTurningOff screenTurningOff = OverviewEvent.ScreenTurningOff.INSTANCE;
                this.label = 1;
                if (overviewCommand.emit(screenTurningOff, this) == coroutine_suspended) {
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
            return ((C02191) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v10, types: [android.content.BroadcastReceiver, com.honeyspace.recents.OverviewEventHandler$screenOffReceiver$1] */
    @Inject
    public OverviewEventHandler(@ApplicationContext Context context, CoroutineScope coroutineScope, OverviewEventSource overviewEventSource, n1 n1Var, g0 g0Var, GlobalSettingsDataSource globalSettingsDataSource, CoroutineDispatcher coroutineDispatcher, DisplayInfo displayInfo, TopTaskUseCase topTaskUseCase) {
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        k.m(overviewEventSource, "overviewEventSource");
        k.m(n1Var, "taskPosition");
        k.m(g0Var, "gestureEvent");
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        k.m(coroutineDispatcher, "defaultDispatcher");
        k.m(displayInfo, "displayInfo");
        k.m(topTaskUseCase, "topTaskUseCase");
        this.context = context;
        this.scope = coroutineScope;
        this.overviewEventSource = overviewEventSource;
        this.taskPosition = n1Var;
        this.gestureEvent = g0Var;
        this.globalSettingsDataSource = globalSettingsDataSource;
        this.defaultDispatcher = coroutineDispatcher;
        this.displayInfo = displayInfo;
        this.topTaskUseCase = topTaskUseCase;
        this.tag = "OverviewEventHandler";
        this.fgsNumber = SharedFlowKt.MutableSharedFlow$default(1, 0, null, 6, null);
        this.overviewCommand = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        this.currentActivity = new WeakReference<>(null);
        Object systemService = context.getSystemService("appops");
        k.k(systemService, "null cannot be cast to non-null type android.app.AppOpsManager");
        this.appOps = (AppOpsManager) systemService;
        ?? r10 = new BroadcastReceiver() { // from class: com.honeyspace.recents.OverviewEventHandler$screenOffReceiver$1
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context2, Intent intent) {
                LogTagBuildersKt.info(this.this$0, "Receive broadcast intent: " + intent);
                if (this.this$0.isOverviewResumeBeforeTurnedOff) {
                    this.this$0.startScreenTurningOff();
                    this.this$0.isOverviewResumeBeforeTurnedOff = false;
                }
            }
        };
        this.screenOffReceiver = r10;
        this.activityManager$delegate = k.G(new OverviewEventHandler$activityManager$2(this));
        context.registerReceiver(r10, new IntentFilter("android.intent.action.DREAMING_STARTED"));
        if (ModelFeature.Companion.isFoldModel()) {
            initDisplayInfoCollect();
        }
        this.displayDeviceType = context.getResources().getConfiguration().semDisplayDeviceType;
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass1(null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass2(null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void closeSystemWindow() {
        LogTagBuildersKt.info(this, "closeSystemWindow");
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.defaultDispatcher, null, new C02131(null), 2, null);
    }

    private final Intent createRecentIntent(Context context) {
        Intent flags = new Intent("android.intent.action.MAIN").addCategory("android.intent.category.DEFAULT").setComponent(new ComponentName(context.getPackageName(), "com.android.quickstep.RecentsActivity")).setFlags(268435456);
        k.l(flags, "Intent(Intent.ACTION_MAI…t.FLAG_ACTIVITY_NEW_TASK)");
        return flags;
    }

    private final ActivityManager getActivityManager() {
        return (ActivityManager) this.activityManager$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean getNewDexEnabled() {
        Integer num = (Integer) this.globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getSYSTEM_SETTINGS_NEW_DEX()).getValue();
        return num != null && num.intValue() == 1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean hasNavigationBar() {
        Resources system = Resources.getSystem();
        int identifier = system.getIdentifier("config_showNavigationBar", "bool", "android");
        return identifier > 0 && system.getBoolean(identifier);
    }

    private final void hideFreeForm() {
        BuildersKt__Builders_commonKt.launch$default(this.scope, Dispatchers.getMain(), null, new C02141(null), 2, null);
    }

    private final void initDisplayInfoCollect() {
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C02151(null), 3, null);
    }

    private final boolean isEnabledPipAppOps(ActivityManager.RunningTaskInfo runningTaskInfo) {
        if (runningTaskInfo.topActivity == null) {
            return false;
        }
        Task taskFrom = Task.from(new Task.TaskKey(runningTaskInfo), runningTaskInfo, false);
        ActivityInfo activityInfo = PackageManagerWrapper.getInstance().getActivityInfo(taskFrom.topActivity, taskFrom.key.userId);
        ApplicationInfo applicationInfo = activityInfo.applicationInfo;
        return applicationInfo != null && this.appOps.checkOpNoThrow("android:picture_in_picture", applicationInfo.uid, activityInfo.packageName) == 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isInPinnedMode() {
        return getActivityManager().getLockTaskModeState() == 2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isOverviewResumed() {
        Activity activity = this.currentActivity.get();
        return activity != null && activity.semIsResumed();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isRunningTaskPip(ActivityManager.RunningTaskInfo runningTaskInfo) {
        return TaskInfoCompat.getPipParams(runningTaskInfo) != null && TaskInfoCompat.isAutoEnterPipEnabled(runningTaskInfo) && isEnabledPipAppOps(runningTaskInfo) && !ActivityManagerWrapper.getInstance().pipIsActive();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isScreenPinningActive() {
        return (this.systemUiFlags & 1) != 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:23:0x00aa A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    public final Object sendRecentsToggleEvent(boolean z2, Continuation<? super n> continuation) {
        C02171 c02171;
        n1 n1Var;
        RecentsToggleEvent recentsToggleEvent;
        OverviewEventHandler overviewEventHandler = this;
        if (continuation instanceof C02171) {
            c02171 = (C02171) continuation;
            int i6 = c02171.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                c02171.label = i6 - Integer.MIN_VALUE;
            } else {
                c02171 = overviewEventHandler.new C02171(continuation);
            }
        } else {
            c02171 = overviewEventHandler.new C02171(continuation);
        }
        Object obj = c02171.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = c02171.label;
        n nVar = n.f17980a;
        if (i10 == 0) {
            uh.a.l0(obj);
            LogTagBuildersKt.info(overviewEventHandler, "send RecentsToggleEvent : " + canOpenRecents() + " " + overviewEventHandler.topTaskUseCase.isHomeTask());
            overviewEventHandler.requestFocus = z2;
            if (canOpenRecents()) {
                g0 g0Var = overviewEventHandler.gestureEvent;
                InitBeforeEnter initBeforeEnter = new InitBeforeEnter(z2, null, overviewEventHandler.topTaskUseCase.isHomeTask(), false, true, false, 42, null);
                c02171.L$0 = overviewEventHandler;
                c02171.label = 1;
                if (g0Var.emit(initBeforeEnter, c02171) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                n1Var = overviewEventHandler.taskPosition;
                recentsToggleEvent = RecentsToggleEvent.INSTANCE;
                c02171.L$0 = null;
                c02171.label = 2;
                if (n1Var.emit(recentsToggleEvent, c02171) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else if (i10 == 1) {
            overviewEventHandler = (OverviewEventHandler) c02171.L$0;
            uh.a.l0(obj);
            n1Var = overviewEventHandler.taskPosition;
            recentsToggleEvent = RecentsToggleEvent.INSTANCE;
            c02171.L$0 = null;
            c02171.label = 2;
            if (n1Var.emit(recentsToggleEvent, c02171) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return nVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void startOverviewToggleEvent() {
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C02181(null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void startPip() {
        hideFreeForm();
        Intent intent = new Intent(createRecentIntent(this.context));
        intent.putExtra(PIP_INTENT_TO_RECENT, true);
        this.context.startActivity(intent, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void startScreenTurningOff() {
        LogTagBuildersKt.info(this, "startScreenTurningOff");
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C02191(null), 3, null);
    }

    public final boolean canOpenRecents() {
        return this.fullscreenProgress == null;
    }

    public final WeakReference<Activity> getCurrentActivity() {
        return this.currentActivity;
    }

    public final MutableSharedFlow<Integer> getFgsNumber() {
        return this.fgsNumber;
    }

    public final MutableSharedFlow<OverviewEvent> getOverviewCommand() {
        return this.overviewCommand;
    }

    public final boolean getRequestFocus() {
        return this.requestFocus;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void sendInitBeforeEvent(boolean z2) {
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C02161(z2, null), 3, null);
    }

    public final void setCurrentActivity(WeakReference<Activity> weakReference) {
        k.m(weakReference, "<set-?>");
        this.currentActivity = weakReference;
    }

    public final void setRequestFocus(boolean z2) {
        this.requestFocus = z2;
    }

    public final void updateFullscreenProgress(c cVar) {
        LogTagBuildersKt.info(this, "updateFullscreenProgress: " + cVar);
        this.fullscreenProgress = cVar;
    }
}
