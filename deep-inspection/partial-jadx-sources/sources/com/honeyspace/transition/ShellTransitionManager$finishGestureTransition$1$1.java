package com.honeyspace.transition;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
@DebugMetadata(c = "com.honeyspace.transition.ShellTransitionManager$finishGestureTransition$1$1", f = "ShellTransitionManager.kt", i = {}, l = {850}, m = "invokeSuspend", n = {}, s = {})
public final class ShellTransitionManager$finishGestureTransition$1$1 extends SuspendLambda implements um.e {
    final /* synthetic */ Runnable $closeTransitionCallback;
    private /* synthetic */ Object L$0;
    int label;
    final /* synthetic */ ShellTransitionManager this$0;

    /* JADX INFO: renamed from: com.honeyspace.transition.ShellTransitionManager$finishGestureTransition$1$1$2, reason: invalid class name */
    public static final class AnonymousClass2<T> implements FlowCollector {
        final /* synthetic */ CoroutineScope $$this$launch;
        final /* synthetic */ Runnable $closeTransitionCallback;
        final /* synthetic */ ShellTransitionManager this$0;

        /* JADX INFO: renamed from: com.honeyspace.transition.ShellTransitionManager$finishGestureTransition$1$1$2$1, reason: invalid class name */
        @DebugMetadata(c = "com.honeyspace.transition.ShellTransitionManager$finishGestureTransition$1$1$2$1", f = "ShellTransitionManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class AnonymousClass1 extends SuspendLambda implements um.e {
            final /* synthetic */ Runnable $closeTransitionCallback;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(Runnable runnable, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.$closeTransitionCallback = runnable;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.$closeTransitionCallback, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                this.$closeTransitionCallback.run();
                return n.f17980a;
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        public AnonymousClass2(ShellTransitionManager shellTransitionManager, CoroutineScope coroutineScope, Runnable runnable) {
            this.this$0 = shellTransitionManager;
            this.$$this$launch = coroutineScope;
            this.$closeTransitionCallback = runnable;
        }

        @Override // kotlinx.coroutines.flow.FlowCollector
        public /* bridge */ /* synthetic */ Object emit(Object obj, Continuation continuation) {
            return emit(((Boolean) obj).booleanValue(), (Continuation<? super n>) continuation);
        }

        /* JADX WARN: Code duplicated, block: B:7:0x0013  */
        public final Object emit(boolean z2, Continuation<? super n> continuation) {
            ShellTransitionManager$finishGestureTransition$1$1$2$emit$1 shellTransitionManager$finishGestureTransition$1$1$2$emit$1;
            if (continuation instanceof ShellTransitionManager$finishGestureTransition$1$1$2$emit$1) {
                shellTransitionManager$finishGestureTransition$1$1$2$emit$1 = (ShellTransitionManager$finishGestureTransition$1$1$2$emit$1) continuation;
                int i6 = shellTransitionManager$finishGestureTransition$1$1$2$emit$1.label;
                if ((i6 & Integer.MIN_VALUE) != 0) {
                    shellTransitionManager$finishGestureTransition$1$1$2$emit$1.label = i6 - Integer.MIN_VALUE;
                } else {
                    shellTransitionManager$finishGestureTransition$1$1$2$emit$1 = new ShellTransitionManager$finishGestureTransition$1$1$2$emit$1(this, continuation);
                }
            } else {
                shellTransitionManager$finishGestureTransition$1$1$2$emit$1 = new ShellTransitionManager$finishGestureTransition$1$1$2$emit$1(this, continuation);
            }
            Object obj = shellTransitionManager$finishGestureTransition$1$1$2$emit$1.result;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i10 = shellTransitionManager$finishGestureTransition$1$1$2$emit$1.label;
            if (i10 == 0) {
                uh.a.l0(obj);
                LogTagBuildersKt.info(this.this$0, "transitionRunning END! : " + ShellTransitionManager.Companion.getTransitionRunning().getValue());
                CoroutineDispatcher coroutineDispatcher = this.this$0.mainImmediateDispatcher;
                AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.$closeTransitionCallback, null);
                shellTransitionManager$finishGestureTransition$1$1$2$emit$1.L$0 = this;
                shellTransitionManager$finishGestureTransition$1$1$2$emit$1.label = 1;
                if (BuildersKt.withContext(coroutineDispatcher, anonymousClass1, shellTransitionManager$finishGestureTransition$1$1$2$emit$1) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                this = (AnonymousClass2) shellTransitionManager$finishGestureTransition$1$1$2$emit$1.L$0;
                uh.a.l0(obj);
            }
            CoroutineScopeKt.cancel$default(this.$$this$launch, null, 1, null);
            return n.f17980a;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ShellTransitionManager$finishGestureTransition$1$1(ShellTransitionManager shellTransitionManager, Runnable runnable, Continuation<? super ShellTransitionManager$finishGestureTransition$1$1> continuation) {
        super(2, continuation);
        this.this$0 = shellTransitionManager;
        this.$closeTransitionCallback = runnable;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<n> create(Object obj, Continuation<?> continuation) {
        ShellTransitionManager$finishGestureTransition$1$1 shellTransitionManager$finishGestureTransition$1$1 = new ShellTransitionManager$finishGestureTransition$1$1(this.this$0, this.$closeTransitionCallback, continuation);
        shellTransitionManager$finishGestureTransition$1$1.L$0 = obj;
        return shellTransitionManager$finishGestureTransition$1$1;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.label;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            final MutableStateFlow<Boolean> transitionRunning = ShellTransitionManager.Companion.getTransitionRunning();
            Flow<Boolean> flow = new Flow<Boolean>() { // from class: com.honeyspace.transition.ShellTransitionManager$finishGestureTransition$1$1$invokeSuspend$$inlined$filterNot$1

                /* JADX INFO: renamed from: com.honeyspace.transition.ShellTransitionManager$finishGestureTransition$1$1$invokeSuspend$$inlined$filterNot$1$2, reason: invalid class name */
                public static final class AnonymousClass2<T> implements FlowCollector {
                    final /* synthetic */ FlowCollector $this_unsafeFlow;

                    /* JADX INFO: renamed from: com.honeyspace.transition.ShellTransitionManager$finishGestureTransition$1$1$invokeSuspend$$inlined$filterNot$1$2$1, reason: invalid class name */
                    @DebugMetadata(c = "com.honeyspace.transition.ShellTransitionManager$finishGestureTransition$1$1$invokeSuspend$$inlined$filterNot$1$2", f = "ShellTransitionManager.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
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

                    public AnonymousClass2(FlowCollector flowCollector) {
                        this.$this_unsafeFlow = flowCollector;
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
                            uh.a.l0(obj2);
                            FlowCollector flowCollector = this.$this_unsafeFlow;
                            if (!((Boolean) obj).booleanValue()) {
                                anonymousClass1.label = 1;
                                if (flowCollector.emit(obj, anonymousClass1) == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                            }
                        } else {
                            if (i10 != 1) {
                                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                            }
                            uh.a.l0(obj2);
                        }
                        return n.f17980a;
                    }
                }

                @Override // kotlinx.coroutines.flow.Flow
                public Object collect(FlowCollector<? super Boolean> flowCollector, Continuation continuation) {
                    Object objCollect = transitionRunning.collect(new AnonymousClass2(flowCollector), continuation);
                    return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : n.f17980a;
                }
            };
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.this$0, coroutineScope, this.$closeTransitionCallback);
            this.label = 1;
            if (flow.collect(anonymousClass2, this) == coroutine_suspended) {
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
        return ((ShellTransitionManager$finishGestureTransition$1$1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
    }
}
