package kotlinx.coroutines.flow;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.DelayKt;
import mm.n;
import uh.a;
import um.c;
import um.e;
import um.f;
import um.g;
import um.h;
import um.i;

/* JADX INFO: loaded from: classes2.dex */
final /* synthetic */ class FlowKt__MigrationKt {

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.FlowKt__MigrationKt$delayEach$1, reason: invalid class name */
    @DebugMetadata(c = "kotlinx.coroutines.flow.FlowKt__MigrationKt$delayEach$1", f = "Migration.kt", i = {}, l = {427}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ long $timeMillis;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(long j10, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$timeMillis = j10;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$timeMillis, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                long j10 = this.$timeMillis;
                this.label = 1;
                if (DelayKt.delay(j10, this) == coroutine_suspended) {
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
        public final Object invoke(T t10, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(t10, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.FlowKt__MigrationKt$delayFlow$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "kotlinx.coroutines.flow.FlowKt__MigrationKt$delayFlow$1", f = "Migration.kt", i = {}, l = {415}, m = "invokeSuspend", n = {}, s = {})
    public static final class C03811 extends SuspendLambda implements e {
        final /* synthetic */ long $timeMillis;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C03811(long j10, Continuation<? super C03811> continuation) {
            super(2, continuation);
            this.$timeMillis = j10;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new C03811(this.$timeMillis, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                long j10 = this.$timeMillis;
                this.label = 1;
                if (DelayKt.delay(j10, this) == coroutine_suspended) {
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
        public final Object invoke(FlowCollector<? super T> flowCollector, Continuation<? super n> continuation) {
            return ((C03811) create(flowCollector, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.FlowKt__MigrationKt$onErrorReturn$1, reason: invalid class name and case insensitive filesystem */
    public static final class C03821 extends k implements c {
        public static final C03821 INSTANCE = new C03821();

        public C03821() {
            super(1);
        }

        @Override // um.c
        public final Boolean invoke(Throwable th2) {
            return Boolean.TRUE;
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.FlowKt__MigrationKt$onErrorReturn$2, reason: invalid class name */
    @DebugMetadata(c = "kotlinx.coroutines.flow.FlowKt__MigrationKt$onErrorReturn$2", f = "Migration.kt", i = {}, l = {306}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements f {
        final /* synthetic */ T $fallback;
        final /* synthetic */ c $predicate;
        private /* synthetic */ Object L$0;
        /* synthetic */ Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(c cVar, T t10, Continuation<? super AnonymousClass2> continuation) {
            super(3, continuation);
            this.$predicate = cVar;
            this.$fallback = t10;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                FlowCollector flowCollector = (FlowCollector) this.L$0;
                Throwable th2 = (Throwable) this.L$1;
                if (!((Boolean) this.$predicate.invoke(th2)).booleanValue()) {
                    throw th2;
                }
                T t10 = this.$fallback;
                this.L$0 = null;
                this.label = 1;
                if (flowCollector.emit(t10, this) == coroutine_suspended) {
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

        @Override // um.f
        public final Object invoke(FlowCollector<? super T> flowCollector, Throwable th2, Continuation<? super n> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$predicate, this.$fallback, continuation);
            anonymousClass2.L$0 = flowCollector;
            anonymousClass2.L$1 = th2;
            return anonymousClass2.invokeSuspend(n.f17980a);
        }
    }

    public static final <T> Flow<T> cache(Flow<? extends T> flow) {
        throw i4.e.g();
    }

    public static final <T1, T2, R> Flow<R> combineLatest(Flow<? extends T1> flow, Flow<? extends T2> flow2, f fVar) {
        return FlowKt.combine(flow, flow2, fVar);
    }

    public static final <T, R> Flow<R> compose(Flow<? extends T> flow, c cVar) {
        throw i4.e.g();
    }

    public static final <T, R> Flow<R> concatMap(Flow<? extends T> flow, c cVar) {
        throw i4.e.g();
    }

    public static final <T> Flow<T> concatWith(Flow<? extends T> flow, T t10) {
        throw i4.e.g();
    }

    public static final <T> Flow<T> delayEach(Flow<? extends T> flow, long j10) {
        return FlowKt.onEach(flow, new AnonymousClass1(j10, null));
    }

    public static final <T> Flow<T> delayFlow(Flow<? extends T> flow, long j10) {
        return FlowKt.onStart(flow, new C03811(j10, null));
    }

    public static final <T, R> Flow<R> flatMap(Flow<? extends T> flow, e eVar) {
        throw i4.e.g();
    }

    public static final <T> Flow<T> flatten(Flow<? extends Flow<? extends T>> flow) {
        throw i4.e.g();
    }

    public static final <T> void forEach(Flow<? extends T> flow, e eVar) {
        throw i4.e.g();
    }

    public static final <T> Flow<T> merge(Flow<? extends Flow<? extends T>> flow) {
        throw i4.e.g();
    }

    public static final Void noImpl() {
        throw new UnsupportedOperationException("Not implemented, should not be called");
    }

    public static final <T> Flow<T> observeOn(Flow<? extends T> flow, CoroutineContext coroutineContext) {
        throw i4.e.g();
    }

    public static final <T> Flow<T> onErrorResume(Flow<? extends T> flow, Flow<? extends T> flow2) {
        throw i4.e.g();
    }

    public static final <T> Flow<T> onErrorResumeNext(Flow<? extends T> flow, Flow<? extends T> flow2) {
        throw i4.e.g();
    }

    public static final <T> Flow<T> onErrorReturn(Flow<? extends T> flow, T t10) {
        throw i4.e.g();
    }

    public static /* synthetic */ Flow onErrorReturn$default(Flow flow, Object obj, c cVar, int i6, Object obj2) {
        if ((i6 & 2) != 0) {
            cVar = C03821.INSTANCE;
        }
        return FlowKt.onErrorReturn(flow, obj, cVar);
    }

    public static final <T> Flow<T> publish(Flow<? extends T> flow) {
        throw i4.e.g();
    }

    public static final <T> Flow<T> publishOn(Flow<? extends T> flow, CoroutineContext coroutineContext) {
        throw i4.e.g();
    }

    public static final <T> Flow<T> replay(Flow<? extends T> flow) {
        throw i4.e.g();
    }

    public static final <T, R> Flow<R> scanFold(Flow<? extends T> flow, R r10, f fVar) {
        throw i4.e.g();
    }

    public static final <T> Flow<T> scanReduce(Flow<? extends T> flow, f fVar) {
        return FlowKt.runningReduce(flow, fVar);
    }

    public static final <T> Flow<T> skip(Flow<? extends T> flow, int i6) {
        throw i4.e.g();
    }

    public static final <T> Flow<T> startWith(Flow<? extends T> flow, T t10) {
        throw i4.e.g();
    }

    public static final <T> void subscribe(Flow<? extends T> flow) {
        throw i4.e.g();
    }

    public static final <T> Flow<T> subscribeOn(Flow<? extends T> flow, CoroutineContext coroutineContext) {
        throw i4.e.g();
    }

    public static final <T, R> Flow<R> switchMap(Flow<? extends T> flow, e eVar) {
        return FlowKt.transformLatest(flow, new FlowKt__MigrationKt$switchMap$$inlined$flatMapLatest$1(eVar, null));
    }

    public static final <T1, T2, T3, R> Flow<R> combineLatest(Flow<? extends T1> flow, Flow<? extends T2> flow2, Flow<? extends T3> flow3, g gVar) {
        return FlowKt.combine(flow, flow2, flow3, gVar);
    }

    public static final <T1, T2, T3, T4, R> Flow<R> combineLatest(Flow<? extends T1> flow, Flow<? extends T2> flow2, Flow<? extends T3> flow3, Flow<? extends T4> flow4, h hVar) {
        return FlowKt.combine(flow, flow2, flow3, flow4, hVar);
    }

    public static final <T1, T2, T3, T4, T5, R> Flow<R> combineLatest(Flow<? extends T1> flow, Flow<? extends T2> flow2, Flow<? extends T3> flow3, Flow<? extends T4> flow4, Flow<? extends T5> flow5, i iVar) {
        return FlowKt.combine(flow, flow2, flow3, flow4, flow5, iVar);
    }

    public static final <T> Flow<T> concatWith(Flow<? extends T> flow, Flow<? extends T> flow2) {
        throw i4.e.g();
    }

    public static final <T> Flow<T> onErrorReturn(Flow<? extends T> flow, T t10, c cVar) {
        return FlowKt.m227catch(flow, new AnonymousClass2(cVar, t10, null));
    }

    public static final <T> Flow<T> publish(Flow<? extends T> flow, int i6) {
        throw i4.e.g();
    }

    public static final <T> Flow<T> replay(Flow<? extends T> flow, int i6) {
        throw i4.e.g();
    }

    public static final <T> Flow<T> startWith(Flow<? extends T> flow, Flow<? extends T> flow2) {
        throw i4.e.g();
    }

    public static final <T> void subscribe(Flow<? extends T> flow, e eVar) {
        throw i4.e.g();
    }

    public static final <T> void subscribe(Flow<? extends T> flow, e eVar, e eVar2) {
        throw i4.e.g();
    }
}
