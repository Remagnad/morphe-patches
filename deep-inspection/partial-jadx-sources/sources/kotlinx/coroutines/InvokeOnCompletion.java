package kotlinx.coroutines;

import mm.n;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
final class InvokeOnCompletion extends JobNode {
    private final c handler;

    public InvokeOnCompletion(c cVar) {
        this.handler = cVar;
    }

    @Override // kotlinx.coroutines.JobNode, kotlinx.coroutines.CompletionHandlerBase, um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((Throwable) obj);
        return n.f17980a;
    }

    @Override // kotlinx.coroutines.CompletionHandlerBase
    public void invoke(Throwable th2) {
        this.handler.invoke(th2);
    }
}
