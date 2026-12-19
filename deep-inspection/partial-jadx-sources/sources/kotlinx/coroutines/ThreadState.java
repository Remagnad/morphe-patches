package kotlinx.coroutines;

import androidx.fragment.app.y;
import java.util.concurrent.atomic.AtomicIntegerFieldUpdater;
import mm.n;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
final class ThreadState implements c {
    private static final /* synthetic */ AtomicIntegerFieldUpdater _state$FU = AtomicIntegerFieldUpdater.newUpdater(ThreadState.class, "_state");
    private DisposableHandle cancelHandle;
    private final Job job;
    private volatile /* synthetic */ int _state = 0;
    private final Thread targetThread = Thread.currentThread();

    public ThreadState(Job job) {
        this.job = job;
    }

    private final Void invalidState(int i6) {
        throw new IllegalStateException(("Illegal state " + i6).toString());
    }

    public final void clearInterrupt() {
        while (true) {
            int i6 = this._state;
            if (i6 != 0) {
                if (i6 != 2) {
                    if (i6 == 3) {
                        Thread.interrupted();
                        return;
                    } else {
                        invalidState(i6);
                        throw new y();
                    }
                }
            } else if (_state$FU.compareAndSet(this, i6, 1)) {
                DisposableHandle disposableHandle = this.cancelHandle;
                if (disposableHandle != null) {
                    disposableHandle.dispose();
                    return;
                }
                return;
            }
        }
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((Throwable) obj);
        return n.f17980a;
    }

    public final void setup() {
        int i6;
        this.cancelHandle = this.job.invokeOnCompletion(true, true, this);
        do {
            i6 = this._state;
            if (i6 != 0) {
                if (i6 == 2 || i6 == 3) {
                    return;
                }
                invalidState(i6);
                throw new y();
            }
        } while (!_state$FU.compareAndSet(this, i6, 0));
    }

    public void invoke(Throwable th2) {
        int i6;
        do {
            i6 = this._state;
            if (i6 != 0) {
                if (i6 == 1 || i6 == 2 || i6 == 3) {
                    return;
                }
                invalidState(i6);
                throw new y();
            }
        } while (!_state$FU.compareAndSet(this, i6, 2));
        this.targetThread.interrupt();
        this._state = 3;
    }
}
