package kotlinx.coroutines;

import kotlin.coroutines.Continuation;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public interface CancellableContinuation<T> extends Continuation<T> {

    public static final class DefaultImpls {
        public static /* synthetic */ boolean cancel$default(CancellableContinuation cancellableContinuation, Throwable th2, int i6, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: cancel");
            }
            if ((i6 & 1) != 0) {
                th2 = null;
            }
            return cancellableContinuation.cancel(th2);
        }

        public static /* synthetic */ Object tryResume$default(CancellableContinuation cancellableContinuation, Object obj, Object obj2, int i6, Object obj3) {
            if (obj3 != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: tryResume");
            }
            if ((i6 & 2) != 0) {
                obj2 = null;
            }
            return cancellableContinuation.tryResume(obj, obj2);
        }
    }

    boolean cancel(Throwable th2);

    void completeResume(Object obj);

    void initCancellability();

    void invokeOnCancellation(c cVar);

    boolean isActive();

    boolean isCancelled();

    boolean isCompleted();

    void resume(T t10, c cVar);

    void resumeUndispatched(CoroutineDispatcher coroutineDispatcher, T t10);

    void resumeUndispatchedWithException(CoroutineDispatcher coroutineDispatcher, Throwable th2);

    Object tryResume(T t10, Object obj);

    Object tryResume(T t10, Object obj, c cVar);

    Object tryResumeWithException(Throwable th2);
}
