package kotlinx.coroutines.flow;

import gi.k;
import java.util.concurrent.CancellationException;
import k9.c;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.Job;
import mm.n;
import uh.a;
import um.e;
import um.f;
import um.g;

/* JADX INFO: loaded from: classes2.dex */
final /* synthetic */ class FlowKt__ErrorsKt {

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.FlowKt__ErrorsKt$catchImpl$1, reason: invalid class name */
    @DebugMetadata(c = "kotlinx.coroutines.flow.FlowKt__ErrorsKt", f = "Errors.kt", i = {0}, l = {156}, m = "catchImpl", n = {"fromDownstream"}, s = {"L$0"})
    public static final class AnonymousClass1<T> extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FlowKt.catchImpl(null, null, this);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.FlowKt__ErrorsKt$catchImpl$2, reason: invalid class name */
    public static final class AnonymousClass2<T> implements FlowCollector {
        final /* synthetic */ FlowCollector<T> $collector;
        final /* synthetic */ z $fromDownstream;

        /* JADX WARN: Multi-variable type inference failed */
        public AnonymousClass2(FlowCollector<? super T> flowCollector, z zVar) {
            this.$collector = flowCollector;
            this.$fromDownstream = zVar;
        }

        /* JADX WARN: Code duplicated, block: B:7:0x0013  */
        @Override // kotlinx.coroutines.flow.FlowCollector
        public final Object emit(T t10, Continuation<? super n> continuation) {
            FlowKt__ErrorsKt$catchImpl$2$emit$1 flowKt__ErrorsKt$catchImpl$2$emit$1;
            if (continuation instanceof FlowKt__ErrorsKt$catchImpl$2$emit$1) {
                flowKt__ErrorsKt$catchImpl$2$emit$1 = (FlowKt__ErrorsKt$catchImpl$2$emit$1) continuation;
                int i6 = flowKt__ErrorsKt$catchImpl$2$emit$1.label;
                if ((i6 & Integer.MIN_VALUE) != 0) {
                    flowKt__ErrorsKt$catchImpl$2$emit$1.label = i6 - Integer.MIN_VALUE;
                } else {
                    flowKt__ErrorsKt$catchImpl$2$emit$1 = new FlowKt__ErrorsKt$catchImpl$2$emit$1(this, continuation);
                }
            } else {
                flowKt__ErrorsKt$catchImpl$2$emit$1 = new FlowKt__ErrorsKt$catchImpl$2$emit$1(this, continuation);
            }
            Object obj = flowKt__ErrorsKt$catchImpl$2$emit$1.result;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i10 = flowKt__ErrorsKt$catchImpl$2$emit$1.label;
            try {
                if (i10 == 0) {
                    a.l0(obj);
                    FlowCollector<T> flowCollector = this.$collector;
                    flowKt__ErrorsKt$catchImpl$2$emit$1.L$0 = this;
                    flowKt__ErrorsKt$catchImpl$2$emit$1.label = 1;
                    if (flowCollector.emit(t10, flowKt__ErrorsKt$catchImpl$2$emit$1) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i10 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    a.l0(obj);
                }
                this = (AnonymousClass2<T>) n.f17980a;
                return this;
            } catch (Throwable th2) {
                this.$fromDownstream.f16619e = th2;
                throw th2;
            }
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.FlowKt__ErrorsKt$retry$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "kotlinx.coroutines.flow.FlowKt__ErrorsKt$retry$1", f = "Errors.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C03781 extends SuspendLambda implements e {
        int label;

        public C03781(Continuation<? super C03781> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new C03781(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            return Boxing.boxBoolean(true);
        }

        @Override // um.e
        public final Object invoke(Throwable th2, Continuation<? super Boolean> continuation) {
            return ((C03781) create(th2, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.FlowKt__ErrorsKt$retry$3, reason: invalid class name */
    @DebugMetadata(c = "kotlinx.coroutines.flow.FlowKt__ErrorsKt$retry$3", f = "Errors.kt", i = {}, l = {95}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass3 extends SuspendLambda implements g {
        final /* synthetic */ e $predicate;
        final /* synthetic */ long $retries;
        /* synthetic */ long J$0;
        /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass3(long j10, e eVar, Continuation<? super AnonymousClass3> continuation) {
            super(4, continuation);
            this.$retries = j10;
            this.$predicate = eVar;
        }

        @Override // um.g
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3, Object obj4) {
            return invoke((FlowCollector) obj, (Throwable) obj2, ((Number) obj3).longValue(), (Continuation<? super Boolean>) obj4);
        }

        /* JADX WARN: Code duplicated, block: B:16:0x003a  */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                Throwable th2 = (Throwable) this.L$0;
                if (this.J$0 < this.$retries) {
                    e eVar = this.$predicate;
                    this.label = 1;
                    obj = eVar.invoke(th2, this);
                    if (obj == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                return Boxing.boxBoolean(z);
            }
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            boolean z2 = ((Boolean) obj).booleanValue();
            return Boxing.boxBoolean(z2);
        }

        public final Object invoke(FlowCollector<? super T> flowCollector, Throwable th2, long j10, Continuation<? super Boolean> continuation) {
            AnonymousClass3 anonymousClass3 = new AnonymousClass3(this.$retries, this.$predicate, continuation);
            anonymousClass3.L$0 = th2;
            anonymousClass3.J$0 = j10;
            return anonymousClass3.invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: catch, reason: not valid java name */
    public static final <T> Flow<T> m234catch(Flow<? extends T> flow, f fVar) {
        return new FlowKt__ErrorsKt$catch$$inlined$unsafeFlow$1(flow, fVar);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public static final <T> Object catchImpl(Flow<? extends T> flow, FlowCollector<? super T> flowCollector, Continuation<? super Throwable> continuation) throws Throwable {
        AnonymousClass1 anonymousClass1;
        z zVar;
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
        Object obj = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = anonymousClass1.label;
        if (i10 == 0) {
            a.l0(obj);
            z zVar2 = new z();
            try {
                FlowCollector<? super Object> anonymousClass2 = new AnonymousClass2<>(flowCollector, zVar2);
                anonymousClass1.L$0 = zVar2;
                anonymousClass1.label = 1;
                if (flow.collect(anonymousClass2, anonymousClass1) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return null;
            } catch (Throwable th2) {
                th = th2;
                zVar = zVar2;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            zVar = (z) anonymousClass1.L$0;
            try {
                a.l0(obj);
                return null;
            } catch (Throwable th3) {
                th = th3;
            }
        }
        Throwable th4 = (Throwable) zVar.f16619e;
        if (isSameExceptionAs$FlowKt__ErrorsKt(th, th4) || isCancellationCause$FlowKt__ErrorsKt(th, anonymousClass1.getContext())) {
            throw th;
        }
        if (th4 == null) {
            return th;
        }
        if (th instanceof CancellationException) {
            c.b(th4, th);
            throw th4;
        }
        c.b(th, th4);
        throw th;
    }

    private static final boolean isCancellationCause$FlowKt__ErrorsKt(Throwable th2, CoroutineContext coroutineContext) {
        Job job = (Job) coroutineContext.get(Job.Key);
        if (job == null || !job.isCancelled()) {
            return false;
        }
        return isSameExceptionAs$FlowKt__ErrorsKt(th2, job.getCancellationException());
    }

    private static final boolean isSameExceptionAs$FlowKt__ErrorsKt(Throwable th2, Throwable th3) {
        return th3 != null && k.d(th3, th2);
    }

    public static final <T> Flow<T> retry(Flow<? extends T> flow, long j10, e eVar) {
        if (j10 > 0) {
            return FlowKt.retryWhen(flow, new AnonymousClass3(j10, eVar, null));
        }
        throw new IllegalArgumentException(i4.e.h("Expected positive amount of retries, but had ", j10).toString());
    }

    public static /* synthetic */ Flow retry$default(Flow flow, long j10, e eVar, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            j10 = Long.MAX_VALUE;
        }
        if ((i6 & 2) != 0) {
            eVar = new C03781(null);
        }
        return FlowKt.retry(flow, j10, eVar);
    }

    public static final <T> Flow<T> retryWhen(Flow<? extends T> flow, g gVar) {
        return new FlowKt__ErrorsKt$retryWhen$$inlined$unsafeFlow$1(flow, gVar);
    }
}
