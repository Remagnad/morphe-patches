package androidx.lifecycle;

import gi.k;
import java.util.concurrent.CancellationException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.DebugProbesKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CancellableContinuationImpl;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.MainCoroutineDispatcher;
import kotlinx.coroutines.sync.Mutex;
import kotlinx.coroutines.sync.MutexKt;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes.dex */
public final class RepeatOnLifecycleKt {

    /* JADX INFO: renamed from: androidx.lifecycle.RepeatOnLifecycleKt$repeatOnLifecycle$3, reason: invalid class name */
    @DebugMetadata(c = "androidx.lifecycle.RepeatOnLifecycleKt$repeatOnLifecycle$3", f = "RepeatOnLifecycle.kt", i = {}, l = {84}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass3 extends SuspendLambda implements e {
        final /* synthetic */ e $block;
        final /* synthetic */ Lifecycle.State $state;
        final /* synthetic */ Lifecycle $this_repeatOnLifecycle;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX INFO: renamed from: androidx.lifecycle.RepeatOnLifecycleKt$repeatOnLifecycle$3$1, reason: invalid class name */
        @DebugMetadata(c = "androidx.lifecycle.RepeatOnLifecycleKt$repeatOnLifecycle$3$1", f = "RepeatOnLifecycle.kt", i = {0, 0}, l = {166}, m = "invokeSuspend", n = {"launchedJob", "observer"}, s = {"L$0", "L$1"})
        public static final class AnonymousClass1 extends SuspendLambda implements e {
            final /* synthetic */ CoroutineScope $$this$coroutineScope;
            final /* synthetic */ e $block;
            final /* synthetic */ Lifecycle.State $state;
            final /* synthetic */ Lifecycle $this_repeatOnLifecycle;
            Object L$0;
            Object L$1;
            Object L$2;
            Object L$3;
            Object L$4;
            Object L$5;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(Lifecycle lifecycle, Lifecycle.State state, CoroutineScope coroutineScope, e eVar, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.$this_repeatOnLifecycle = lifecycle;
                this.$state = state;
                this.$$this$coroutineScope = coroutineScope;
                this.$block = eVar;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.$this_repeatOnLifecycle, this.$state, this.$$this$coroutineScope, this.$block, continuation);
            }

            /* JADX WARN: Not initialized variable reg: 6, insn: 0x00bc: IGET (r3 I:java.lang.Object) = (r6 I:kotlin.jvm.internal.z) kotlin.jvm.internal.z.e java.lang.Object, block:B:28:0x00bc */
            /* JADX WARN: Type inference failed for: r2v0, types: [int, kotlin.jvm.internal.z] */
            /* JADX WARN: Type inference failed for: r6v0, types: [kotlin.jvm.internal.z] */
            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                ?? r10;
                final z zVar;
                z zVar2;
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                ?? r11 = this.label;
                n nVar = n.f17980a;
                try {
                    if (r11 == 0) {
                        uh.a.l0(obj);
                        if (this.$this_repeatOnLifecycle.getCurrentState() == Lifecycle.State.DESTROYED) {
                            return nVar;
                        }
                        zVar = new z();
                        zVar2 = new z();
                        Lifecycle.State state = this.$state;
                        Lifecycle lifecycle = this.$this_repeatOnLifecycle;
                        final CoroutineScope coroutineScope = this.$$this$coroutineScope;
                        final e eVar = this.$block;
                        this.L$0 = zVar;
                        this.L$1 = zVar2;
                        this.L$2 = state;
                        this.L$3 = lifecycle;
                        this.L$4 = coroutineScope;
                        this.L$5 = eVar;
                        this.label = 1;
                        final CancellableContinuationImpl cancellableContinuationImpl = new CancellableContinuationImpl(IntrinsicsKt.intercepted(this), 1);
                        cancellableContinuationImpl.initCancellability();
                        final Lifecycle.Event eventUpTo = Lifecycle.Event.upTo(state);
                        final Lifecycle.Event eventDownFrom = Lifecycle.Event.downFrom(state);
                        final Mutex mutexMutex$default = MutexKt.Mutex$default(false, 1, null);
                        LifecycleEventObserver lifecycleEventObserver = new LifecycleEventObserver() { // from class: androidx.lifecycle.RepeatOnLifecycleKt$repeatOnLifecycle$3$1$1$1

                            /* JADX INFO: renamed from: androidx.lifecycle.RepeatOnLifecycleKt$repeatOnLifecycle$3$1$1$1$1, reason: invalid class name */
                            @DebugMetadata(c = "androidx.lifecycle.RepeatOnLifecycleKt$repeatOnLifecycle$3$1$1$1$1", f = "RepeatOnLifecycle.kt", i = {0, 1}, l = {171, 110}, m = "invokeSuspend", n = {"$this$withLock_u24default$iv", "$this$withLock_u24default$iv"}, s = {"L$0", "L$0"})
                            public static final class AnonymousClass1 extends SuspendLambda implements e {
                                final /* synthetic */ e $block;
                                final /* synthetic */ Mutex $mutex;
                                Object L$0;
                                Object L$1;
                                int label;

                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                public AnonymousClass1(Mutex mutex, e eVar, Continuation<? super AnonymousClass1> continuation) {
                                    super(2, continuation);
                                    this.$mutex = mutex;
                                    this.$block = eVar;
                                }

                                @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                                public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                                    return new AnonymousClass1(this.$mutex, this.$block, continuation);
                                }

                                @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                                public final Object invokeSuspend(Object obj) throws Throwable {
                                    Mutex mutex;
                                    e eVar;
                                    Throwable th2;
                                    Mutex mutex2;
                                    Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                                    int i6 = this.label;
                                    try {
                                        if (i6 == 0) {
                                            uh.a.l0(obj);
                                            mutex = this.$mutex;
                                            eVar = this.$block;
                                            this.L$0 = mutex;
                                            this.L$1 = eVar;
                                            this.label = 1;
                                            if (mutex.lock(null, this) == coroutine_suspended) {
                                                return coroutine_suspended;
                                            }
                                        } else {
                                            if (i6 != 1) {
                                                if (i6 != 2) {
                                                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                                                }
                                                mutex2 = (Mutex) this.L$0;
                                                try {
                                                    uh.a.l0(obj);
                                                    mutex2.unlock(null);
                                                    return n.f17980a;
                                                } catch (Throwable th3) {
                                                    th2 = th3;
                                                    mutex2.unlock(null);
                                                    throw th2;
                                                }
                                            }
                                            eVar = (e) this.L$1;
                                            Mutex mutex3 = (Mutex) this.L$0;
                                            uh.a.l0(obj);
                                            mutex = mutex3;
                                        }
                                        RepeatOnLifecycleKt$repeatOnLifecycle$3$1$1$1$1$1$1 repeatOnLifecycleKt$repeatOnLifecycle$3$1$1$1$1$1$1 = new RepeatOnLifecycleKt$repeatOnLifecycle$3$1$1$1$1$1$1(eVar, null);
                                        this.L$0 = mutex;
                                        this.L$1 = null;
                                        this.label = 2;
                                        if (CoroutineScopeKt.coroutineScope(repeatOnLifecycleKt$repeatOnLifecycle$3$1$1$1$1$1$1, this) == coroutine_suspended) {
                                            return coroutine_suspended;
                                        }
                                        mutex2 = mutex;
                                        mutex2.unlock(null);
                                        return n.f17980a;
                                    } catch (Throwable th4) {
                                        Mutex mutex4 = mutex;
                                        th2 = th4;
                                        mutex2 = mutex4;
                                        mutex2.unlock(null);
                                        throw th2;
                                    }
                                }

                                @Override // um.e
                                public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                                    return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
                                }
                            }

                            @Override // androidx.lifecycle.LifecycleEventObserver
                            public final void onStateChanged(LifecycleOwner lifecycleOwner, Lifecycle.Event event) {
                                k.m(lifecycleOwner, "<anonymous parameter 0>");
                                k.m(event, "event");
                                if (event == eventUpTo) {
                                    zVar.f16619e = BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass1(mutexMutex$default, eVar, null), 3, null);
                                    return;
                                }
                                if (event == eventDownFrom) {
                                    Job job = (Job) zVar.f16619e;
                                    if (job != null) {
                                        Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                                    }
                                    zVar.f16619e = null;
                                }
                                if (event == Lifecycle.Event.ON_DESTROY) {
                                    cancellableContinuationImpl.resumeWith(n.f17980a);
                                }
                            }
                        };
                        zVar2.f16619e = lifecycleEventObserver;
                        lifecycle.addObserver(lifecycleEventObserver);
                        Object result = cancellableContinuationImpl.getResult();
                        if (result == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                            DebugProbesKt.probeCoroutineSuspended(this);
                        }
                        if (result == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    } else {
                        if (r11 != 1) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        zVar2 = (z) this.L$1;
                        zVar = (z) this.L$0;
                        uh.a.l0(obj);
                    }
                    Job job = (Job) zVar.f16619e;
                    if (job != null) {
                        Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                    }
                    LifecycleEventObserver lifecycleEventObserver2 = (LifecycleEventObserver) zVar2.f16619e;
                    if (lifecycleEventObserver2 != null) {
                        this.$this_repeatOnLifecycle.removeObserver(lifecycleEventObserver2);
                    }
                    return nVar;
                } catch (Throwable th2) {
                    Job job2 = (Job) r10.f16619e;
                    if (job2 != null) {
                        Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
                    }
                    LifecycleEventObserver lifecycleEventObserver3 = (LifecycleEventObserver) r11.f16619e;
                    if (lifecycleEventObserver3 != null) {
                        this.$this_repeatOnLifecycle.removeObserver(lifecycleEventObserver3);
                    }
                    throw th2;
                }
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass3(Lifecycle lifecycle, Lifecycle.State state, e eVar, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$this_repeatOnLifecycle = lifecycle;
            this.$state = state;
            this.$block = eVar;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass3 anonymousClass3 = new AnonymousClass3(this.$this_repeatOnLifecycle, this.$state, this.$block, continuation);
            anonymousClass3.L$0 = obj;
            return anonymousClass3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
                MainCoroutineDispatcher immediate = Dispatchers.getMain().getImmediate();
                AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.$this_repeatOnLifecycle, this.$state, coroutineScope, this.$block, null);
                this.label = 1;
                if (BuildersKt.withContext(immediate, anonymousClass1, this) == coroutine_suspended) {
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
            return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public static final Object repeatOnLifecycle(Lifecycle lifecycle, Lifecycle.State state, e eVar, Continuation<? super n> continuation) {
        Object objCoroutineScope;
        if (!(state != Lifecycle.State.INITIALIZED)) {
            throw new IllegalArgumentException("repeatOnLifecycle cannot start work with the INITIALIZED lifecycle state.".toString());
        }
        Lifecycle.State currentState = lifecycle.getCurrentState();
        Lifecycle.State state2 = Lifecycle.State.DESTROYED;
        n nVar = n.f17980a;
        return (currentState != state2 && (objCoroutineScope = CoroutineScopeKt.coroutineScope(new AnonymousClass3(lifecycle, state, eVar, null), continuation)) == IntrinsicsKt.getCOROUTINE_SUSPENDED()) ? objCoroutineScope : nVar;
    }

    public static final Object repeatOnLifecycle(LifecycleOwner lifecycleOwner, Lifecycle.State state, e eVar, Continuation<? super n> continuation) {
        Lifecycle lifecycle = lifecycleOwner.getLifecycle();
        k.l(lifecycle, "lifecycle");
        Object objRepeatOnLifecycle = repeatOnLifecycle(lifecycle, state, eVar, continuation);
        return objRepeatOnLifecycle == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objRepeatOnLifecycle : n.f17980a;
    }
}
