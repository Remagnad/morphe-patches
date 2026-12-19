package kotlinx.coroutines.flow;

import java.util.List;
import java.util.Set;
import java.util.concurrent.CancellationException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;
import uh.a;
import um.e;
import um.f;
import um.g;

/* JADX INFO: loaded from: classes2.dex */
public final class LintKt {

    /* JADX INFO: renamed from: kotlinx.coroutines.flow.LintKt$retry$1, reason: invalid class name */
    @DebugMetadata(c = "kotlinx.coroutines.flow.LintKt$retry$1", f = "Lint.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(continuation);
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
            return ((AnonymousClass1) create(th2, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public static final void cancel(FlowCollector<?> flowCollector, CancellationException cancellationException) {
        throw i4.e.g();
    }

    public static /* synthetic */ void cancel$default(FlowCollector flowCollector, CancellationException cancellationException, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            cancellationException = null;
        }
        cancel(flowCollector, cancellationException);
    }

    public static final <T> Flow<T> cancellable(SharedFlow<? extends T> sharedFlow) {
        throw i4.e.g();
    }

    /* JADX INFO: renamed from: catch, reason: not valid java name */
    private static final <T> Flow<T> m235catch(SharedFlow<? extends T> sharedFlow, f fVar) {
        return FlowKt.m227catch(sharedFlow, fVar);
    }

    public static final <T> Flow<T> conflate(StateFlow<? extends T> stateFlow) {
        throw i4.e.g();
    }

    private static final <T> Object count(SharedFlow<? extends T> sharedFlow, Continuation<? super Integer> continuation) {
        return FlowKt.count(sharedFlow, continuation);
    }

    public static final <T> Flow<T> distinctUntilChanged(StateFlow<? extends T> stateFlow) {
        throw i4.e.g();
    }

    public static final <T> Flow<T> flowOn(SharedFlow<? extends T> sharedFlow, CoroutineContext coroutineContext) {
        throw i4.e.g();
    }

    public static final CoroutineContext getCoroutineContext(FlowCollector<?> flowCollector) {
        throw i4.e.g();
    }

    public static /* synthetic */ void getCoroutineContext$annotations(FlowCollector flowCollector) {
    }

    public static final boolean isActive(FlowCollector<?> flowCollector) {
        throw i4.e.g();
    }

    public static /* synthetic */ void isActive$annotations(FlowCollector flowCollector) {
    }

    private static final <T> Flow<T> retry(SharedFlow<? extends T> sharedFlow, long j10, e eVar) {
        return FlowKt.retry(sharedFlow, j10, eVar);
    }

    public static /* synthetic */ Flow retry$default(SharedFlow sharedFlow, long j10, e eVar, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            j10 = Long.MAX_VALUE;
        }
        if ((i6 & 2) != 0) {
            eVar = new AnonymousClass1(null);
        }
        return FlowKt.retry(sharedFlow, j10, eVar);
    }

    private static final <T> Flow<T> retryWhen(SharedFlow<? extends T> sharedFlow, g gVar) {
        return FlowKt.retryWhen(sharedFlow, gVar);
    }

    private static final <T> Object toList(SharedFlow<? extends T> sharedFlow, Continuation<? super List<? extends T>> continuation) {
        return FlowKt__CollectionKt.toList$default(sharedFlow, null, continuation, 1, null);
    }

    private static final <T> Object toSet(SharedFlow<? extends T> sharedFlow, Continuation<? super Set<? extends T>> continuation) {
        return FlowKt__CollectionKt.toSet$default(sharedFlow, null, continuation, 1, null);
    }
}
