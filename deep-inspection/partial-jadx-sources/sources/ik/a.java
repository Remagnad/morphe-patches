package ik;

import java.util.concurrent.Future;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends ThreadPoolExecutor {
    public a(TimeUnit timeUnit, LinkedBlockingQueue linkedBlockingQueue) {
        super(4, 4, 3L, timeUnit, linkedBlockingQueue);
    }

    @Override // java.util.concurrent.AbstractExecutorService, java.util.concurrent.ExecutorService
    public final Future submit(Runnable runnable) {
        return super.submit(runnable);
    }
}
