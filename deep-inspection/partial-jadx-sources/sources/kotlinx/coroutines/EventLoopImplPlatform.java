package kotlinx.coroutines;

import java.util.concurrent.locks.LockSupport;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public abstract class EventLoopImplPlatform extends EventLoop {
    public abstract Thread getThread();

    public void reschedule(long j10, EventLoopImplBase.DelayedTask delayedTask) {
        DefaultExecutor.INSTANCE.schedule(j10, delayedTask);
    }

    public final void unpark() {
        n nVar;
        Thread thread = getThread();
        if (Thread.currentThread() != thread) {
            AbstractTimeSource timeSource = AbstractTimeSourceKt.getTimeSource();
            if (timeSource != null) {
                timeSource.unpark(thread);
                nVar = n.f17980a;
            } else {
                nVar = null;
            }
            if (nVar == null) {
                LockSupport.unpark(thread);
            }
        }
    }
}
