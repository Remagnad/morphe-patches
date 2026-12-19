package kotlinx.coroutines.intrinsics;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.internal.DispatchedContinuationKt;
import mm.n;
import uh.a;
import um.c;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class CancellableKt {
    private static final void dispatcherFailure(Continuation<?> continuation, Throwable th2) throws Throwable {
        continuation.resumeWith(a.n(th2));
        throw th2;
    }

    private static final void runSafely(Continuation<?> continuation, um.a aVar) throws Throwable {
        try {
            aVar.mo181invoke();
        } catch (Throwable th2) {
            dispatcherFailure(continuation, th2);
        }
    }

    public static final <T> void startCoroutineCancellable(c cVar, Continuation<? super T> continuation) throws Throwable {
        try {
            DispatchedContinuationKt.resumeCancellableWith$default(IntrinsicsKt.intercepted(IntrinsicsKt.createCoroutineUnintercepted(cVar, continuation)), n.f17980a, null, 2, null);
        } catch (Throwable th2) {
            dispatcherFailure(continuation, th2);
        }
    }

    public static /* synthetic */ void startCoroutineCancellable$default(e eVar, Object obj, Continuation continuation, c cVar, int i6, Object obj2) throws Throwable {
        if ((i6 & 4) != 0) {
            cVar = null;
        }
        startCoroutineCancellable(eVar, obj, continuation, cVar);
    }

    public static final <R, T> void startCoroutineCancellable(e eVar, R r10, Continuation<? super T> continuation, c cVar) throws Throwable {
        try {
            DispatchedContinuationKt.resumeCancellableWith(IntrinsicsKt.intercepted(IntrinsicsKt.createCoroutineUnintercepted(eVar, r10, continuation)), n.f17980a, cVar);
        } catch (Throwable th2) {
            dispatcherFailure(continuation, th2);
        }
    }

    public static final void startCoroutineCancellable(Continuation<? super n> continuation, Continuation<?> continuation2) throws Throwable {
        try {
            DispatchedContinuationKt.resumeCancellableWith$default(IntrinsicsKt.intercepted(continuation), n.f17980a, null, 2, null);
        } catch (Throwable th2) {
            dispatcherFailure(continuation2, th2);
        }
    }
}
