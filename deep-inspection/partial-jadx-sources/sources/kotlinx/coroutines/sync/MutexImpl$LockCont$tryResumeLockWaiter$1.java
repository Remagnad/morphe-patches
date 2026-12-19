package kotlinx.coroutines.sync;

import kotlin.jvm.internal.k;
import mm.n;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class MutexImpl$LockCont$tryResumeLockWaiter$1 extends k implements c {
    final /* synthetic */ MutexImpl this$0;
    final /* synthetic */ MutexImpl.LockCont this$1;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public MutexImpl$LockCont$tryResumeLockWaiter$1(MutexImpl mutexImpl, MutexImpl.LockCont lockCont) {
        super(1);
        this.this$0 = mutexImpl;
        this.this$1 = lockCont;
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((Throwable) obj);
        return n.f17980a;
    }

    public final void invoke(Throwable th2) {
        this.this$0.unlock(this.this$1.owner);
    }
}
