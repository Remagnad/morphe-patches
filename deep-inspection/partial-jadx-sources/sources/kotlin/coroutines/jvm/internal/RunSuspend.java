package kotlin.coroutines.jvm.internal;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.EmptyCoroutineContext;
import mm.h;
import mm.n;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
final class RunSuspend implements Continuation<n> {
    private h result;

    public final void await() {
        synchronized (this) {
            while (true) {
                h hVar = this.result;
                if (hVar == null) {
                    wait();
                } else {
                    a.l0(hVar.f17969e);
                }
            }
        }
    }

    @Override // kotlin.coroutines.Continuation
    public CoroutineContext getContext() {
        return EmptyCoroutineContext.INSTANCE;
    }

    /* JADX INFO: renamed from: getResult-xLWZpok, reason: not valid java name */
    public final h m184getResultxLWZpok() {
        return this.result;
    }

    @Override // kotlin.coroutines.Continuation
    public void resumeWith(Object obj) {
        synchronized (this) {
            this.result = new h(obj);
            notifyAll();
        }
    }

    public final void setResult(h hVar) {
        this.result = hVar;
    }
}
