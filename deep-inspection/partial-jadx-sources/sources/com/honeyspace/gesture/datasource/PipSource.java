package com.honeyspace.gesture.datasource;

import android.app.ActivityTaskManager;
import androidx.fragment.app.y;
import com.android.systemui.shared.system.TaskStackChangeListener;
import com.android.systemui.shared.system.TaskStackChangeListeners;
import com.android.wm.shell.pip.d;
import com.android.wm.shell.pip.f;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class PipSource implements LogTag {
    private final MutableStateFlow<Integer> _cornerRadius;
    private boolean _pipIsActive;
    private final MutableStateFlow<Integer> _shadowRadius;
    private final StateFlow<Integer> cornerRadius;
    private final CoroutineDispatcher dispatcher;
    private final d pip;
    private final CoroutineScope scope;
    private final StateFlow<Integer> shadowRadius;
    private final String tag;

    /* JADX INFO: renamed from: com.honeyspace.gesture.datasource.PipSource$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.datasource.PipSource$1", f = "PipSource.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return PipSource.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            final PipSource pipSource = PipSource.this;
            PipSource.this.pip.b(new f() { // from class: com.honeyspace.gesture.datasource.PipSource$1$listener$1
                @Override // com.android.wm.shell.pip.g
                public void onExpandPip() {
                    LogTagBuildersKt.info(pipSource, "onPipAnimationStarted");
                }

                @Override // com.android.wm.shell.pip.g
                public void onPipAnimationStarted() {
                    LogTagBuildersKt.info(pipSource, "onPipAnimationStarted");
                }

                @Override // com.android.wm.shell.pip.g
                public void onPipResourceDimensionsChanged(int i6, int i10) {
                    LogTagBuildersKt.info(pipSource, "onPipResourceDimensionsChanged(): cornerRadius = " + i6 + ", shadowRadius = " + i10);
                    BuildersKt__Builders_commonKt.launch$default(pipSource.scope, null, null, new PipSource$1$listener$1$onPipResourceDimensionsChanged$1(pipSource, i6, i10, null), 3, null);
                }
            });
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.gesture.datasource.PipSource$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.gesture.datasource.PipSource$2", f = "PipSource.kt", i = {0}, l = {88}, m = "invokeSuspend", n = {"listener"}, s = {"L$0"})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        private /* synthetic */ Object L$0;
        int label;

        /* JADX INFO: renamed from: com.honeyspace.gesture.datasource.PipSource$2$1, reason: invalid class name */
        @DebugMetadata(c = "com.honeyspace.gesture.datasource.PipSource$2$1", f = "PipSource.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class AnonymousClass1 extends SuspendLambda implements e {
            int label;
            final /* synthetic */ PipSource this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(PipSource pipSource, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.this$0 = pipSource;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.this$0, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                this.this$0.set_pipIsActive(ActivityTaskManager.getService().getRootTaskInfo(2, 0) != null);
                return n.f17980a;
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = PipSource.this.new AnonymousClass2(continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            Throwable th2;
            TaskStackChangeListener taskStackChangeListener;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
                final PipSource pipSource = PipSource.this;
                TaskStackChangeListener taskStackChangeListener2 = new TaskStackChangeListener() { // from class: com.honeyspace.gesture.datasource.PipSource$2$listener$1
                    @Override // com.android.systemui.shared.system.TaskStackChangeListener
                    public void onActivityPinned(String str, int i10, int i11, int i12) {
                        pipSource.set_pipIsActive(true);
                    }

                    @Override // com.android.systemui.shared.system.TaskStackChangeListener
                    public void onActivityUnpinned() {
                        pipSource.set_pipIsActive(false);
                    }
                };
                try {
                    TaskStackChangeListeners.getInstance().registerTaskStackListener(taskStackChangeListener2);
                    BuildersKt__Builders_commonKt.launch$default(coroutineScope, PipSource.this.dispatcher, null, new AnonymousClass1(PipSource.this, null), 2, null);
                    this.L$0 = taskStackChangeListener2;
                    this.label = 1;
                    if (DelayKt.awaitCancellation(this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    taskStackChangeListener = taskStackChangeListener2;
                } catch (Throwable th3) {
                    th2 = th3;
                    taskStackChangeListener = taskStackChangeListener2;
                    TaskStackChangeListeners.getInstance().unregisterTaskStackListener(taskStackChangeListener);
                    throw th2;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                taskStackChangeListener = (PipSource$2$listener$1) this.L$0;
                try {
                    uh.a.l0(obj);
                } catch (Throwable th4) {
                    th2 = th4;
                    TaskStackChangeListeners.getInstance().unregisterTaskStackListener(taskStackChangeListener);
                    throw th2;
                }
            }
            throw new y();
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public PipSource(CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, d dVar) {
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "dispatcher");
        k.m(dVar, "pip");
        this.scope = coroutineScope;
        this.dispatcher = coroutineDispatcher;
        this.pip = dVar;
        this.tag = "PipSource";
        MutableStateFlow<Integer> MutableStateFlow = StateFlowKt.MutableStateFlow(0);
        this._cornerRadius = MutableStateFlow;
        this.cornerRadius = FlowKt.asStateFlow(MutableStateFlow);
        MutableStateFlow<Integer> MutableStateFlow2 = StateFlowKt.MutableStateFlow(0);
        this._shadowRadius = MutableStateFlow2;
        this.shadowRadius = FlowKt.asStateFlow(MutableStateFlow2);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass1(null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass2(null), 3, null);
    }

    public final StateFlow<Integer> getCornerRadius() {
        return this.cornerRadius;
    }

    public final boolean getPipIsActive() {
        return this._pipIsActive;
    }

    public final StateFlow<Integer> getShadowRadius() {
        return this.shadowRadius;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final boolean get_pipIsActive() {
        return this._pipIsActive;
    }

    public final void set_pipIsActive(boolean z2) {
        this._pipIsActive = z2;
    }
}
