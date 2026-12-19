package kotlinx.coroutines.sync;

import kotlin.coroutines.Continuation;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public interface Semaphore {
    Object acquire(Continuation<? super n> continuation);

    int getAvailablePermits();

    void release();

    boolean tryAcquire();
}
