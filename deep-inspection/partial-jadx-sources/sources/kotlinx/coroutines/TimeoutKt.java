package kotlinx.coroutines;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.DebugProbesKt;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.intrinsics.UndispatchedKt;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class TimeoutKt {

    /* JADX INFO: renamed from: kotlinx.coroutines.TimeoutKt$withTimeoutOrNull$1, reason: invalid class name */
    @DebugMetadata(c = "kotlinx.coroutines.TimeoutKt", f = "Timeout.kt", i = {0, 0, 0}, l = {100}, m = "withTimeoutOrNull", n = {"block", "coroutine", "timeMillis"}, s = {"L$0", "L$1", "J$0"})
    public static final class AnonymousClass1<T> extends ContinuationImpl {
        long J$0;
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return TimeoutKt.withTimeoutOrNull(0L, null, this);
        }
    }

    public static final TimeoutCancellationException TimeoutCancellationException(long j10, Job job) {
        return new TimeoutCancellationException("Timed out waiting for " + j10 + " ms", job);
    }

    private static final <U, T extends U> Object setupTimeout(TimeoutCoroutine<U, ? super T> timeoutCoroutine, e eVar) {
        JobKt.disposeOnCompletion(timeoutCoroutine, DelayKt.getDelay(timeoutCoroutine.uCont.getContext()).invokeOnTimeout(timeoutCoroutine.time, timeoutCoroutine, timeoutCoroutine.getContext()));
        return UndispatchedKt.startUndispatchedOrReturnIgnoreTimeout(timeoutCoroutine, timeoutCoroutine, eVar);
    }

    public static final <T> Object withTimeout(long j10, e eVar, Continuation<? super T> continuation) {
        if (j10 <= 0) {
            throw new TimeoutCancellationException("Timed out immediately");
        }
        Object obj = setupTimeout(new TimeoutCoroutine(j10, continuation), eVar);
        if (obj == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
            DebugProbesKt.probeCoroutineSuspended(continuation);
        }
        return obj;
    }

    /* JADX INFO: renamed from: withTimeout-KLykuaI, reason: not valid java name */
    public static final <T> Object m197withTimeoutKLykuaI(long j10, e eVar, Continuation<? super T> continuation) {
        return withTimeout(DelayKt.m189toDelayMillisLRDsOJo(j10), eVar, continuation);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public static final <T> Object withTimeoutOrNull(long j10, e eVar, Continuation<? super T> continuation) {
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
            uh.a.l0(obj);
            if (j10 <= 0) {
                return null;
            }
            z zVar2 = new z();
            try {
                anonymousClass1.L$0 = eVar;
                anonymousClass1.L$1 = zVar2;
                anonymousClass1.J$0 = j10;
                anonymousClass1.label = 1;
                TimeoutCoroutine timeoutCoroutine = new TimeoutCoroutine(j10, anonymousClass1);
                zVar2.f16619e = timeoutCoroutine;
                Object obj2 = setupTimeout(timeoutCoroutine, eVar);
                if (obj2 == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                    DebugProbesKt.probeCoroutineSuspended(anonymousClass1);
                }
                return obj2 == coroutine_suspended ? coroutine_suspended : obj2;
            } catch (TimeoutCancellationException e3) {
                e = e3;
                zVar = zVar2;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            zVar = (z) anonymousClass1.L$1;
            try {
                uh.a.l0(obj);
                return obj;
            } catch (TimeoutCancellationException e10) {
                e = e10;
            }
        }
        if (e.coroutine == zVar.f16619e) {
            return null;
        }
        throw e;
    }

    /* JADX INFO: renamed from: withTimeoutOrNull-KLykuaI, reason: not valid java name */
    public static final <T> Object m198withTimeoutOrNullKLykuaI(long j10, e eVar, Continuation<? super T> continuation) {
        return withTimeoutOrNull(DelayKt.m189toDelayMillisLRDsOJo(j10), eVar, continuation);
    }
}
