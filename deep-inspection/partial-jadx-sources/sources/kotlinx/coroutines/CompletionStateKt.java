package kotlinx.coroutines;

import kotlin.coroutines.Continuation;
import mm.h;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class CompletionStateKt {
    public static final <T> Object recoverResult(Object obj, Continuation<? super T> continuation) {
        return obj instanceof CompletedExceptionally ? uh.a.n(((CompletedExceptionally) obj).cause) : obj;
    }

    public static final <T> Object toState(Object obj, c cVar) {
        Throwable thA = h.a(obj);
        if (thA == null) {
            return cVar != null ? new CompletedWithCancellation(obj, cVar) : obj;
        }
        return new CompletedExceptionally(thA, false, 2, null);
    }

    public static /* synthetic */ Object toState$default(Object obj, c cVar, int i6, Object obj2) {
        if ((i6 & 1) != 0) {
            cVar = null;
        }
        return toState(obj, cVar);
    }

    public static final <T> Object toState(Object obj, CancellableContinuation<?> cancellableContinuation) {
        Throwable thA = h.a(obj);
        return thA == null ? obj : new CompletedExceptionally(thA, false, 2, null);
    }
}
