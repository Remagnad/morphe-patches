package com.honeyspace.gesture.usecase;

import android.app.ActivityManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import androidx.fragment.app.y;
import com.android.systemui.shared.launcher.WindowConfigurationCompat;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.repository.task.TopTaskRepository;
import com.honeyspace.transition.data.AppTransitionParams;
import gi.k;
import java.util.Collection;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.ExecutorCoroutineDispatcher;
import kotlinx.coroutines.ExecutorsKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.StateFlow;
import mm.n;
import nm.m;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class TopTaskUseCase implements LogTag {
    public static final String ACTION_ASK_USER_TO_ALLOW_DATA_CONNECTION = "com.samsung.android.app.telephonyui.action.ASK_USER_TO_ALLOW_DATA_CONNECTION";
    public static final Companion Companion = new Companion(null);
    public static final String GOOGLE_SETUP_WIZARD_PACKAGE_NAME = "com.google.android.setupwizard";
    private static final ActivityManager.RunningTaskInfo INVALID;
    public static final String KIDS_HOME_PACKAGE_NAME = "com.sec.android.app.kidshome";
    public static final String SEC_SETUP_WIZARD_PACKAGE_NAME = "com.sec.android.app.SecSetupWizard";
    public static final String SUB_HOME_CLASS_NAME = "com.android.systemui.subscreen.SubHomeActivity";
    private ActivityManager.RunningTaskInfo _topTask;
    private final ExecutorCoroutineDispatcher dispatcher;
    private final CoroutineScope scope;
    private final String tag;
    private final TopTaskRepository topTaskRepository;

    /* JADX INFO: renamed from: com.honeyspace.gesture.usecase.TopTaskUseCase$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.usecase.TopTaskUseCase$1", f = "TopTaskUseCase.kt", i = {}, l = {37, 37}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TopTaskUseCase.this.new AnonymousClass1(continuation);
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
                throw new y();
            }
            a.l0(obj);
            final StateFlow<List<ActivityManager.RunningTaskInfo>> topTasks = TopTaskUseCase.this.topTaskRepository.getTopTasks();
            final Flow<ActivityManager.RunningTaskInfo> flow = new Flow<ActivityManager.RunningTaskInfo>() { // from class: com.honeyspace.gesture.usecase.TopTaskUseCase$1$invokeSuspend$$inlined$map$1

                /* JADX INFO: renamed from: com.honeyspace.gesture.usecase.TopTaskUseCase$1$invokeSuspend$$inlined$map$1$2, reason: invalid class name */
                public static final class AnonymousClass2<T> implements FlowCollector {
                    final /* synthetic */ FlowCollector $this_unsafeFlow;

                    /* JADX INFO: renamed from: com.honeyspace.gesture.usecase.TopTaskUseCase$1$invokeSuspend$$inlined$map$1$2$1, reason: invalid class name */
                    @DebugMetadata(c = "com.honeyspace.gesture.usecase.TopTaskUseCase$1$invokeSuspend$$inlined$map$1$2", f = "TopTaskUseCase.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
                    public static final class AnonymousClass1 extends ContinuationImpl {
                        Object L$0;
                        int label;
                        /* synthetic */ Object result;

                        public AnonymousClass1(Continuation continuation) {
                            super(continuation);
                        }

                        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                        public final Object invokeSuspend(Object obj) {
                            this.result = obj;
                            this.label |= Integer.MIN_VALUE;
                            return AnonymousClass2.this.emit(null, this);
                        }
                    }

                    public AnonymousClass2(FlowCollector flowCollector) {
                        this.$this_unsafeFlow = flowCollector;
                    }

                    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public final Object emit(Object obj, Continuation continuation) {
                        AnonymousClass1 anonymousClass1;
                        if (continuation instanceof AnonymousClass1) {
                            anonymousClass1 = (AnonymousClass1) continuation;
                            int i6 = anonymousClass1.label;
                            if ((i6 & Integer.MIN_VALUE) != 0) {
                                anonymousClass1.label = i6 - Integer.MIN_VALUE;
                            } else {
                                anonymousClass1 = new AnonymousClass1(continuation);
                            }
                        } else {
                            anonymousClass1 = new AnonymousClass1(continuation);
                        }
                        Object obj2 = anonymousClass1.result;
                        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                        int i10 = anonymousClass1.label;
                        if (i10 == 0) {
                            a.l0(obj2);
                            FlowCollector flowCollector = this.$this_unsafeFlow;
                            Object objI0 = m.I0((List) obj);
                            anonymousClass1.label = 1;
                            if (flowCollector.emit(objI0, anonymousClass1) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        } else {
                            if (i10 != 1) {
                                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                            }
                            a.l0(obj2);
                        }
                        return n.f17980a;
                    }
                }

                @Override // kotlinx.coroutines.flow.Flow
                public Object collect(FlowCollector<? super ActivityManager.RunningTaskInfo> flowCollector, Continuation continuation) {
                    Object objCollect = topTasks.collect(new AnonymousClass2(flowCollector), continuation);
                    return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : n.f17980a;
                }
            };
            final TopTaskUseCase topTaskUseCase = TopTaskUseCase.this;
            Flow<ActivityManager.RunningTaskInfo> flow2 = new Flow<ActivityManager.RunningTaskInfo>() { // from class: com.honeyspace.gesture.usecase.TopTaskUseCase$1$invokeSuspend$$inlined$filter$1

                /* JADX INFO: renamed from: com.honeyspace.gesture.usecase.TopTaskUseCase$1$invokeSuspend$$inlined$filter$1$2, reason: invalid class name */
                public static final class AnonymousClass2<T> implements FlowCollector {
                    final /* synthetic */ FlowCollector $this_unsafeFlow;
                    final /* synthetic */ TopTaskUseCase this$0;

                    /* JADX INFO: renamed from: com.honeyspace.gesture.usecase.TopTaskUseCase$1$invokeSuspend$$inlined$filter$1$2$1, reason: invalid class name */
                    @DebugMetadata(c = "com.honeyspace.gesture.usecase.TopTaskUseCase$1$invokeSuspend$$inlined$filter$1$2", f = "TopTaskUseCase.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
                    public static final class AnonymousClass1 extends ContinuationImpl {
                        Object L$0;
                        Object L$1;
                        int label;
                        /* synthetic */ Object result;

                        public AnonymousClass1(Continuation continuation) {
                            super(continuation);
                        }

                        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                        public final Object invokeSuspend(Object obj) {
                            this.result = obj;
                            this.label |= Integer.MIN_VALUE;
                            return AnonymousClass2.this.emit(null, this);
                        }
                    }

                    public AnonymousClass2(FlowCollector flowCollector, TopTaskUseCase topTaskUseCase) {
                        this.$this_unsafeFlow = flowCollector;
                        this.this$0 = topTaskUseCase;
                    }

                    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public final Object emit(Object obj, Continuation continuation) {
                        AnonymousClass1 anonymousClass1;
                        if (continuation instanceof AnonymousClass1) {
                            anonymousClass1 = (AnonymousClass1) continuation;
                            int i6 = anonymousClass1.label;
                            if ((i6 & Integer.MIN_VALUE) != 0) {
                                anonymousClass1.label = i6 - Integer.MIN_VALUE;
                            } else {
                                anonymousClass1 = new AnonymousClass1(continuation);
                            }
                        } else {
                            anonymousClass1 = new AnonymousClass1(continuation);
                        }
                        Object obj2 = anonymousClass1.result;
                        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                        int i10 = anonymousClass1.label;
                        if (i10 == 0) {
                            a.l0(obj2);
                            FlowCollector flowCollector = this.$this_unsafeFlow;
                            if (!k.d(this.this$0._topTask, (ActivityManager.RunningTaskInfo) obj)) {
                                anonymousClass1.label = 1;
                                if (flowCollector.emit(obj, anonymousClass1) == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                            }
                        } else {
                            if (i10 != 1) {
                                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                            }
                            a.l0(obj2);
                        }
                        return n.f17980a;
                    }
                }

                @Override // kotlinx.coroutines.flow.Flow
                public Object collect(FlowCollector<? super ActivityManager.RunningTaskInfo> flowCollector, Continuation continuation) {
                    Object objCollect = flow.collect(new AnonymousClass2(flowCollector, topTaskUseCase), continuation);
                    return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : n.f17980a;
                }
            };
            CoroutineScope coroutineScope = TopTaskUseCase.this.scope;
            this.label = 1;
            obj = FlowKt.stateIn(flow2, coroutineScope, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            final TopTaskUseCase topTaskUseCase2 = TopTaskUseCase.this;
            FlowCollector flowCollector = new FlowCollector() { // from class: com.honeyspace.gesture.usecase.TopTaskUseCase.1.3
                @Override // kotlinx.coroutines.flow.FlowCollector
                public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                    return emit((ActivityManager.RunningTaskInfo) obj2, (Continuation<? super n>) continuation);
                }

                public final Object emit(ActivityManager.RunningTaskInfo runningTaskInfo, Continuation<? super n> continuation) {
                    LogTagBuildersKt.info(topTaskUseCase2, "topTasks " + (runningTaskInfo != null ? Boxing.boxInt(runningTaskInfo.taskId) : null) + " " + (runningTaskInfo != null ? runningTaskInfo.topActivity : null));
                    TopTaskUseCase topTaskUseCase3 = topTaskUseCase2;
                    if (runningTaskInfo == null) {
                        runningTaskInfo = TopTaskUseCase.Companion.getINVALID();
                    }
                    topTaskUseCase3._topTask = runningTaskInfo;
                    return n.f17980a;
                }
            };
            this.label = 2;
            if (((StateFlow) obj).collect(flowCollector, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            throw new y();
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final ActivityManager.RunningTaskInfo getINVALID() {
            return TopTaskUseCase.INVALID;
        }
    }

    static {
        ActivityManager.RunningTaskInfo runningTaskInfo = new ActivityManager.RunningTaskInfo();
        runningTaskInfo.baseIntent = new Intent();
        INVALID = runningTaskInfo;
    }

    @Inject
    public TopTaskUseCase(CoroutineScope coroutineScope, TopTaskRepository topTaskRepository) {
        k.m(coroutineScope, "scope");
        k.m(topTaskRepository, "topTaskRepository");
        this.scope = coroutineScope;
        this.topTaskRepository = topTaskRepository;
        this.tag = "TopTaskUseCase";
        ExecutorService executorServiceNewSingleThreadExecutor = Executors.newSingleThreadExecutor();
        k.l(executorServiceNewSingleThreadExecutor, "newSingleThreadExecutor()");
        ExecutorCoroutineDispatcher executorCoroutineDispatcherFrom = ExecutorsKt.from(executorServiceNewSingleThreadExecutor);
        this.dispatcher = executorCoroutineDispatcherFrom;
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, executorCoroutineDispatcherFrom, null, new AnonymousClass1(null), 2, null);
        this._topTask = INVALID;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final ActivityManager.RunningTaskInfo getTopTask() {
        return this._topTask;
    }

    public final boolean hasFreeForm() {
        return this.topTaskRepository.getHasFreeForm();
    }

    public final boolean isDefaultHomeTask(Context context) {
        k.m(context, "context");
        if (isHomeTask()) {
            ComponentName componentName = this._topTask.baseActivity;
            if (k.d(componentName != null ? componentName.getPackageName() : null, context.getPackageName())) {
                return true;
            }
        }
        return false;
    }

    public final boolean isExcludedAssistant() {
        return WindowConfigurationCompat.getActivityType(this._topTask) == 4 && (getTopTask().baseIntent.getFlags() & AppTransitionParams.TransitionParams.FLAG_GESTURE) != 0;
    }

    public final boolean isHomeTask() {
        return WindowConfigurationCompat.getActivityType(this._topTask) == 2;
    }

    /* JADX WARN: Code duplicated, block: B:26:0x0067  */
    public final boolean isIncludeDialogBeforeLauncher() {
        boolean z2;
        List<ActivityManager.RunningTaskInfo> value = this.topTaskRepository.getTopTasks().getValue();
        if ((value instanceof Collection) && value.isEmpty()) {
            return false;
        }
        for (ActivityManager.RunningTaskInfo runningTaskInfo : value) {
            if (k.d(runningTaskInfo, INVALID)) {
                z2 = false;
            } else {
                if (!k.d(ACTION_ASK_USER_TO_ALLOW_DATA_CONNECTION, runningTaskInfo.baseIntent.getAction())) {
                    ComponentName componentName = runningTaskInfo.topActivity;
                    if (!dn.n.k0(componentName != null ? componentName.getPackageName() : null, SEC_SETUP_WIZARD_PACKAGE_NAME, false)) {
                        ComponentName componentName2 = runningTaskInfo.topActivity;
                        if (!dn.n.k0(componentName2 != null ? componentName2.getPackageName() : null, GOOGLE_SETUP_WIZARD_PACKAGE_NAME, false)) {
                            z2 = false;
                        }
                    }
                }
                z2 = true;
            }
            if (z2) {
                return true;
            }
        }
        return false;
    }

    public final boolean isKidsHomeTask() {
        ComponentName componentName = this._topTask.topActivity;
        return dn.n.k0(componentName != null ? componentName.getPackageName() : null, KIDS_HOME_PACKAGE_NAME, false);
    }

    public final boolean isRecentsTaks() {
        return WindowConfigurationCompat.getActivityType(this._topTask) == 3;
    }

    public final boolean isRootChooseActivity() {
        return "android.intent.action.CHOOSER".equals(this._topTask.baseIntent.getAction());
    }

    public final boolean isSubHomeTask() {
        ComponentName componentName = this._topTask.topActivity;
        return dn.n.k0(componentName != null ? componentName.getClassName() : null, "com.android.systemui.subscreen.SubHomeActivity", false);
    }

    public final int taskId() {
        return this._topTask.taskId;
    }
}
