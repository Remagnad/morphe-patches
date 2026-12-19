package kotlin.coroutines;

import gi.k;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugProbesKt;
import mm.e;
import mm.h;
import mm.n;
import uh.a;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class ContinuationKt {
    private static final <T> Continuation<T> Continuation(final CoroutineContext coroutineContext, final c cVar) {
        k.m(coroutineContext, "context");
        k.m(cVar, "resumeWith");
        return new Continuation<T>() { // from class: kotlin.coroutines.ContinuationKt.Continuation.1
            @Override // kotlin.coroutines.Continuation
            public CoroutineContext getContext() {
                return coroutineContext;
            }

            @Override // kotlin.coroutines.Continuation
            public void resumeWith(Object obj) {
                cVar.invoke(new h(obj));
            }
        };
    }

    public static final <T> Continuation<n> createCoroutine(c cVar, Continuation<? super T> continuation) {
        k.m(cVar, "<this>");
        k.m(continuation, "completion");
        return new SafeContinuation(IntrinsicsKt.intercepted(IntrinsicsKt.createCoroutineUnintercepted(cVar, continuation)), IntrinsicsKt.getCOROUTINE_SUSPENDED());
    }

    private static final CoroutineContext getCoroutineContext() {
        throw new e("Implemented as intrinsic");
    }

    public static /* synthetic */ void getCoroutineContext$annotations() {
    }

    private static final <T> void resume(Continuation<? super T> continuation, T t10) {
        k.m(continuation, "<this>");
        continuation.resumeWith(t10);
    }

    private static final <T> void resumeWithException(Continuation<? super T> continuation, Throwable th2) {
        k.m(continuation, "<this>");
        k.m(th2, "exception");
        continuation.resumeWith(a.n(th2));
    }

    public static final <T> void startCoroutine(c cVar, Continuation<? super T> continuation) {
        k.m(cVar, "<this>");
        k.m(continuation, "completion");
        IntrinsicsKt.intercepted(IntrinsicsKt.createCoroutineUnintercepted(cVar, continuation)).resumeWith(n.f17980a);
    }

    private static final <T> Object suspendCoroutine(c cVar, Continuation<? super T> continuation) throws Throwable {
        SafeContinuation safeContinuation = new SafeContinuation(IntrinsicsKt.intercepted(continuation));
        cVar.invoke(safeContinuation);
        Object orThrow = safeContinuation.getOrThrow();
        if (orThrow == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
            DebugProbesKt.probeCoroutineSuspended(continuation);
        }
        return orThrow;
    }

    public static final <R, T> Continuation<n> createCoroutine(um.e eVar, R r10, Continuation<? super T> continuation) {
        k.m(eVar, "<this>");
        k.m(continuation, "completion");
        return new SafeContinuation(IntrinsicsKt.intercepted(IntrinsicsKt.createCoroutineUnintercepted(eVar, r10, continuation)), IntrinsicsKt.getCOROUTINE_SUSPENDED());
    }

    public static final <R, T> void startCoroutine(um.e eVar, R r10, Continuation<? super T> continuation) {
        k.m(eVar, "<this>");
        k.m(continuation, "completion");
        IntrinsicsKt.intercepted(IntrinsicsKt.createCoroutineUnintercepted(eVar, r10, continuation)).resumeWith(n.f17980a);
    }
}
