package kotlinx.coroutines;

import mm.n;

/* JADX INFO: loaded from: classes2.dex */
final class ResumeUndispatchedRunnable implements Runnable {
    private final CancellableContinuation<n> continuation;
    private final CoroutineDispatcher dispatcher;

    /* JADX WARN: Multi-variable type inference failed */
    public ResumeUndispatchedRunnable(CoroutineDispatcher coroutineDispatcher, CancellableContinuation<? super n> cancellableContinuation) {
        this.dispatcher = coroutineDispatcher;
        this.continuation = cancellableContinuation;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.continuation.resumeUndispatched(this.dispatcher, n.f17980a);
    }
}
