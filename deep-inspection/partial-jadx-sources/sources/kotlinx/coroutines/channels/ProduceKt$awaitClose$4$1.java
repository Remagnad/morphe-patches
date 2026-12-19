package kotlinx.coroutines.channels;

import kotlin.jvm.internal.k;
import kotlinx.coroutines.CancellableContinuation;
import mm.n;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class ProduceKt$awaitClose$4$1 extends k implements c {
    final /* synthetic */ CancellableContinuation<n> $cont;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public ProduceKt$awaitClose$4$1(CancellableContinuation<? super n> cancellableContinuation) {
        super(1);
        this.$cont = cancellableContinuation;
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((Throwable) obj);
        return n.f17980a;
    }

    public final void invoke(Throwable th2) {
        this.$cont.resumeWith(n.f17980a);
    }
}
